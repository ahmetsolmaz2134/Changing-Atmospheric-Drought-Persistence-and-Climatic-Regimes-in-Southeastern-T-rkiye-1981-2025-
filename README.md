
# Changing Atmospheric Drought Persistence and Climatic Regimes in Southeastern Türkiye (1981–2025)

<p align="center">
  <img src="https://img.shields.io/badge/Research-Regional_Climatology-blue?style=for-the-badge"/>
  <img src="https://img.shields.io/badge/Data-NASA_POWER-orange?style=for-the-badge"/>
  <img src="https://img.shields.io/badge/Analysis-R-276DC3?style=for-the-badge"/>
  <img src="https://img.shields.io/badge/Period-1981--2025-green?style=for-the-badge"/>
</p>

## 1. Research Overview

Atmospheric drought represents a complex hydroclimatic phenomenon involving precipitation deficits, increasing atmospheric evaporative demand, and changes in land–atmosphere moisture conditions.

This study investigates the temporal evolution, persistence, and structural characteristics of atmospheric drought across nine provinces in Southeastern Türkiye during 1981–2025.

Using exclusively NASA POWER meteorological data and statistical computing in R, the research integrates standardized drought indices, atmospheric dryness indicators, non-parametric trend analysis, change-point detection, wavelet analysis, Hidden Markov Models, copula-based dependence analysis, and information-theoretic methods.

The central objective is to investigate whether atmospheric drought conditions exhibit changing temporal structures, persistent climatic regimes, and increasingly complex interactions between precipitation, atmospheric moisture demand, and drought indicators.

## 2. Study Area

The research covers nine provinces in Southeastern Türkiye:

Adıyaman, Batman, Diyarbakır, Gaziantep, Kilis, Mardin, Siirt, Şırnak, and Şanlıurfa.

The regional comparison provides an opportunity to investigate spatial differences in atmospheric drought characteristics and climatic variability.

## 3. Data and Variables

All meteorological data were obtained from NASA POWER.

| Variable | NASA POWER Parameter |
|---|---|
| Mean temperature | T2M |
| Maximum temperature | T2M_MAX |
| Minimum temperature | T2M_MIN |
| Precipitation | PRECTOTCORR |
| Relative humidity | RH2M |
| Wind speed | WS2M |

- Study period: 1981–2025
- Spatial coverage: 9 provinces
- Temporal resolution: Daily input data and monthly analytical series
- Programming environment: R

Potential evapotranspiration was estimated using the Hargreaves–Samani approach.

NASA POWER data represent gridded meteorological estimates rather than direct conventional weather-station observations.

## 4. Methodological Framework

The analytical framework consists of the following components.

### 4.1. Meteorological Drought Assessment

- Standardized Precipitation Index (SPI-3, SPI-6, SPI-12)
- Standardized Precipitation Evapotranspiration Index (SPEI-3, SPEI-6, SPEI-12)
- Drought frequency, duration, and cumulative severity
- SPI–SPEI correlation and comparative assessment
- Climatic water balance

### 4.2. Atmospheric Dryness Assessment

- Vapor Pressure Deficit (VPD)
- Monthly and seasonal VPD variability
- Deseasonalized atmospheric dryness anomalies
- High-VPD event frequency and duration
- VPD climatology and extreme conditions

### 4.3. Trend and Change-Point Analysis

- Mann–Kendall trend test
- Modified Mann–Kendall assessment
- Sen's slope estimator
- Lag-1 autocorrelation
- Pettitt change-point detection
- Pre-change and post-change comparisons

### 4.4. Wavelet Analysis

- Continuous Wavelet Transform (CWT)
- Wavelet Power Spectrum (WPS)
- Global Wavelet Spectrum (GWS)
- Dominant temporal periodicities
- Multi-scale hydroclimatic variability

### 4.5. Hidden Markov Models

- Two-, three-, and four-state models
- AIC and BIC model comparison
- Climatic regime classification
- State transition probability matrices
- Expected regime duration
- Temporal persistence of climatic states

