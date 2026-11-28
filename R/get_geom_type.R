#' Get the geometry type of an sf object
#'
#' @param x An `sf` object.
#' @return A character string giving the unique geometry type(s) present,
#'   comma-separated if more than one type is present.
#' @export
get_geom_type <- function(x) {
  paste(unique(as.character(sf::st_geometry_type(x))), collapse = ", ")
}
