# Installer live candidate

`systems/live.scm` inherits the pinned official GNU Guix installation system, changes its label and hostname to BerkleOS, selects the candidate Linux-libre kernel, sets English as the default locale, and adds a short freedom notice. SSH and mDNS service discovery are removed from this first local-console candidate. The upstream live guest is passwordless; this is deliberately not a production workstation configuration.

The candidate contains the four upstream GNU Guix default firmware packages, whose exact names are checked by the policy test. Top-level packages must declare licenses. A full source, functional-data and transitive-license audit is still required; having a declared license does not itself establish that all contents comply with GNU FSDG.

Run from the repository root:

```sh
guix time-machine -C channels.scm -- repl -L modules tests/live-policy.scm
```

Initial policy evaluation passed with the pinned Guix revision in the development environment. A pure authenticated Guix-only profile, build, boot and installed-system tests remain pending. The inherited upstream installer still generates Guix system configurations: separately qualify the generated configuration and ensure it retains BerkleOS branding, Linux-libre 7.4, only free firmware and the approved channel policy. Do not advertise the current installer as fully qualified. A graphical desktop option must also be tested before release.
