;; SPDX-License-Identifier: GPL-3.0-or-later
;; Initial installer-live candidate; not an installation-ready release.
(use-modules (gnu system)
             (gnu system install)
             (gnu services)
             (gnu services ssh)
             (gnu services avahi)
             (srfi srfi-1)
             (berkle-os packages linux)
             (berkle-os packages fetch))

(operating-system
  (inherit installation-os)
  (host-name "berkleos")
  (label "BerkleOS GNU/Linux installation candidate")
  (timezone "Etc/UTC")
  (locale "en_US.utf8")
  (kernel berkle-linux-libre)
  ;; Restrict firmware to the pinned upstream GNU Guix default set.
  (firmware %base-firmware)
  (packages (cons* berkle-fastfetch berkle-pfetch
                   (operating-system-packages installation-os)))
  ;; The live guest has an empty local password.  Do not offer remote login
  ;; or mDNS service discovery from this initial installer image.
  (services (remove (lambda (service)
                     (memq (service-kind service)
                           (list openssh-service-type avahi-service-type)))
                   (operating-system-user-services installation-os)))
  (issue "\nWelcome to the BerkleOS GNU/Linux installation candidate.\nFree software respects your freedom to run, study, share and modify it.\nSee https://www.gnu.org/philosophy/free-sw.html\nThis is a development image, not a production release.\n"))
