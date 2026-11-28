#' Clean noise data
#'
#' Takes the raw noise data loaded by load_noise_data() and converts
#' the German text categories into readable numeric decibel values.
#' Handles both daytime (Lden) and nighttime (Lnight) categories.
#'
#' @param noise_data An sf object from load_noise_data().
#' @return An sf object with a new numeric column noise_db.
#' @examples
#' noise <- clean_noise_data(noise_sample)
#' head(noise)
#' @export
clean_noise_data <- function(noise_data) {
  if (!inherits(noise_data, "sf")) stop("noise_data must be an sf object. Run load_noise_data() first.")
  sf::sf_use_s2(FALSE)
  noise_data$noise_db <- dplyr::case_when(
    noise_data$category == "Lden5559"   ~ 55,
    noise_data$category == "Lden6064"   ~ 60,
    noise_data$category == "Lden6569"   ~ 65,
    noise_data$category == "Lden7074"   ~ 70,
    noise_data$category == "LdenAb75"   ~ 75,
    noise_data$category == "Lnight5054" ~ 50,
    noise_data$category == "Lnight5559" ~ 55,
    noise_data$category == "Lnight6064" ~ 60,
    noise_data$category == "Lnight6569" ~ 65,
    noise_data$category == "LnightAb70" ~ 70
  )
  noise_data
}
