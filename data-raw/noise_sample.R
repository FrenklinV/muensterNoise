# code to prepare the noise_sample dataset

library(sf)

#the real noise data from the portal
sf::sf_use_s2(FALSE)
noise_raw <- sf::read_sf("https://opendata.stadt-muenster.de/sites/default/files/laerm_stra%C3%9Fe_tag.json")

# small sample of 100 rows to keep the package lightweight
noise_sample <- noise_raw[1:100, ]

# save it inside the package
usethis::use_data(noise_sample, overwrite = TRUE)
