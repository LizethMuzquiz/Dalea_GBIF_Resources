![Interactive map preview](images/dalea_map_preview.png)
# Global occurrence records of *Dalea*

This repository contains the R script, interactive Leaflet map, and supplementary resources used to generate and share a reproducible visualization of global Dalea occurrence records based on data obtained from the Global Biodiversity Information Facility (GBIF). The map incorporates marker clustering, multiple basemaps (CartoDB, OpenStreetMap, and satellite imagery), and interactive popups displaying occurrence metadata, providing an efficient tool for exploring the geographic distribution of Dalea occurrence records.

This repository accompanies the review article:


> **Status:** This repository accompanies a review article currently under peer review. The complete citation will be added upon publication.
> **[Complete citation will be added after publication]**
---

## Repository structure

```
Dalea_GBIF_Resources/
│
├── scripts/
│   └── Dalea_GBIF_interactive_map.R
│
├── output/
│   └── Dalea_interactive_map.html
│
├── README.md
└── LICENSE
```

---

## Data source

Occurrence records were downloaded from the **Global Biodiversity Information Facility (GBIF)** on **June 3, 2025**.

The original GBIF dataset contained **104,234 occurrence records**.

Records were filtered to retain only species-level occurrences with geographic coordinates and cleaned using the **CoordinateCleaner** package.

Duplicate occurrences sharing identical coordinates and accepted species names were removed **only from the visualization dataset** to improve map performance.

---

## Software

The workflow was developed in:

- R 4.5.1

Required R packages:

- tidyverse
- leaflet
- CoordinateCleaner
- countrycode
- htmltools
- htmlwidgets

---

## Interactive map

The interactive map allows users to explore global occurrence records of *Dalea*.

### Instructions

- Zoom using the mouse wheel or the +/− buttons.
- Drag the map to navigate.
- Marker clusters represent multiple nearby occurrence records.
- As you zoom in, clusters automatically separate into individual records.
- Click on any marker to display detailed information, including:
  - Accepted species name
  - GBIF scientific name
  - Original scientific name
  - Collector
  - Country
  - State or province
  - Locality
  - Collection year

---

## Reproducibility

The repository contains all code required to reproduce the interactive map.

The workflow includes:

1. Data filtering
2. Geographic coordinate cleaning
3. Duplicate removal for visualization only
4. Interactive map generation with Leaflet

---

## Citation

If you use this material, please cite the associated review article.

Full citation will be added after publication.

---

## Contact

For questions regarding the interactive map or the associated workflow, please contact:

**[Lizeth Guadalupe Campos Múzquiz]**

Facultad de Ciencias Químicas  
Universidad Autónoma de Coahuila
