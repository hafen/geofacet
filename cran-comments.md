## Release summary

This release fixes a bug where panels were drawn in the wrong grid positions with ggplot2 4.0, which affects every plot made with the current CRAN version of geofacet. It also adds 70 new grids and fixes several smaller bugs, listed in NEWS.md.

## Test environments

* local macOS 27.3 install, R 4.5.3
* ubuntu 26.04 (on GitHub Actions), R 4.6.2
* win-builder (devel and release)

## R CMD check results

0 errors | 0 warnings | 0 notes

## Reverse dependencies

We checked all 6 reverse dependencies, comparing R CMD check results across CRAN and dev versions of this package. We saw 0 new problems and failed to check 0 packages.
