;;;; test.lisp
;;;; Tests of the DCO check.
;;;;
;;;; Usage: sbcl --script test.lisp
;;;;
;;;; Copyright (c) 2026 The EigenLisp Contributors. MIT License.

(load (merge-pathnames "dco.lisp" *load-truename*))

(defpackage #:eigl-dco-test
  (:use #:common-lisp #:eigl-dco)
  (:documentation "Tests of the DCO check."))

(in-package #:eigl-dco-test)

(defvar *failures* 0
  "The number of failed assertions.")

(defun %check (description value)
  "Report whether VALUE is true under DESCRIPTION, and count a failure."
  (format t "~:[FAIL~;ok  ~] ~A~%" value description)
  (unless value
    (incf *failures*)))

(defun %commit (author message &optional (newline (string #\Newline)))
  "Return the text of a commit object by AUTHOR with MESSAGE, its lines ended
by NEWLINE."
  (with-output-to-string (stream)
    (dolist (line (list* "tree 0"
                         (format nil "author ~A 1797947806 -0500" author)
                         (format nil "committer ~A 1797947806 -0500" author)
                         ""
                         message))
      (write-string line stream)
      (write-string newline stream))))

(defparameter *quoted* "\"the Phoeron\" Colin J.E. Lupton <thephoeron@protonmail.com>"
  "An identity whose name begins with a quotation mark.")

(%check "a matching sign-off passes"
        (null (check-commit (%commit *quoted*
                                     (list "Subject" ""
                                           (format nil "Signed-off-by: ~A" *quoted*))))))
(%check "a matching sign-off passes with CR LF line ends"
        (null (check-commit (%commit *quoted*
                                     (list "Subject" ""
                                           (format nil "Signed-off-by: ~A" *quoted*))
                                     (coerce '(#\Return #\Newline) 'string)))))
(%check "a sign-off among other trailers passes"
        (null (check-commit (%commit *quoted*
                                     (list "Subject" ""
                                           "Co-authored-by: Claude <noreply@anthropic.com>"
                                           (format nil "Signed-off-by: ~A" *quoted*))))))
(%check "a missing sign-off fails"
        (check-commit (%commit *quoted* (list "Subject"))))
(%check "a sign-off without the leading quotation mark fails"
        (check-commit (%commit *quoted*
                               (list "Subject" ""
                                     "Signed-off-by: the Phoeron\" Colin J.E. Lupton <thephoeron@protonmail.com>"))))
(%check "an author without the leading quotation mark fails"
        (check-commit (%commit "the Phoeron\" Colin J.E. Lupton <thephoeron@protonmail.com>"
                               (list "Subject" ""
                                     (format nil "Signed-off-by: ~A" *quoted*)))))
(%check "a malformed sign-off fails"
        (check-commit (%commit "A <a@b>" (list "Subject" "" "Signed-off-by: A"))))
(%check "the author identity is parsed exactly"
        (string= *quoted* (commit-author (%commit *quoted* (list "Subject")))))
(%check "well-formed identities are recognized"
        (and (well-formed-identity-p "A B <a@b>")
             (not (well-formed-identity-p "<a@b>"))
             (not (well-formed-identity-p "A B a@b"))
             (not (well-formed-identity-p "A B <ab>"))))

(format t "~D failure~:P.~%" *failures*)
(uiop:quit (if (zerop *failures*) 0 1))
