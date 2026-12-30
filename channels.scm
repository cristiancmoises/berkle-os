;; SPDX-License-Identifier: GPL-3.0-or-later
;; The sole upstream channel.  Authentication must remain enabled.
(use-modules (guix channels))
(list (channel
       (name 'guix)
       (url "https://git.guix.gnu.org/guix.git")
       (branch "master")
       (commit "6f2d8a702e3a8a3587ab33e751ed061bb99af3d4")
       (introduction
        (make-channel-introduction
         "9edb3f66fd807b096b48283debdcddccfea34bad"
         (openpgp-fingerprint
          "BBB0 2DDF 2CEA F6A8 0D1D E643 A2A0 6DF2 A33A 54FA")))))
