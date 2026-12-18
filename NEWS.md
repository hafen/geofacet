Version 0.2.5
----------------------------------------------------------------------

- Fix panels being drawn in the wrong grid positions with ggplot2 4.0 (#448, #454, #459)
- Add 70 new grids
- Remove rows with a missing value in the facet column, where they used to cause an error (#362)
- Make grid objects work with dplyr and other vctrs-based tools by putting the `geofacet_grid` class before `data.frame` (#437)
- Remove the strips of empty grid cells when `strip.position` is "left", "right" or "bottom" (#237)
- Ignore `dir` in `facet_geo()` with a message, since the grid sets the panel positions (#236)
- Document that layers with their own data should come before `facet_geo()` (#133)

Version 0.2.4
----------------------------------------------------------------------

- Update to be compatible with ggplot2 4.0.0

Version 0.2.2
----------------------------------------------------------------------

- Remove dependency on imguR
- Fix issue to be compatible with new ggplot2 release
- Add many new grids

Version 0.2.1
----------------------------------------------------------------------

- Fix issue with unicode characters in grid names

Version 0.2
----------------------------------------------------------------------

- Add many new grids
- Update to be compatible with ggplot2 updates
- Change vignette builder to pkgdown

Version 0.1
----------------------------------------------------------------------

- Add `get_geofacet_grob()` function (0.1.11)
- Fix minor CRAN issue (0.1.10)
- Add new grids (0.1.9)
- Integration with geogrid package with new function `grid_auto()` (0.1.9)
- Fix issue with plotting in R Markdown and ggsave (0.1.9)
- Search for data in layers as well as global data for facet setup (0.1.9)
- Fix bug in filtering gtable with large grids (0.1.8)
- Several new grids (0.1.8)
- Several new grids (0.1.7)
- Add plot method in addition to print method for facet_geo objects (0.1.7)
- 17 new grids
- Fix vignette redirect
