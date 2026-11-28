#' @importFrom graphics barplot abline legend par text
NULL

#' Create a noise zone object
#' @param noise_db Numeric noise level in dB
#' @param area_km2 Numeric area in km2
#' @param time_of_day Character either day or night
#' @examples
#' zone <- new_noise_zone(noise_db = 65, area_km2 = 4.2, time_of_day = "day")
#' print(zone)
#' summary(zone)
#' plot(zone)
#' @export
new_noise_zone <- function(noise_db, area_km2, time_of_day = "day") {
  obj <- list(noise_db = noise_db, area_km2 = area_km2, time_of_day = time_of_day)
  class(obj) <- c("noise_zone", "list")
  obj
}

#' @export
print.noise_zone <- function(x, ...) {
  cat("Noise Zone\n")
  cat("Time of day:", x$time_of_day, "\n")
  cat("Noise level:", x$noise_db, "dB(A)\n")
  cat("Area affected:", x$area_km2, "km2\n")
}

#' @export
summary.noise_zone <- function(object, ...) {
  cat("Noise level:", object$noise_db, "dB(A)\n")
  if (object$noise_db >= 75) cat("Risk level: Extreme\n")
  else if (object$noise_db >= 70) cat("Risk level: Severe\n")
  else if (object$noise_db >= 65) cat("Risk level: Very Loud\n")
  else if (object$noise_db >= 60) cat("Risk level: Loud\n")
  else cat("Risk level: Moderate\n")
}

#' @export
plot.noise_zone <- function(x, ...) {
  par(mar = c(4, 4, 3, 1))
  levels <- c(53, 55, 60, 65, 70, 75)
  labels <- c("Safe", "Moderate", "Loud", "Very Loud", "Severe", "Extreme")
  colors <- c("green3", "yellow", "orange", "orangered", "red", "darkred")
  barplot(
    height    = levels,
    names.arg = labels,
    col       = colors,
    main      = paste("Noise Zone |", x$time_of_day, "|", x$noise_db, "dB(A)"),
    ylab      = "dB(A)",
    ylim      = c(0, 90),
    border    = NA
  )
  abline(h = x$noise_db, col = "black", lwd = 2, lty = 2)
  text(4, x$noise_db + 3, paste("This zone:", x$noise_db, "dB(A)"), col = "black")
}
