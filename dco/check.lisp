;;;; check.lisp
;;;; Command-line entry point of the DCO check.
;;;;
;;;; Usage: sbcl --script check.lisp REPOSITORY HEAD [BASE]
;;;; Checks the commits reachable from HEAD and not from BASE; with no BASE, or
;;;; a BASE of forty or sixty-four zeros (a new branch), every commit reachable
;;;; from HEAD.
;;;;
;;;; Copyright (c) 2026 The EigenLisp Contributors. MIT License.

(load (merge-pathnames "dco.lisp" *load-truename*))

(defun null-object-name-p (name)
  "True when NAME consists of zeros only, as Git reports for a new branch."
  (and (plusp (length name)) (every (lambda (character) (char= character #\0)) name)))

(let ((arguments (uiop:command-line-arguments)))
  (unless (<= 2 (length arguments) 3)
    (format *error-output* "Usage: check.lisp REPOSITORY HEAD [BASE]~%")
    (uiop:quit 2))
  (destructuring-bind (repository head &optional base) arguments
    (let ((base (and base (not (null-object-name-p base)) base)))
      (uiop:quit
       (if (eigl-dco:check-commits repository
                                   (eigl-dco:commits-in-range repository base head))
           0
           1)))))