### 4.6. Copula-Based Compound Event Analysis

- Dependence between atmospheric dryness and drought indicators
- Tail dependence assessment
- Copula family comparison
- Joint extreme-event probabilities
- Compound hot-dry and atmospheric drought conditions

### 4.7. Information-Theoretic Analysis

- Transfer Entropy
- Directional information transfer
- Precipitation → VPD
- VPD → Drought
- Provincial comparison of information-transfer pathways

Transfer Entropy is interpreted as directional information transfer rather than definitive physical causation.

---

# 5. Research Findings and Visual Results

The following figures summarize the principal analytical outputs.

## 5.1. SPI and SPEI: Meteorological Drought Dynamics

The SPI and SPEI indicators provide complementary information on precipitation deficits and climatic water-balance variability.

The comparison allows the identification of differences between precipitation-driven drought and atmospheric water-demand-related drought.

![SPI 3](./01_SPI3_9provinces.png)

![SPI SPEI Boxplot](./01_SPI_SPEI_Box.png)

![SPI 6](./02_SPI6_9provinces.png)

![SPI SPEI Heatmap](./02_SPI_SPEI_Heat.png)

![SPI 12](./03_SPI12_9provinces.png)

![Drought Metrics](./04_Drought_Metrics_9provinces.png)

![Drought Duration and Severity](./05_Duration_Severity.png)

![SPI 12 Heatmap](./05_SPI12_Heatmap_9provinces.png)

### Additional SPEI and Water Balance Results

![PET and Precipitation](./S3_01_PET_vs_Precipitation.png)

![Climatic Water Balance](./S3_02_Climatic_Water_Balance.png)

![SPEI 3](./S3_03_SPEI3_9provinces.png)

![SPEI 6](./S3_04_SPEI6_9provinces.png)

![SPEI 12](./S3_05_SPEI12_9provinces.png)

![SPI 12 vs SPEI 12](./S3_06_SPI12_vs_SPEI12.png)

![SPI SPEI Correlation](./S3_07_SPI_SPEI_Correlation.png)

**Preliminary interpretation:**

The 12-month SPI and SPEI series demonstrate relatively strong correlations across the nine provinces, with correlation coefficients ranging approximately from 0.915 to 0.950.

However, the long-term trend results indicate that the two drought indicators do not necessarily exhibit identical temporal behavior.

## 5.2. Atmospheric Dryness and Vapor Pressure Deficit

VPD provides an important indicator of atmospheric evaporative demand and moisture-related stress.

![VPD Boxplot](./03_VPD_Box.png)

![VPD Trend](./04_VPD_Trend.png)

![Monthly VPD Trajectories](./S4_01_Monthly_VPD_Trajectories.png)

![VPD Anomalies](./S4_02_VPD_Anomalies_Deseasonalized.png)

![Annual VPD Heatmap](./S4_03_Annual_VPD_Anomaly_Heatmap.png)

![High VPD Events](./S4_04_High_VPD_Frequency_Duration.png)

![Seasonal VPD Distribution](./S4_05_Seasonal_VPD_Distribution.png)

![Monthly VPD Climatology](./S4_06_Monthly_VPD_Climatology_IQR.png)

**Preliminary findings:**

- Eight of the nine provinces exhibit statistically significant positive VPD trends.
- Şanlıurfa records the highest mean VPD, approximately 2.05 kPa.
- Diyarbakır and Batman also demonstrate significant increases in atmospheric dryness.
- The results indicate a widespread increase in atmospheric moisture demand across the study region.

These findings suggest that atmospheric dryness is an important dimension of regional hydroclimatic change.

## 5.3. Trend Analysis and Temporal Persistence

Non-parametric statistical methods were applied to identify long-term trends and evaluate temporal persistence.

![Lag 1 ACF](./S5_01_Lag1_ACF_Heatmap.png)

![Mann Kendall Tau](./S5_02_MannKendall_Tau_Heatmap.png)

