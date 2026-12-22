;;;; dco.lisp
;;;; Verification of Developer Certificate of Origin sign-offs in Git commits.
;;;;
;;;; Copyright (c) 2026 The EigenLisp Contributors. MIT License.

(require "asdf")

(defpackage #:eigl-dco
  (:use #:common-lisp)
  (:export #:commit-object
           #:parse-commit
           #:commit-author
           #:commit-sign-offs
           #:check-commit
           #:well-formed-identity-p
           #:check-commits
           #:commits-in-range)
  (:documentation "Verifies that each Git commit carries a Developer Certificate
of Origin sign-off whose name and address are identical to those of the
commit's author."))

(in-package #:eigl-dco)

(defun %git (repository &rest arguments)
  "Run git with ARGUMENTS in REPOSITORY and return its standard output, decoded
as UTF-8. Signal an error when git exits with a non-zero status."
  (multiple-value-bind (output error-output status)
      (uiop:run-program (list* "git" "-C" (namestring repository) arguments)
                        :output :string
                        :error-output :string
                        :external-format :utf-8
                        :ignore-error-status t)
    (unless (zerop status)
      (error "git ~{~A~^ ~} failed: ~A" arguments error-output))
    output))

(defun %lines (string)
  "Split STRING into a list of lines, treating CR LF and LF alike."
  (with-input-from-string (stream string)
    (loop for line = (read-line stream nil)
          while line
          collect (string-right-trim '(#\Return) line))))

(defun commit-object (repository commit)
  "Return the raw text of the commit object COMMIT in REPOSITORY. The raw object
records the author's name exactly, including a leading quotation mark."
  (%git repository "cat-file" "commit" commit))

(defun parse-commit (text)
  "Parse the raw commit object TEXT. Return two values: the author identity as
the string \"NAME <EMAIL>\", and the list of lines of the commit message."
  (let* ((lines (%lines text))
         (blank (position "" lines :test #'string=))
         (header (subseq lines 0 blank))
         (message (and blank (subseq lines (1+ blank))))
         (author-line (find-if (lambda (line)
                                 (and (> (length line) 7)
                                      (string= "author " line :end2 7)))
                               header)))
    (unless author-line
      (error "The commit object has no author line."))
    (values (%identity-before-timestamp (subseq author-line 7)) message)))

(defun %identity-before-timestamp (field)
  "Return the \"NAME <EMAIL>\" part of an author FIELD of the form
\"NAME <EMAIL> SECONDS ZONE\"."
  (let ((end (position #\> field :from-end t)))
    (unless end
      (error "Malformed identity field: ~S" field))
    (subseq field 0 (1+ end))))

(defun commit-author (text)
  "Return the author identity, \"NAME <EMAIL>\", of the raw commit object TEXT."
  (values (parse-commit text)))

(defun commit-sign-offs (text)
  "Return the list of identities in the Signed-off-by trailers of the raw
commit object TEXT, in order."
  (let ((prefix "Signed-off-by:"))
    (loop for line in (nth-value 1 (parse-commit text))
          when (and (>= (length line) (length prefix))
                    (string= prefix line :end2 (length prefix)))
            collect (string-trim " " (subseq line (length prefix))))))

(defun well-formed-identity-p (identity)
  "True when IDENTITY has the form \"NAME <EMAIL>\" with a non-empty NAME and an
EMAIL containing an at sign."
  (let ((open (position #\< identity))
        (close (position #\> identity :from-end t)))
    (and open close
         (= close (1- (length identity)))
         (plusp open)
         (char= #\Space (char identity (1- open)))
         (plusp (length (string-trim " " (subseq identity 0 (1- open)))))
         (find #\@ identity :start open :end close)
         t)))

(defun check-commit (text)
  "Check the raw commit object TEXT. Return NIL when it carries a well-formed
sign-off identical to its author identity; otherwise return a string that
describes the failure."
  (let ((author (commit-author text))
        (sign-offs (commit-sign-offs text)))
    (cond ((null sign-offs)
           "no Signed-off-by trailer")
          ((notany #'well-formed-identity-p sign-offs)
           (format nil "no well-formed sign-off among ~{~S~^, ~}" sign-offs))
          ((not (member author sign-offs :test #'string=))
           (format nil "no sign-off matches the author ~S" author))
          (t nil))))

(defun commits-in-range (repository base head)
  "Return the commits of REPOSITORY reachable from HEAD and not from BASE, oldest
first. When BASE is NIL, return every commit reachable from HEAD."
  (%lines (string-right-trim '(#\Newline)
                             (if base
                                 (%git repository "rev-list" "--reverse"
                                       (format nil "~A..~A" base head))
                                 (%git repository "rev-list" "--reverse" head)))))

(defun check-commits (repository commits &key (stream *standard-output*))
  "Check each of COMMITS in REPOSITORY, reporting the result of each on STREAM.
Return true when every commit passes."
  (let ((failures 0))
    (dolist (commit commits)
      (when (plusp (length commit))
        (let ((problem (check-commit (commit-object repository commit))))
          (cond (problem
                 (incf failures)
                 (format stream "FAIL ~A: ~A~%" commit problem))
                (t
                 (format stream "ok   ~A~%" commit))))))
    (format stream "~D commit~:P checked, ~D failure~:P.~%"
            (count-if #'plusp commits :key #'length) failures)
    (zerop failures)))
