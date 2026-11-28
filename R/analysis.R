utils::globalVariables(c("noise_db", "area_km2"))

#' Summarise noise levels
#'
#' Takes cleaned noise data and returns a summary table showing
#' how many polygons and how much area falls in each noise category.
#'
#' @param noise_data An sf object from clean_noise_data().
#' @return A data frame with noise levels, polygon counts and total area.
#' @examples
#' noise <- clean_noise_data(noise_sample)
#' noise_summary(noise)
#' @export
noise_summary <- function(noise_data) {
  if (!inherits(noise_data, "sf")) stop("noise_data must be an sf object. Run clean_noise_data() first.")
  if (!"noise_db" %in% names(noise_data)) stop("Run clean_noise_data() first.")
  noise_data$area_km2 <- as.numeric(sf::st_area(noise_data)) / 1e6
  noise_data |>
    sf::st_drop_geometry() |>
    dplyr::group_by(noise_db) |>
    dplyr::summarise(
      n_polygons     = dplyr::n(),
      total_area_km2 = round(sum(area_km2), 2)
    )
}

#' Find noise hotspots
#'
#' Identifies areas where noise levels exceed a given threshold.
#'
#' @param noise_data An sf object from clean_noise_data().
#' @param threshold_db numeric. Noise threshold in dB(A). Default is 53.
#' @return An sf object of polygons exceeding the threshold.
#' @examples
#' noise <- clean_noise_data(noise_sample)
#' noise_hotspots(noise, threshold_db = 53)
#' @export
noise_hotspots <- function(noise_data, threshold_db = 53) {
  if (!inherits(noise_data, "sf")) stop("noise_data must be an sf object. Run clean_noise_data() first.")
  if (!"noise_db" %in% names(noise_data)) stop("Run clean_noise_data() first.")
  if (!is.numeric(threshold_db)) stop("threshold_db must be a number.")
  hotspots <- noise_data[noise_data$noise_db > threshold_db, ]
  hotspots$area_km2 <- as.numeric(sf::st_area(hotspots)) / 1e6
  message(nrow(hotspots), " hotspot polygons exceed ", threshold_db, " dB(A).")
  return(hotspots)
}

#' Join noise zones with parks
#'
#' Spatially joins noise data with park polygons to identify which
#' parks fall inside loud noise zones.
#'
#' @param noise_data An sf object from clean_noise_data().
#' @param parks An sf object from load_parks_data().
#' @return An sf object of parks with noise level information added.
#' @examples
#' noise <- clean_noise_data(noise_sample)
#' join_noise_parks(noise, parks_sample)
#' @export
join_noise_parks <- function(noise_data, parks) {
  if (!inherits(noise_data, "sf")) stop("noise_data must be an sf object.")
  if (!inherits(parks, "sf")) stop("parks must be an sf object.")
  if (!"noise_db" %in% names(noise_data)) stop("Run clean_noise_data() first.")
  parks <- sf::st_transform(parks, crs = sf::st_crs(noise_data))
  result <- sf::st_join(parks, noise_data[, "noise_db"])
  message(nrow(result), " parks joined with noise data.")
  return(result)
}

#' Compare day and night noise
#'
#' Compares daytime and nighttime noise data to show how much area
#' is loud during the day versus at night across Munster.
#'
#' @param noise_day An sf object of daytime noise from clean_noise_data().
#' @param noise_night An sf object of nighttime noise from clean_noise_data().
#' @return A data frame comparing area by noise level for day and night.
#' @examples
#' noise_day   <- clean_noise_data(noise_sample)
#' noise_night <- clean_noise_data(noise_night_sample)
#' day_night_comparison(noise_day, noise_night)
#' @export
day_night_comparison <- function(noise_day, noise_night) {
  if (!inherits(noise_day, "sf")) stop("noise_day must be an sf object.")
  if (!inherits(noise_night, "sf")) stop("noise_night must be an sf object.")
  if (!"noise_db" %in% names(noise_day)) stop("Run clean_noise_data() on noise_day first.")
  if (!"noise_db" %in% names(noise_night)) stop("Run clean_noise_data() on noise_night first.")
  noise_day$area_km2   <- as.numeric(sf::st_area(noise_day)) / 1e6
  noise_night$area_km2 <- as.numeric(sf::st_area(noise_night)) / 1e6
  day_summary <- noise_day |>
    sf::st_drop_geometry() |>
    dplyr::group_by(noise_db) |>
    dplyr::summarise(area_day_km2 = round(sum(area_km2), 2))
  night_summary <- noise_night |>
    sf::st_drop_geometry() |>
    dplyr::group_by(noise_db) |>
    dplyr::summarise(area_night_km2 = round(sum(area_km2), 2))
  dplyr::full_join(day_summary, night_summary, by = "noise_db")
}

#' Map noise levels
#'
#' Produces an interactive map of traffic noise levels across Munster.
#'
#' @param noise_data An sf object from clean_noise_data().
#' @return A tmap object showing noise levels.
#' @examples
#' \dontrun{
#' noise <- clean_noise_data(noise_sample)
#' noise_map(noise)
#' }
#' @export
noise_map <- function(noise_data) {
  if (!inherits(noise_data, "sf")) stop("noise_data must be an sf object. Run clean_noise_data() first.")
  if (!"noise_db" %in% names(noise_data)) stop("Run clean_noise_data() first.")
  tmap::tmap_mode("view")
  tmap::tm_shape(noise_data) +
    tmap::tm_polygons(
      col        = "noise_db",
      palette    = "YlOrRd",
      title      = "Noise level dB(A)",
      alpha      = 0.7,
      border.col = NULL,
      showNA     = FALSE
    ) +
    tmap::tm_basemap("CartoDB.Positron")
}
