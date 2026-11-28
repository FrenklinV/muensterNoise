# code to prepare the parks_sample dataset

library(sf)
library(osmdata)

sf::sf_use_s2(FALSE)

# try main server first, fall back to backup if it fails
parks_raw <- tryCatch({
  osmdata::opq(bbox = "Münster, Germany", timeout = 60) |>
    osmdata::add_osm_feature(key = "leisure", value = "park") |>
    osmdata::osmdata_sf()
}, error = function(e) {
  message("Main server failed, trying backup...")
  osmdata::set_overpass_url("https://overpass.kumi.systems/api/interpreter")
  osmdata::opq(bbox = "Münster, Germany", timeout = 60) |>
    osmdata::add_osm_feature(key = "leisure", value = "park") |>
    osmdata::osmdata_sf()
})

# extract polygon layer and take a small sample of 50 parks
parks_sample <- parks_raw$osm_polygons[1:50, ]

# save it inside the package
usethis::use_data(parks_sample, overwrite = TRUE)