![Sen Slope](./S5_03_Sen_Slope_DotPlot.png)

![MK vs MMKH](./S5_04_MK_vs_MMKH_Pvalues.png)

**Preliminary findings:**

The results reveal considerable differences between meteorological drought indicators and atmospheric dryness.

VPD demonstrates significant increasing trends in eight provinces, whereas SPI-12 exhibits statistically significant positive trends in only three provinces.

The results emphasize the importance of evaluating atmospheric dryness independently from precipitation-based drought indicators.

## 5.4. Climatic Regime Shifts: Pettitt Analysis

Pettitt's test was applied to identify potential structural changes in the hydroclimatic time series.

![Pettitt Change Points](./S6_01_Pettitt_ChangePoint_Heatmap.png)

![Pre Post Mean Shift](./S6_02_Pre_vs_Post_Mean_Shift.png)

![SPEI Regime Shifts](./S6_03_SPEI12_Regime_Shifts.png)

![VPD Regime Shifts](./S6_04_VPD_Regime_Shifts.png)

![CWB Regime Shifts](./S6_05_CWB_Regime_Shifts.png)

**Preliminary findings:**

Significant upward VPD regime shifts were identified in five provinces.

The detected change years vary across the region, indicating that atmospheric dryness did not undergo a uniform temporal transition.

The findings suggest spatially heterogeneous changes in regional atmospheric conditions.

## 5.5. Wavelet Analysis: Multi-Scale Hydroclimatic Variability

Wavelet methods were used to investigate temporal variability at different periodic scales.

The analysis provides a framework for examining the changing temporal structure of precipitation, drought indices, and atmospheric dryness.

### Global Wavelet Spectrum

![Global Wavelet Precipitation](./S7_GWS_pre_9provinces.png)

![Global Wavelet SPI](./S7_GWS_spi_12_9provinces.png)

![Global Wavelet SPEI](./S7_GWS_spei_12_9provinces.png)

![Global Wavelet VPD](./S7_GWS_vpd_kpa_9provinces.png)

### Wavelet Power Spectrum

![WPS Precipitation](./S7_WPS_pre_9provinces.png)

![WPS SPI](./S7_WPS_spi_12_9provinces.png)

![WPS SPEI](./S7_WPS_spei_12_9provinces.png)

![WPS VPD](./S7_WPS_vpd_kpa_9provinces.png)

The wavelet framework allows the investigation of dominant temporal scales and potential changes in the frequency structure of regional hydroclimatic variability.

## 5.6. Hidden Markov Models: Climatic Regime Identification

Hidden Markov Models were implemented to investigate latent climatic states and their temporal transitions.

Two-, three-, and four-state models were compared using information criteria.

![HMM AIC BIC](./S8_01_HMM_AIC_BIC.png)

![HMM Regimes](./S8_02_HMM_Regimes.png)

![HMM Durations](./S8_03_HMM_Durations.png)

### Additional Regime Visualizations

![HMM Climatic Regimes](./06_HMM_Regimes.png)

![HMM Regime Shares](./07_HMM_Share.png)

**Preliminary findings:**

The four-state specification produced lower AIC and BIC values than the two- and three-state alternatives in all nine provinces among the tested models.

Estimated state durations vary across provinces, approximately between 1.15 and 3.71 months.

These differences indicate that the persistence and transition characteristics of climatic regimes are spatially heterogeneous.

Further model validation is necessary before assigning definitive physical meanings to individual latent states.

## 5.7. Copula Analysis: Compound Atmospheric and Drought Extremes

Copula-based methods were used to examine dependence structures and joint extreme-event probabilities.

![Copula Dependence](./S9_01_Copula_Dependence.png)

![Compound Event Heatmap](./S9_02_Compound_Heatmap.png)

![Copula Scatter](./S9_03_Copula_Scatter.png)

### Additional Compound Event Results

![Copula Compound Conditions](./08_Copula_Compound.png)

![Coupling Matrix](./09_Coupling_Matrix.png)

