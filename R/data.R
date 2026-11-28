#' Sample of daytime traffic noise data for Münster
#'
#' A sample of 100 polygons from the 2022 road traffic noise
#' mapping for Münster, Germany, covering daytime noise levels.
#'
#' @format An sf object with 100 rows and 3 columns:
#' \describe{
#'   \item{category}{Noise level category e.g. Lden5559}
#'   \item{oid}{Unique identifier}
#'   \item{geometry}{Polygon geometry}
#' }
#' @source City of Münster Open Data Portal
"noise_sample"

#' Sample of nighttime traffic noise data for Münster
#'
#' A sample of 100 polygons from the 2022 road traffic noise
#' mapping for Münster, Germany, covering nighttime noise levels.
#'
#' @format An sf object with 100 rows and 3 columns:
#' \describe{
#'   \item{category}{Noise level category e.g. Lden5559}
#'   \item{oid}{Unique identifier}
#'   \item{geometry}{Polygon geometry}
#' }
#' @source City of Münster Open Data Portal
"noise_night_sample"

#' Sample of park polygons for Münster
#'
#' A sample of 50 park polygons for the city of Münster,
#' Germany, sourced from OpenStreetMap.
#'
#' @format An sf object with 50 rows and several columns:
#' \describe{
#'   \item{name}{Name of the park}
#'   \item{geometry}{Polygon geometry}
#' }
#' @source OpenStreetMap contributors, ODbL 1.0
"parks_sample"

#' Full daytime traffic noise data for Munster
#'
#' Complete 2022 road traffic noise mapping for Munster, Germany,
#' covering daytime noise levels for all major roads.
#'
#' @format An sf object with noise polygons and columns:
#' \describe{
#'   \item{category}{Noise level category e.g. Lden5559}
#'   \item{oid}{Unique identifier}
#'   \item{geometry}{Polygon geometry}
#' }
#' @source City of Munster Open Data Portal
"noise_full_day"

#' Full nighttime traffic noise data for Munster
#'
#' Complete 2022 road traffic noise mapping for Munster, Germany,
#' covering nighttime noise levels for all major roads.
#'
#' @format An sf object with noise polygons and columns:
#' \describe{
#'   \item{category}{Noise level category e.g. Lnight5054}
#'   \item{oid}{Unique identifier}
#'   \item{geometry}{Polygon geometry}
#' }
#' @source City of Munster Open Data Portal
"noise_full_night"

#' Full parks dataset for Munster
#'
#' All park polygons for the city of Munster, Germany,
#' sourced from OpenStreetMap.
#'
#' @format An sf object with park polygons
#' @source OpenStreetMap contributors, ODbL 1.0
"parks_full"




#' Demographic data for Munster Stadtteile
#'
#' District-level boundaries
#' for the city of Munster, Germany.
#'
#' @format An sf object with polygon boundaries and columns including:
#' \describe{
#'   \item{district_name}{Name of the district}
#'   \item{borough_name}{Name of the borough}
#'   \item{geometry}{Polygon geometry}
#' }
#' @source City of Munster Open Data Portal
"stadtteile"
