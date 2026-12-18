# Changing Atmospheric Drought, Persistence and Climatic Regimes in Southeastern Türkiye (1981–2025)

### A NASA POWER-Based Regional Climatological Analysis Using R

<p align="center">
  <img src="https://img.shields.io/badge/Study_Period-1981--2025-1f6feb?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Study_Area-9_Provinces-238636?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Data-NASA_POWER-orange?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Language-R-276DC3?style=for-the-badge" />
</p>

---

## 1. Research Overview

Atmospheric drought is a complex climatic phenomenon shaped not only by precipitation deficits but also by increasing temperatures and changes in atmospheric moisture demand.

This research investigates the long-term evolution, persistence, temporal variability, and climatic regime characteristics of atmospheric drought across Southeastern Türkiye during the 1981–2025 period.

Using meteorological data obtained exclusively from the **NASA Prediction of Worldwide Energy Resources (NASA POWER)** database, the study integrates drought indices, atmospheric moisture indicators, statistical trend analysis, wavelet methods, and Hidden Markov Models (HMM).

The central objective is to understand how atmospheric drought conditions have evolved, whether their persistence has changed, and how different climatic regimes are expressed across the nine provinces of Southeastern Türkiye.

## 2. Study Area

The research covers nine provinces in Southeastern Türkiye:

- Adıyaman
- Batman
- Diyarbakır
- Gaziantep
- Kilis
- Mardin
- Siirt
- Şırnak
- Şanlıurfa

The regional framework enables a comparative assessment of climatic variability and atmospheric drought characteristics across different parts of Southeastern Türkiye.

## 3. Data Source and Meteorological Variables

All meteorological inputs are obtained from NASA POWER.

**Study period:** 1981–2025

**Temporal resolution:** Daily observations, subsequently aggregated for monthly analyses where appropriate.

| Variable | NASA POWER Parameter | Research Application |
|---|---|---|
| Mean air temperature | T2M | Temperature variability |
| Maximum air temperature | T2M_MAX | Extreme thermal conditions |
| Minimum air temperature | T2M_MIN | Nocturnal temperature variability |
| Precipitation | PRECTOTCORR | Meteorological drought |
| Relative humidity | RH2M | Atmospheric moisture conditions |
| Wind speed | WS2M | Atmospheric environmental conditions |

Potential evapotranspiration will be estimated using the Hargreaves–Samani approach, based on available NASA POWER meteorological inputs.

## 4. Research Methodology

The analytical framework consists of six interconnected components.

### 4.1. Meteorological Drought Assessment: SPI and SPEI

Standardized Precipitation Index (SPI) and Standardized Precipitation Evapotranspiration Index (SPEI) will be calculated at multiple accumulation periods:

- SPI-3 and SPEI-3
- SPI-6 and SPEI-6
- SPI-12 and SPEI-12

The analysis will examine:

- Drought frequency
- Drought duration
- Drought severity
- Temporal evolution of drought conditions
- Differences between precipitation-based and climatic water-balance-based drought indicators

### 4.2. Atmospheric Dryness: Vapor Pressure Deficit (VPD)

Vapor Pressure Deficit will be calculated using air temperature and relative humidity.

The VPD analysis will investigate:

- Long-term atmospheric moisture demand
- Seasonal and monthly variability
- Changes in high-VPD conditions
- Frequency and duration of elevated atmospheric dryness
- Relationships between VPD and SPI/SPEI

This component provides an additional perspective beyond precipitation-based drought assessment.

### 4.3. Trend and Change-Point Analysis

The temporal evolution of drought and atmospheric dryness will be examined using:

- Mann–Kendall trend test
- Sen's slope estimator
- Pettitt change-point test
- Autocorrelation assessment and appropriate trend corrections
- Seasonal trend evaluation

These methods will identify long-term tendencies and potential structural changes in atmospheric drought characteristics.

### 4.4. Wavelet Analysis

Continuous Wavelet Transform (CWT) will be applied to investigate the temporal structure of drought variability.

The analysis will include:

- Wavelet power spectrum
- Dominant temporal variability scales
- Time-dependent changes in periodic behaviour
- Statistical significance assessment
- Cone of Influence (COI)

This framework will help identify whether drought variability exhibits changing temporal scales throughout the study period.

### 4.5. Hidden Markov Models and Climatic Regimes

Hidden Markov Models will be employed to identify statistically distinct climatic regimes.

The model framework will evaluate:

- Two-state models
- Three-state models
- Four-state models

Model selection will be supported by:

- Akaike Information Criterion (AIC)
- Bayesian Information Criterion (BIC)
- Model stability
- Physical interpretability of identified regimes

The analysis will investigate:

