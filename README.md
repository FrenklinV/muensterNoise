# muensterNoise

**Traffic noise and green space in Münster, Germany**

An R package for exploring where traffic noise is loudest in Münster and how it relates to parks and green space. It uses open data only.

**Read the full analysis (interactive maps): https://github.com/FrenklinV/muensterNoise**

![Noise and parks in Münster](man/figures/noise-parks.png)

## Overview

`muensterNoise` puts a small, reproducible workflow in one package: cleaning the city's noise data, summarising it, comparing day and night, joining it with parks, and mapping it by neighbourhood (Stadtteil).

It is a descriptive analysis, not a statistical one. See the limitations in the write-up before using any of the numbers.

## Data

- **City of Münster Open Data Portal**: 2022 road traffic noise mapping (day and night) and Stadtteil boundaries
- **OpenStreetMap**: park polygons (via `osmdata`)

The cleaned-up data is included in the package as `.rda` files, so the main workflow runs offline without downloading anything. The functions that fetch live data fall back to a small built-in sample if the portal or OSM is unavailable.

| Dataset | Content |
|---|---|
| `noise_full_day`, `noise_full_night` | Full 2022 noise mapping (raw classes) |
| `parks_full` | Park polygons from OpenStreetMap |
| `stadtteile` | Stadtteil boundaries |
| `noise_sample`, `noise_night_sample`, `parks_sample` | Small samples used as fallback |

## Installation

```r
# install.packages("remotes")
remotes::install_github("FrenklinV/muensterNoise", build_vignettes = TRUE)
```

Installing with the vignette takes a few minutes and needs an internet connection, because the maps download their background tiles. If you don't need the vignette, leave out `build_vignettes = TRUE`. That install is fast and works offline. You can still read the write-up on the website above.

## Quick example

```r
library(muensterNoise)

# built-in data, no internet needed
noise_day   <- clean_noise_data(noise_full_day)
noise_night <- clean_noise_data(noise_full_night)

# area per noise class
noise_summary(noise_day)

# day vs night
day_night_comparison(noise_day, noise_night)

# areas above the WHO daytime guideline (53 dB(A))
hotspots <- noise_hotspots(noise_day, threshold_db = 53)

# noise level for each park
parks_noise <- join_noise_parks(noise_day, parks_full)
```

To use live data instead (needs internet):

```r
noise <- clean_noise_data(load_noise_data("day"))
parks <- load_parks_data()
```

## Functions

| Function | What it does |
|---|---|
| `load_noise_data()` | Downloads the noise data from the city portal (falls back to a sample) |
| `load_parks_data()` | Downloads parks from OpenStreetMap (falls back to a sample) |
| `clean_noise_data()` | Turns the noise classes (e.g. `Lden5559`) into numeric dB values |
| `noise_summary()` | Polygons and area per noise class |
| `noise_hotspots()` | Areas above a noise threshold |
| `join_noise_parks()` | Adds the noise level to each park |
| `day_night_comparison()` | Area per noise class, day vs night |
| `noise_map()` | Interactive noise map |
| `get_geom_type()` | Geometry type of an `sf` object |
| `new_noise_zone()` | Creates a `noise_zone` object (S3 class with `print`, `summary` and `plot` methods) |

## Vignette

The full walkthrough, from raw data to maps by neighbourhood, is on the website: https://frenklinv.github.io/muensterNoise/

If you installed with `build_vignettes = TRUE`, you can also open it in R:

```r
vignette("muensterNoise")
```

## Project structure

```
muensterNoise/
├── R/              # package functions
├── data/           # included datasets
├── man/            # function documentation
├── vignettes/      # package vignette
├── docs_src/       # source of the web page
├── docs/           # web page (GitHub Pages)
├── DESCRIPTION
├── NAMESPACE
└── LICENSE
```

## Credits

Data: City of Münster Open Data Portal, OpenStreetMap contributors. Basemaps: CARTO and Esri. I used AI tools for debugging and cleaning up some code.

## Author

Frenklin Vata

## License

See the `LICENSE` file.
