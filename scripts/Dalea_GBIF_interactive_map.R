###############################################################
## Global occurrence records of Dalea spp.
## GBIF download: June 3, 2025
###############################################################

#=============================================================
# Load libraries
#=============================================================

library(tidyverse)
library(leaflet)
library(CoordinateCleaner)
library(countrycode)
library(htmltools)

#=============================================================
# Read GBIF dataset
#=============================================================

dalea_raw <- read_tsv(
  "datadalea.csv",
  show_col_types = FALSE
)

#=============================================================
# Keep only species-level records with coordinates
#=============================================================

dalea <- dalea_raw %>%
  filter(
    taxonRank == "SPECIES",
    !is.na(species),
    !is.na(decimalLatitude),
    !is.na(decimalLongitude)
  )

#=============================================================
# Clean geographic coordinates
#=============================================================

dalea_clean <- clean_coordinates(
  x = dalea,
  lon = "decimalLongitude",
  lat = "decimalLatitude",
  species = "species",
  tests = c(
    "capitals",
    "centroids",
    "equal",
    "gbif",
    "institutions",
    "seas",
    "zeros"
  )
)

#=============================================================
# Keep only valid coordinates
#=============================================================

dalea_clean <- dalea_clean %>%
  filter(.summary)

#=============================================================
# Remove exact duplicates (visualization only)
#=============================================================

dalea_map <- dalea_clean %>%
  distinct(
    species,
    decimalLatitude,
    decimalLongitude,
    .keep_all = TRUE
  )

#=============================================================
# Convert ISO country codes to country names
#=============================================================

dalea_map$country <- countrycode(
  dalea_map$countryCode,
  origin = "iso2c",
  destination = "country.name"
)

#=============================================================
# Summary statistics
#=============================================================

n_species <- n_distinct(dalea_clean$species)
n_records <- nrow(dalea_clean)
n_mapped <- nrow(dalea_map)

cat("\n--------------------------------------\n")
cat("Initial records:     ", nrow(dalea), "\n")
cat("After cleaning:      ", n_records, "\n")
cat("Mapped occurrences:  ", n_mapped, "\n")
cat("Duplicates removed:  ", n_records - n_mapped, "\n")
cat("--------------------------------------\n")

#=============================================================
# Blue cluster style
#=============================================================

cluster_css <- HTML("
<style>

.marker-cluster-small{
  background: rgba(33,102,172,0.35);
}
.marker-cluster-small div{
  background: rgba(33,102,172,0.80);
  color:white;
}

.marker-cluster-medium{
  background: rgba(33,102,172,0.35);
}
.marker-cluster-medium div{
  background: rgba(33,102,172,0.80);
  color:white;
}

.marker-cluster-large{
  background: rgba(33,102,172,0.35);
}
.marker-cluster-large div{
  background: rgba(33,102,172,0.80);
  color:white;
}

</style>
")

#=============================================================
# Interactive map
#=============================================================

mapa_dalea <-
  leaflet(data = dalea_map) %>%
  
  addControl(
    html = cluster_css,
    position = "topleft",
    className = "cluster-css"
  ) %>%
  
  addProviderTiles(
    providers$CartoDB.PositronNoLabels,
    group = "CartoDB"
  ) %>%
  
  addProviderTiles(
    providers$OpenStreetMap,
    group = "OpenStreetMap"
  ) %>%
  
  addProviderTiles(
    providers$Esri.WorldImagery,
    group = "Satellite"
  ) %>%
  
  addCircleMarkers(
    
    lng = ~decimalLongitude,
    lat = ~decimalLatitude,
    
    radius = 3.5,
    
    color = "#2166AC",
    fillColor = "#2166AC",
    
    stroke = TRUE,
    weight = 0.8,
    
    fillOpacity = 0.75,
    
    popup = ~paste0(
      
      "<div style='width:320px;font-family:Arial;'>",
      
      "<h3 style='margin-bottom:4px;color:#2166AC;'>",
      "<i>", species, "</i></h3>",
      
      "<hr style='margin-top:4px;'>",
      
      "<b>GBIF scientific name</b><br>",
      scientificName,
      
      "<br><br>",
      
      "<b>Original scientific name</b><br>",
      ifelse(
        is.na(verbatimScientificName),
        "Not available",
        verbatimScientificName
      ),
      
      "<br><br>",
      
      "<b>Collector</b><br>",
      ifelse(
        is.na(recordedBy),
        "Not available",
        recordedBy
      ),
      
      "<br><br>",
      
      "<b>Country</b><br>",
      ifelse(
        is.na(country),
        countryCode,
        country
      ),
      
      "<br><br>",
      
      "<b>State / Province</b><br>",
      ifelse(
        is.na(stateProvince),
        "Not available",
        stateProvince
      ),
      
      "<br><br>",
      
      "<b>Locality</b><br>",
      ifelse(
        is.na(locality),
        "Not available",
        locality
      ),
      
      "<br><br>",
      
      "<b>Collection year</b><br>",
      ifelse(
        is.na(year),
        "Not available",
        year
      ),
      
      "</div>"
      
    ),
    
    clusterOptions = markerClusterOptions(
      
      showCoverageOnHover = FALSE,
      
      zoomToBoundsOnClick = TRUE,
      
      spiderfyOnMaxZoom = TRUE,
      
      removeOutsideVisibleBounds = TRUE,
      
      maxClusterRadius = 40,
      
      spiderfyDistanceMultiplier = 1.4,
      
      iconCreateFunction = JS("
    function(cluster) {
      
      var count = cluster.getChildCount();
      var formatted = count.toLocaleString('en-US');
      
      var size = 'small';
      
      if (count >= 100) {
        size = 'medium';
      }
      
      if (count >= 1000) {
        size = 'large';
      }
      
      return new L.DivIcon({
        html: '<div><span>' + formatted + '</span></div>',
        className: 'marker-cluster marker-cluster-' + size,
        iconSize: new L.Point(40, 40)
      });
    }
  ")
    )
    
  ) %>%
  
  addScaleBar(
    position = "bottomleft"
  ) %>%
  
  addLayersControl(
    
    baseGroups = c(
      "CartoDB",
      "OpenStreetMap",
      "Satellite"
    ),
    
    options = layersControlOptions(
      collapsed = FALSE
    )
    
  ) %>%
  
  addControl(
    
    html = paste0(
      
      "<div style='background:white;
      padding:10px;
      border-radius:6px;
      box-shadow:0 0 6px rgba(0,0,0,0.30);
      font-size:13px;
      line-height:1.35;'>",
      
      "<strong><em>Global occurrence records of Dalea</em></strong>",
      
      "<hr style='margin:6px 0;'>",
      
      "<b>",
      format(n_records, big.mark = ","),
      "</b> occurrence records<br>",
      
      "<b>",
      n_species,
      "</b> accepted species<br><br>",
      
      "<b>Source:</b> GBIF occurrence records<br>",
      
      "<b>Taxonomy:</b> GBIF Backbone Taxonomy<br>",
      
      "<b>Downloaded:</b> June 2025",
      
      "</div>"
      
    ),
    
    position = "bottomright"
    
  )

#=============================================================
# Display map
#=============================================================

mapa_dalea

#=============================================================
# Save interactive map
#=============================================================

library(htmlwidgets)

if (!dir.exists("output")) {
  dir.create("output")
}

saveWidget(
  widget = mapa_dalea,
  file = "output/Dalea_interactive_map.html",
  selfcontained = TRUE
)