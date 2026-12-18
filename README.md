# Atmospheric Drought and Climatic Regimes in Southeastern Türkiye (1981–2025)

<p align="center">
  <img src="https://img.shields.io/badge/NASA_POWER-Climate_Data-orange?style=flat-square" />
  <img src="https://img.shields.io/badge/R-Statistical_Analysis-276DC3?style=flat-square" />
  <img src="https://img.shields.io/badge/Period-1981--2025-238636?style=flat-square" />
  <img src="https://img.shields.io/badge/Region-9_Provinces-6f42c1?style=flat-square" />
</p>

## Research Overview

Atmospheric drought is influenced by precipitation deficits, rising temperatures, and increasing atmospheric moisture demand.

This study investigates the evolution, persistence, and climatic regime characteristics of atmospheric drought across nine provinces in Southeastern Türkiye during **1981–2025**.

Using meteorological data exclusively from **NASA POWER**, the research combines drought indices, atmospheric dryness indicators, time-series analysis, wavelet methods, and Hidden Markov Models.

The main objective is to identify long-term changes in atmospheric drought and examine how dry climatic conditions develop, persist, and transition between different climatic regimes.

## Study Area

The research covers nine provinces:

**Adıyaman · Batman · Diyarbakır · Gaziantep · Kilis · Mardin · Siirt · Şırnak · Şanlıurfa**

## Data Source

All meteorological variables are obtained from the NASA POWER database.

| Variable | NASA POWER Parameter |
|---|---|
| Mean Temperature | `T2M` |
| Maximum Temperature | `T2M_MAX` |
| Minimum Temperature | `T2M_MIN` |
| Precipitation | `PRECTOTCORR` |
| Relative Humidity | `RH2M` |
| Wind Speed | `WS2M` |

**Study period:** 1981–2025  
**Temporal resolution:** Daily data, aggregated to monthly series for the main analyses.

Potential evapotranspiration will be estimated using the Hargreaves–Samani method.

## Research Methodology

The study is structured around six main analytical components.

### 1. Drought Assessment
- Standardized Precipitation Index (SPI)
- Standardized Precipitation Evapotranspiration Index (SPEI)
- 3-, 6-, and 12-month accumulation periods
- Drought frequency, duration, and severity

### 2. Atmospheric Dryness
- Vapor Pressure Deficit (VPD)
- Seasonal and long-term VPD variability
- High-VPD event frequency and duration
- Relationships between VPD and drought indices

### 3. Trend and Change-Point Analysis
- Mann–Kendall trend test
- Sen's slope estimator
- Pettitt change-point test
- Autocorrelation assessment

### 4. Wavelet Analysis
- Continuous Wavelet Transform (CWT)
- Wavelet Power Spectrum
- Dominant temporal variability scales
- Statistical significance and Cone of Influence

### 5. Hidden Markov Models
- Two-, three-, and four-state models
- AIC and BIC model comparison
- Climatic regime identification
- Transition probabilities
- Expected regime duration
- Persistence of dry climatic conditions

### 6. Provincial Comparison

The nine provinces will be compared in terms of drought severity, atmospheric dryness, temporal trends, and climatic regime characteristics.

## Analytical Framework

```text
NASA POWER Meteorological Data
              |
              v
       Data Processing
              |
              v
      SPI / SPEI / VPD
              |
              v
   Trend and Change-Point Analysis
              |
              v
        Wavelet Analysis
              |
              v
    Hidden Markov Models
              |
              v
      Climatic Regime Analysis
              |
              v
    Comparative Assessment
```

## Expected Research Outputs

- Long-term drought index time series for nine provinces.
- Atmospheric dryness and VPD assessments.
- Statistical trend and change-point results.
- Wavelet-based temporal variability analysis.
- Hidden Markov climatic regime classifications.
- Regime transition probabilities and persistence statistics.
- Reproducible R scripts and scientific visualizations.

## Project Structure

```text
Atmospheric-Drought-Regimes/
│
├── scripts/
├── data/
│   ├── raw/
│   └── processed/
│
├── results/
│   ├── figures/
│   ├── tables/
│   └── models/
│
└── README.md
```

## Reproducibility

All data processing, statistical analyses, and visualizations are developed using **R**.

The project is designed to provide a transparent and reproducible framework for regional atmospheric drought research.

NASA POWER gridded meteorological data are treated as model-based data products, not as direct conventional station observations.

## Research Keywords

Atmospheric Drought · Climate Variability · SPI · SPEI · Vapor Pressure Deficit · Wavelet Analysis · Hidden Markov Models · Climatic Regimes · Drought Persistence · Southeastern Türkiye

---

## Researcher

**Ahmet Solmaz**

Geography | Climatology | Environmental Research

Research interests: Climate variability and change, atmospheric drought, statistical climatology, extreme climate events, and environmental research.

**Data Source:** NASA POWER  
**Programming Environment:** R

---

*This is an ongoing research project. Results, figures, and statistical findings will be added after completion and validation of the analyses.*
