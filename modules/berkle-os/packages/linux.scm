;; SPDX-License-Identifier: GPL-3.0-or-later
(define-module (berkle-os packages linux)
  #:use-module (gnu packages linux)
  #:use-module (guix packages)
  #:export (berkle-linux-libre))

;; Linux-libre 7.4-gnu from the FSFLA distribution, checked against its
;; detached signature and pinned by SHA-256.  Use the pinned Guix kernel
;; constructor and configuration rather than a patched nonfree kernel.
;; The constructor is an internal Guix interface: review it each time the
;; pinned Guix commit changes.  The candidate has not yet been built.
(define berkle-linux-libre
  ((@@ (gnu packages linux) make-linux-libre)
   "7.4" "gnu"
   "1gfd08i143fib35rlid635p36zl95qf56jjxk8l2m0zxlaavgbyc"
   '("x86_64-linux")
   #:configuration-file (@@ (gnu packages linux) kernel-config)))
