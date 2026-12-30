# Initial kernel candidate

BerkleOS targets Linux-libre 7.4-gnu on x86_64. The official FSFLA source archive was verified against its detached signature before this recipe was prepared.

- Source: <https://linux-libre.fsfla.org/pub/linux-libre/releases/7.4-gnu/linux-libre-7.4-gnu.tar.xz>
- SHA-256: `ccafb795a2fd832a289a5d4a531c2e897e336e19a6459acb58d10d122202cdbd`
- Verified signing fingerprint: `474402C8C582DAFBE389C427BCB7CF877E7D47A7`
- GNU Guix revision: `6f2d8a702e3a8a3587ab33e751ed061bb99af3d4`

The candidate reuses Guix's Linux-libre builder, configuration and standard free patches. The Guix revision is fixed because the constructor is an internal upstream interface. Re-evaluate the package and tests before changing the pin.

From the repository root:

```sh
guix time-machine -C channels.scm -- repl tests/channel-policy.scm
guix time-machine -C channels.scm -- repl -L modules tests/kernel-metadata.scm
guix time-machine -C channels.scm -- build -L modules \
  -e '(@ (berkle-os packages linux) berkle-linux-libre)' --derivations
```

Initial checks of package metadata and derivation evaluation passed with the pinned Guix revision in an existing development environment. This does **not** yet qualify a pure-channel profile or prove a working kernel build. The next gates are authenticating the sole official Guix channel in isolation, compiling all required modules, auditing the closure and performing installation/boot tests in a VM. No production image is claimed.
