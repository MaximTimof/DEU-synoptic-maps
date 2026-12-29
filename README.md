# Unofficial European & North Atlantic Surface Weather Charts Archive (Personal Study Project)

A personal, non-commercial hobby project for automatically collecting and archiving publicly available manual surface synoptic analysis charts (*Bodenwetterkarte* — North Atlantic, Europe, Scandinavia, and Arctic) for meteorological study and historical reference.

> **Note:** This is an independent, unofficial student/enthusiast repository. It is **not** affiliated with, endorsed by, or connected to any government meteorological agency.

---

##  Archived Charts

Every scheduled daily run downloads the latest PNG manual surface analysis charts (`ana_bwkman`, ~2 MB per image) showing isobars, weather fronts, pressure centers, and station plots:

| Chart Code Prefix | Region & Coverage | Synoptic Times (UTC) | Update Frequency |
| :--- | :--- | :--- | :--- |
| `ana_bwkman_dwdna_*` | **North Atlantic & Europe** (`dwdna`) | `00`, `06`, `12`, `18 UTC` | 4 times daily |
| `ana_bwkman_dwdc_*` | **Central Europe** (`dwdc`) | `00`, `12 UTC` | 2 times daily |
| `ana_bwkman_dwdsk_*` | **Northern Europe, Scandinavia & Arctic** (`dwdsk`) | `00 UTC` | Once daily |

---

##  Repository Structure

```text
.
├── .github/
│   └── workflows/
│       └── download.yml        # GitHub Actions workflow configuration
├── germany_maps/
│   └── YYYY-MM-DD/             # Daily archive folders (UTC date)
│       ├── YYYYMMDD_ana_bwkman_dwdna_...png
│       ├── YYYYMMDD_ana_bwkman_dwdc_...png
│       ├── YYYYMMDD_ana_bwkman_dwdsk_...png
│       └── download_log.txt    # Execution and download status log
├── download_germany.R          # Main R download script
├── LICENSE                     # Code license (MIT)
└── README.md                   # Project documentation
```

---

##  Automation & Setup

### Schedule (GitHub Actions)
The workflow runs automatically once per day via `cron` at **21:30 UTC** (after all synoptic terms `00Z`, `06Z`, `12Z`, and `18Z` have been published on the server). Manual runs are also supported via `workflow_dispatch`.

### Local Execution
To run the script locally, ensure **R** (`>= 4.0`) and the `httr` package are installed:

```r
install.packages("httr")
source("download_germany.R")
```

---

##  Data Sources & Attribution

All meteorological charts are retrieved directly from the public **DWD OpenData** file server operated by **Deutscher Wetterdienst (DWD)**:

* **DWD OpenData Analysis Charts Directory:**  
  [https://dwd.de](https://dwd.de)
* **DWD OpenData Terms & Copyright Notice:**  
  [https://dwd.de](https://dwd.de)

---

##  Licenses, Copyright & Legal Disclaimer

### 1. Meteorological Data (DWD OpenData / GeoNutzV)
* **Open Data Terms:** Meteorological data and charts published via the **DWD OpenData** server are provided free of charge for commercial and non-commercial reuse under the German *Ordinance to Determine the Conditions for Use for the Provision of Spatial Data of the Federation* (**GeoNutzV**) and the [DWD OpenData Terms of Use](https://dwd.de), subject to mandatory source attribution.
* **Attribution:** *Source: Deutscher Wetterdienst (DWD) — OpenData.*
* **No Ownership Claimed:** The repository maintainer does not claim ownership, authorship, or copyright over any archived meteorological images or data. All rights and credits belong to **Deutscher Wetterdienst (DWD)**.
* **Takedown Policy:** This repository operates solely as a non-commercial, automated archival mirror of publicly accessible data. If any rights holder believes that any content infringes their rights or violates terms of service, please open an issue or contact the repository owner for immediate removal.

### 2. Operational & Safety Disclaimer (NO WARRANTY)
* **NOT FOR OPERATIONAL USE:** The archived charts are provided strictly for **educational, academic, research, and historical reference purposes only**.
* **DO NOT USE FOR NAVIGATION OR SAFETY:** Do **NOT** use the files in this repository for marine navigation, aviation, flight planning, emergency response, or any decisions involving the protection of life or property. Always obtain official, real-time meteorological products directly from [Deutscher Wetterdienst (DWD)](https://dwd.de).
* **Limitation of Liability:** All data and scripts are provided **"AS IS"**, without warranty of any kind, express or implied, including accuracy, completeness, or timeliness. In no event shall the repository author or contributors be liable for any direct, indirect, incidental, or consequential damages arising from the use or inability to use this repository.

### 3. Source Code License (MIT)
The automation scripts (`download_germany.R` and GitHub Actions workflows) are licensed under the **MIT License** — see the [LICENSE](LICENSE) file for full legal terms.
