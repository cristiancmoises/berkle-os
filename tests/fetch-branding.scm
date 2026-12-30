;; SPDX-License-Identifier: GPL-3.0-or-later
(use-modules (gnu system) (guix packages) (srfi srfi-1)
             (berkle-os packages fetch))
(define os (primitive-load "systems/live.scm"))
(for-each
 (lambda (wanted)
   (let ((matches (filter (lambda (p) (string=? (package-name p) (package-name wanted)))
                          (operating-system-packages os))))
     (unless (and (= 1 (length matches)) (eq? (car matches) wanted))
       (error "wrong or absent branded fetch provider" (package-name wanted)))))
 (list berkle-fastfetch berkle-pfetch))
(display "Berkle fetch live selection PASS\n")
