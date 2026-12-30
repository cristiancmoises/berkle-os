;;; BerkleOS terminal identity. Upstream binaries and hardware detection
;;; remain unchanged; the default artwork is the maintainer's exact three logos.
;;; SPDX-License-Identifier: AGPL-3.0-or-later
(define-module (berkle-os packages fetch)
  #:use-module (gnu packages admin)
  #:use-module (gnu packages base)
  #:use-module (gnu packages bash)
  #:use-module (guix packages)
  #:use-module (guix gexp)
  #:use-module (guix build-system trivial)
  #:use-module ((guix licenses) #:prefix license:)
  #:export (berkle-fastfetch berkle-pfetch))

(define %fetch-assets (local-file "../terminal-art" "berkle-fetch-assets"
                                 #:recursive? #t))

(define (berkle-fetch upstream)
  (let ((name (package-name upstream)))
    (package
      (inherit upstream)
      (name name)
      (source #f)
      (build-system trivial-build-system)
      (outputs '("out"))
      (inputs (list upstream bash-minimal coreutils))
      (native-inputs '())
      (propagated-inputs '())
      (arguments
       (list
        #:modules '((guix build utils))
        #:builder
        #~(begin
            (use-modules (guix build utils))
            (let* ((upstream #$upstream)
                   (bin (string-append #$output "/bin"))
                   (art (string-append #$output "/share/berkle-fetch"))
                   (wrapper (string-append bin "/" #$name))
                   (shell #$(file-append bash-minimal "/bin/sh"))
                   (stty #$(file-append coreutils "/bin/stty")))
              (mkdir-p bin)
              (mkdir-p art)
              (for-each (lambda (file)
                          (copy-file (string-append #$%fetch-assets "/" file)
                                     (string-append art "/" file)))
                        '("berkle.txt" "berkle-small.txt"
                          "berkle-tty.txt" "config.json" "pfetch.sh"
                          "ARTWORK-LICENSE.md"))
              (copy-file (string-append #$%fetch-assets "/" #$name "-wrapper.sh")
                         wrapper)
              (chmod wrapper #o755)
              (chmod (string-append art "/pfetch.sh") #o644)
              (substitute* (list wrapper (string-append art "/pfetch.sh"))
                (("@SHELL@") shell)
                (("@REAL@") (string-append upstream "/bin/" #$name))
                (("@ART@") art)
                (("@STTY@") stty))))))
      (synopsis (string-append (package-synopsis upstream)
                               " with BerkleOS terminal identity"))
      (description (string-append (package-description upstream)
                                  "  This wrapper provides the Berkle OS Gnu+Linux System logo and default display name while retaining real system diagnostics and user configuration."))
      (license (list (package-license upstream) license:agpl3+ license:cc-by-sa4.0)))))

(define berkle-fastfetch (berkle-fetch fastfetch))
(define berkle-pfetch (berkle-fetch pfetch))
