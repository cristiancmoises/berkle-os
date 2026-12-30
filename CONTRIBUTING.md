# Contribution and release policy

BerkleOS aims to follow the GNU Free System Distribution Guidelines.

- Every new package, firmware, font, asset or other functional data must have an identified source and compatible free license; unresolved licensing issues block inclusion.
- Use authenticated GNU Guix channel inputs. Additional recipes must be reviewed for freedom, including transitive inputs and bootstrap requirements.
- Do not add nonfree repositories, proprietary driver installers, download prompts or recommendations for nonfree software. Do not include secrets, private build logs or private system configuration in commits.
- Document the exact inputs, checksums, build and test results for ISO releases; validate installation, boot, hardware limitations and user-facing documentation.
- Do not claim FSF endorsement before it is granted.

Submit focused changes with evidence of tests and license review.

## Reporting nonfree content

Please report suspected nonfree software, firmware, functional data, fonts,
guest images, package feeds, or recommendations through the
[public issue tracker](https://codeberg.org/berkeley/berkle-os/issues).
For sensitive details, use the maintainer address listed in the repository
profile rather than posting private information in an issue.

The maintainers will investigate reports promptly, record the affected
artifact and source revision, and correct or remove nonfree content from
the distribution before issuing affected release images. We will document
the resolution and communicate it back to the GNU free-distribution review
team when they raise an issue. A report or review is not an endorsement.

Release acceptance includes the complete live and installed closure,
sources and build-time dependencies, included artwork and fonts, default
microVM images and firmware, enabled package catalogs, and user-facing
browser/download behavior. A free license on a top-level package alone
does not establish that these artifacts and recommendations are free.
