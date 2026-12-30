;; SPDX-License-Identifier: GPL-3.0-or-later
(use-modules (berkle-os packages linux) (guix packages) (guix base32))
(define (require condition message)
  (unless condition (error message)))
(define src (package-source berkle-linux-libre))
(require (equal? "7.4" (package-version berkle-linux-libre)) "wrong kernel version")
(require (equal? "linux-libre" (package-name berkle-linux-libre)) "wrong kernel family")
(require (member "https://linux-libre.fsfla.org/pub/linux-libre/releases/7.4-gnu/linux-libre-7.4-gnu.tar.xz"
                 (origin-uri src)) "missing official Linux-libre source")
(require (equal? (base32 "1gfd08i143fib35rlid635p36zl95qf56jjxk8l2m0zxlaavgbyc")
                 (content-hash-value (origin-hash src))) "wrong source SHA-256")
(require (equal? '("x86_64-linux") (package-supported-systems berkle-linux-libre)) "unexpected architecture")
(display "BerkleOS Linux-libre candidate metadata PASS\n")