**Preliminary findings:**

Kilis exhibits the strongest compound-event enhancement among the nine provinces.

At the 2% tail threshold, its estimated enhancement coefficient reaches approximately 5.49.

This finding indicates that the dependence structure of extreme atmospheric conditions may substantially influence joint-event probabilities.

## 5.8. Transfer Entropy: Directional Information Transfer

Transfer Entropy was employed to investigate directional information exchange between precipitation, atmospheric dryness, and drought conditions.

The analysis focuses on two pathways:

- Precipitation → VPD
- VPD → Drought

![Transfer Entropy Heatmap](./S10_01_TE_Heatmap.png)

![Transfer Entropy Pathways](./S10_02_TE_By_Pathway.png)

**Preliminary findings:**

Statistically significant precipitation-to-VPD information transfer was identified in Gaziantep, Kilis, and Şanlıurfa.

A significant VPD-to-drought information-transfer pathway was detected in Kilis.

These findings suggest that hydroclimatic interactions differ between provinces and that directional information-transfer structures are not spatially uniform.

## 5.9. Integrated Hydroclimatic Assessment

The individual analyses were integrated to provide a comparative assessment of atmospheric drought, climatic variability, and regional differences.

![Integrated Synthesis](./10_Synthesis_Z.png)

![Additional Synthesis](./12.png)

The integrated framework combines drought indicators, atmospheric dryness, statistical trends, climatic regime characteristics, and compound-event behavior.

---

# 6. Overall Scientific Interpretation

The preliminary results indicate that atmospheric dryness and conventional meteorological drought indicators exhibit different temporal characteristics across Southeastern Türkiye.

Three findings are particularly important.

First, increasing VPD trends across eight provinces suggest a widespread intensification of atmospheric moisture demand.

Second, the differences between SPI-12 and SPEI-12 trends indicate that precipitation deficits alone may not adequately characterize the full complexity of atmospheric drought dynamics.

Third, Hidden Markov Models, copula analysis, and Transfer Entropy reveal additional structural characteristics that cannot be fully represented by conventional trend analysis.

Taken together, the findings support a multi-dimensional interpretation of regional atmospheric drought involving temporal variability, persistence, climatic regime transitions, and compound hydroclimatic interactions.

These interpretations remain preliminary and should be evaluated alongside model diagnostics, uncertainty assessment, and sensitivity analyses.

# 7. Research Contributions

The study contributes to regional climatological research through:

1. A multi-indicator assessment of atmospheric drought across nine provinces.
2. A combined evaluation of SPI, SPEI, and VPD.
3. An investigation of long-term trends and climatic change points.
4. Multi-scale temporal variability analysis using wavelet methods.
5. Latent climatic regime identification through Hidden Markov Models.
6. Copula-based assessment of compound extreme conditions.
7. Information-theoretic analysis of directional hydroclimatic interactions.
8. A reproducible R-based regional climatological research framework.

# 8. Data Limitations and Reproducibility

NASA POWER provides gridded meteorological estimates. Consequently, the results should be interpreted with consideration of spatial resolution, data uncertainty, and the limitations of gridded meteorological products.

Additional validation against independent meteorological observations is recommended where available.

The statistical significance of individual analyses does not necessarily establish physical causation.

All analyses and visualizations are developed using R.

The repository includes analytical scripts, statistical summaries, graphical outputs, and supporting result files.

# 9. Researcher

**Ahmet Solmaz**

Geography | Climatology | Environmental Research

Academic interests:

- Climate Variability and Change
- Atmospheric Drought
- Statistical Climatology
- Extreme Climate Events
- Hydroclimatic Variability
- Climate Regime Analysis
- Environmental Geography

**Data Source:** NASA POWER  
**Programming Environment:** R  
**Study Period:** 1981–2025  
**Study Region:** Southeastern Türkiye

---

*Research project prepared by Ahmet Solmaz.*

*The reported numerical findings are preliminary analytical results and remain subject to methodological validation and further scientific interpretation.*
