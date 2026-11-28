#' Load traffic noise data for Munster
#'
#' Loads the 2022 road traffic noise mapping data for Munster
#' directly from the City of Munster Open Data Portal. If the
#' URL is unavailable, falls back to the built-in sample dataset.
#'
#' @param time_of_day character. Either "day" or "night". Default is "day".
#' @return An sf object with noise polygons.
#' @examples
#' \dontrun{
#' noise <- load_noise_data("day")
#' }
#' @export
load_noise_data <- function(time_of_day = "day") {
  if (!time_of_day %in% c("day", "night")) stop("Use 'day' or 'night'")
  sf::sf_use_s2(FALSE)
  url <- if (time_of_day == "day") {
    "https://opendata.stadt-muenster.de/sites/default/files/laerm_stra%C3%9Fe_tag.json"
  } else {
    "https://opendata.stadt-muenster.de/sites/default/files/laerm_stra%C3%9Fe_nacht.json"
  }
  tryCatch({
    message("Loading ", time_of_day, "time noise data from portal...")
    sf::read_sf(url) |> sf::st_make_valid()
  }, error = function(e) {
    message("Portal unavailable. Using built-in sample dataset instead.")
    if (time_of_day == "day") {
      muensterNoise::noise_sample
    } else {
      muensterNoise::noise_night_sample
    }
  })
}

#' Load park data for Munster
#'
#' Fetches park polygons for Munster from OpenStreetMap. If the
#' server is unavailable, falls back to the built-in sample dataset.
#'
#' @param city character. City name for OSM query. Default is "Munster, Germany".
#' @return An sf object with park polygons.
#' @examples
#' \dontrun{
#' parks <- load_parks_data()
#' }
#' @export
load_parks_data <- function(city = "M\u00fcnster, Germany") {
  sf::sf_use_s2(FALSE)
  tryCatch({
    message("Fetching park data from OpenStreetMap...")
    osmdata::opq(bbox = city, timeout = 60) |>
      osmdata::add_osm_feature(key = "leisure", value = "park") |>
      osmdata::osmdata_sf() |>
      (\(x) sf::st_make_valid(x$osm_polygons))()
  }, error = function(e) {
    tryCatch({
      message("Main server failed, trying backup...")
      osmdata::set_overpass_url("https://overpass.kumi.systems/api/interpreter")
      osmdata::opq(bbox = city, timeout = 60) |>
        osmdata::add_osm_feature(key = "leisure", value = "park") |>
        osmdata::osmdata_sf() |>
        (\(x) sf::st_make_valid(x$osm_polygons))()
    }, error = function(e) {
      message("OSM unavailable. Using built-in sample dataset instead.")
      muensterNoise::parks_sample
    })
  })
}
