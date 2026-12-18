base_url <- "https://raw.githubusercontent.com/hafen/grid-designer/master"

url <- sprintf("%s/grid_list.json", base_url)
grid_list <- jsonlite::fromJSON(url)

save_grid <- function(x, res) {
  class(res) <- c("geofacet_grid", "data.frame")
  assign(x, res)
  save(list = x, file = file.path("data", paste0(x, ".rda")), compress = "bzip2")
}

## read in any that haven't been stored in package yet
##---------------------------------------------------------

# get list of new ones to read in
nms <- setdiff(grid_list$name, gsub("\\.rda", "", list.files("data")))
# setdiff(gsub("\\.rda", "", list.files("data")), grid_list$name)

# nms <- grid_list$name # to re-read all grids

# make sure all have a ref image
sort(nchar(grid_list$ref_img))

lapply(nms, function(x) {
  message(x)
  urlstr <- sprintf("%s/grids/%s.csv", base_url, x)
  res <- data.frame(readr::read_csv(url(urlstr), na = "", show_col_types = FALSE))
  save_grid(x, res)
})

# the "geofacet_grid" class must come before "data.frame" so that dplyr and
# other vctrs-based tools treat grids as data frames (see issue #437)
# to fix the class order of grids that are already stored:
# for (x in setdiff(grid_list$name, nms)) {
#   e <- new.env(); load(file.path("data", paste0(x, ".rda")), e)
#   save_grid(x, data.frame(e[[x]]))
# }

## make sure grids are good
##---------------------------------------------------------

# reload so that the newly saved grids are available
pkgload::load_all()
nms <- grid_list$name # to re-read all grids
for (nm in nms)
  check_grid(get(nm, "package:geofacet"))

## update documentation - generate R/grid_docs.R
##---------------------------------------------------------

doc_string <- paste0("#' Geo Grids
#'
#' @name grids
#' @docType data
#' @keywords data
#' @description ",
  "There are now ", nrow(grid_list), " grids available in this package and more online. ",
  "To view a full list of available grids, see ",
  "[here](https://raw.githubusercontent.com/hafen/grid-designer/master/grid_list.json). ",
  "To create and submit your own grid, see ",
  "[here](https://hafen.github.io/grid-designer/). ",
  "To see several examples of grids being used to visualize data, see \\code{\\link{facet_geo}}.
#' @rdname grids
#' @md
NULL
")

for (ii in seq_len(nrow(grid_list))) {
  x <- grid_list[ii, ]
  doc_string <- paste0(doc_string, "
#' @name ", x$name, "
#' @description
#' * **", x$name, ":** ", sub("\\.$", "", x$desc), ".",
  ifelse(is.na(x$contrib), "",
    paste0(" Thanks to ", basename(x$contrib), ".")), "
#' @usage ", x$name, "
#' @rdname grids
#' @md
NULL
"
)
}

cat(doc_string, file = "R/grid_docs.R")

document()

## generate R/valid_grids.R
##---------------------------------------------------------

nms <- paste0("\"", paste0(grid_list$name, collapse = "\", \""), "\"")
txt <- paste0(strwrap(paste0(".valid_grids <- c(", nms, ")"), 80, exdent = 2), collapse = "\n")
cat(paste0(txt, "\n"), file = "R/valid_grids.R")
