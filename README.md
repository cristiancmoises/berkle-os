# BerkleOS GNU/Linux

**Free by design.**

BerkleOS is an independent GNU/Linux distribution project built on GNU Guix and intended to include only free software. Its design emphasizes user freedom, reproducible system configurations, security and transparent development.

[Leia em português](README.pt-BR.md)

## Status

Early development. The repository does not yet contain a released installation image. Linux-libre 7.4 is the intended initial kernel series; an authenticated GNU Guix-only build, dependency review, installation and boot tests are still required. BerkleOS aims to meet the [GNU Free System Distribution Guidelines](https://www.gnu.org/distros/free-system-distribution-guidelines.html). It is not currently endorsed by the Free Software Foundation.

## Project principles

- Respect the four essential software freedoms, including the freedom to modify and redistribute the system.
- Distribute only free software, firmware and functional data; review dependencies, build inputs and bundled assets.
- Keep installation and package recommendations free of nonfree software.
- Make system configuration and build procedures available as source, with authenticated inputs and reproducibility checks.
- Document supported hardware and security limitations honestly.

## Development

The initial system configuration and installer qualification are under development. See [CONTRIBUTING.md](CONTRIBUTING.md) for the acceptance policy.

Original project materials are licensed under GPL-3.0-or-later unless otherwise specified. Third-party components retain their respective free licenses. See [LICENSE](LICENSE).

### Terminal identity

The live candidate defaults to the display name **Berkle OS Gnu+Linux System** in Fastfetch and Pfetch, with the original Security Ops terminal art under [CC BY-SA 4.0](modules/berkle-os/terminal-art/ARTWORK-LICENSE.md). The wrappers report the actual running kernel and hardware. The native GNU-only ISO build and installed-system validation remain pending.

Report suspected nonfree content through the [reporting and correction policy](CONTRIBUTING.md#reporting-nonfree-content).
