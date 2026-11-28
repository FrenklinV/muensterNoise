# code to prepare the noise_night_sample dataset

library(sf)

# the real nighttime noise data from the portal
sf::sf_use_s2(FALSE)
noise_night_raw <- sf::read_sf("https://opendata.stadt-muenster.de/sites/default/files/laerm_stra%C3%9Fe_nacht.json")

# a small sample of 100 rows
noise_night_sample <- noise_night_raw[1:100, ]

# save it inside the package
usethis::use_data(noise_night_sample, overwrite = TRUE)
