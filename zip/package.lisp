(defpackage :han.zip
  (:use :cl)
  (:export :help :version
           :zip-error :zip-format-error :zip-integrity-error
           :unsupported-zip-feature :zip-limit-error
           :open-archive :close-archive :with-open-archive
           :archive-comment-length :list-entries :find-entry
           :entry-name :entry-method :entry-external-attributes
           :entry-compressed-size :entry-size :entry-crc32
           :read-entry :map-entry-chunks :verify-archive))

(in-package :han.zip)

(defun help (&optional (stream *standard-output*))
  (let ((text "han.zip v0.4.0
Read regular STORE and DEFLATE members in a single-disk classic ZIP.
Use with-open-archive, list-entries and find-entry for metadata.
Check archive-comment-length and entry-external-attributes for stricter policies.
read-entry and map-entry-chunks validate one member. verify-archive checks all.
"))
    (when stream (write-string text stream))
    text))

(defun version (&optional (stream *standard-output*))
  (let ((version "0.4.0"))
    (when stream (format stream "han.zip v~A~%" version))
    version))

(define-condition zip-error (simple-error) ())
(define-condition zip-format-error (zip-error) ())
(define-condition zip-integrity-error (zip-error) ())
(define-condition unsupported-zip-feature (zip-error) ())
(define-condition zip-limit-error (zip-error) ())

(defun fail (kind message &rest args)
  (error kind :format-control message :format-arguments args))

(defun malformed (message &rest args)
  (apply #'fail 'zip-format-error message args))

(defun unsupported (feature)
  (fail 'unsupported-zip-feature "Unsupported ZIP feature: ~A." feature))

(defun check-limit (value maximum label)
  (when (> value maximum)
    (fail 'zip-limit-error "ZIP ~A (~D) exceeds the limit (~D)." label value maximum)))