- Regime transition probabilities
- Expected regime duration
- Persistence of dry atmospheric conditions
- Frequency of transitions between climatic regimes
- Differences among the nine provinces

The climatic regimes will be interpreted using standardized precipitation, temperature, and VPD anomalies.

### 4.6. Comparative Provincial Assessment

A comparative framework will be developed to evaluate spatial differences in atmospheric drought characteristics.

The assessment will focus on:

- Provincial differences in drought severity
- Atmospheric dryness trends
- Drought persistence
- Change-point characteristics
- Climatic regime distributions and transitions

## 5. Integrated Analytical Framework

```text
NASA POWER Meteorological Data
             |
             v
Data Processing and Quality Control
             |
             v
   Standardized Climate Anomalies
             |
       +-----+------+
       |            |
       v            v
   SPI / SPEI      VPD
       |            |
       +------+-----+
              |
              v
     Trend and Change-Point
        Analysis
              |
              v
       Wavelet Analysis
              |
              v
    Hidden Markov Models
              |
              v
   Climatic Regime Identification
              |
              v
 Comparative Provincial Assessment
              |
              v
     Scientific Interpretation
```

## 6. Expected Scientific Contributions

The research is designed to contribute to regional climatology through:

1. A long-term assessment of atmospheric drought variability across nine provinces.
2. An integrated evaluation of precipitation deficits and atmospheric moisture demand.
3. Identification of potential changes in drought frequency, severity, and persistence.
4. Examination of temporal variability through wavelet analysis.
5. Identification and comparison of statistically distinct climatic regimes using Hidden Markov Models.
6. A reproducible R-based analytical framework for regional atmospheric drought research.

The study will distinguish statistical evidence from physical interpretation and explicitly discuss uncertainties associated with gridded meteorological data and derived climate indicators.

## 7. Computational Environment

The entire analytical workflow is implemented in R.

Main packages and tools:

| Package | Application |
|---|---|
| `nasapower` | NASA POWER data retrieval |
| `tidyverse` | Data processing |
| `lubridate` | Temporal operations |
| `SPEI` | SPI, SPEI and PET-related calculations |
| `trend` | Trend and change-point analysis |
| `Kendall` | Mann–Kendall testing |
| `biwavelet` | Wavelet analysis |
| `depmixS4` | Hidden Markov Models |
| `ggplot2` | Scientific visualizations |
| `openxlsx` | Statistical result exports |

## 8. Project Structure

```text
Atmospheric-Drought-Regimes/
│
├── data/
│   ├── raw/
│   └── processed/
│
├── scripts/
│   ├── 01_NASA_POWER_Download.R
│   ├── 02_Data_Preparation.R
│   ├── 03_SPI_SPEI_Analysis.R
│   ├── 04_VPD_Analysis.R
│   ├── 05_Trend_ChangePoint.R
│   ├── 06_Wavelet_Analysis.R
│   ├── 07_HMM_Regime_Analysis.R
│   └── 08_Final_Results.R
│
├── results/
│   ├── figures/
│   ├── tables/
│   └── models/
│
└── README.md
```

## 9. Scientific Visualization Gallery

*Figures will be added as the analytical workflow is completed.*

| Research Component | Planned Visualization |
|---|---|
| SPI and SPEI | Drought index time series |
| VPD | Atmospheric dryness temporal evolution |
| Trend analysis | Sen's slope and trend significance |
| Change-point analysis | Pettitt structural change results |
| Wavelet | Wavelet power spectrum |
| HMM | Climatic regime classification |
| Regime transitions | Transition probability matrices |
| Provincial comparison | Comparative statistical figures |

## 10. Reproducibility and Research Transparency

All analytical procedures are designed to be reproducible through R scripts.

The project aims to provide transparent documentation of:

- Data retrieval procedures
- Variable definitions and units
- Data quality-control decisions
- Statistical assumptions
- Model-selection criteria
- Analytical limitations
- Interpretation of results

NASA POWER data will be acknowledged as gridded meteorological products rather than direct observations from conventional meteorological stations.

## 11. Research Keywords

Atmospheric Drought · Climate Variability · Drought Persistence · Vapor Pressure Deficit · SPI · SPEI · Wavelet Analysis · Hidden Markov Models · Climatic Regimes · Change-Point Detection · Southeastern Türkiye · NASA POWER · Regional Climatology

---

## Researcher

**Prepared by: Ahmet Solmaz**

Geography | Climatology | Environmental Research

Research interests include climate variability and change, atmospheric drought, hydroclimatic processes, statistical climatology, and advanced time-series analysis.

**Research platform:** R Statistical Computing Environment

**Data provider:** NASA POWER

---

*This repository presents an ongoing research project. Scientific findings, statistical outputs, and visualizations will be incorporated following completion and validation of the corresponding analyses.*
