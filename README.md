# Changing Atmospheric Drought Persistence and Climatic Regimes in Southeastern Türkiye (1981–2025)

<p align="center">
  <strong>Atmospheric Drought Dynamics • Hydroclimatic Variability • Climatic Regime Shifts • Compound Climate Events</strong>
</p>

<p align="center">
  <strong>Researcher: Ahmet Solmaz</strong><br>
  Geography | Climatology | Environmental Research<br>
  Study Period: 1981–2025 | Study Region: Southeastern Türkiye
</p>

---

## 1. Research Background and Rationale

Drought is one of the most important hydroclimatic hazards affecting environmental systems, water resources, agricultural activities, and regional climate conditions. However, drought cannot be fully understood through precipitation deficits alone. Atmospheric evaporative demand, vapour pressure deficit, potential evapotranspiration, and changes in climatic water balance also play important roles in shaping drought development and persistence.

Southeastern Türkiye is a particularly important region for investigating these processes because of its semi-arid climatic characteristics, pronounced seasonal variability, and sensitivity to hydroclimatic fluctuations.

Many conventional drought assessments primarily focus on precipitation-based indices. Although these indicators provide valuable information, they may not adequately represent the combined influence of precipitation variability and atmospheric drying conditions.

This research was therefore designed to investigate whether atmospheric dryness, drought characteristics, and underlying climatic regimes have changed across Southeastern Türkiye over the 1981–2025 period.

The study adopts an integrated statistical framework combining conventional drought indices with advanced time-series analysis, change-point detection, regime modelling, nonlinear dependence analysis, and information-theoretic methods.

The central research question is:

**How have atmospheric drought dynamics, persistence characteristics, and climatic regimes evolved across Southeastern Türkiye between 1981 and 2025?**

---

## 2. Research Objectives

The study has six principal objectives:

1. Examine long-term variability and trends in precipitation, temperature, atmospheric dryness, and potential evapotranspiration.
2. Compare precipitation-based and climatic water-balance-based drought indicators.
3. Identify statistically significant trends and structural change points in hydroclimatic variables.
4. Investigate drought persistence and transitions between latent climatic regimes.
5. Evaluate nonlinear dependence and the probability of compound atmospheric conditions.
6. Explore directional information transfer between precipitation, atmospheric dryness, and drought indicators.

---

## 3. Study Area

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

The nine-province framework enables a comparative assessment of spatial differences in atmospheric drought dynamics and hydroclimatic variability.

---

## 4. Data Source and Meteorological Variables

The study uses meteorological data obtained from the **NASA Prediction of Worldwide Energy Resources (NASA POWER)** project.

The analysis covers the period 1981–2025.

| Variable | Description |
|---|---|
| T2M | Temperature at 2 metres |
| T2M_MAX | Maximum temperature |
| T2M_MIN | Minimum temperature |
| PRECTOTCORR | Corrected precipitation |
| RH2M | Relative humidity at 2 metres |
| WS2M | Wind speed at 2 metres |

Daily meteorological data are processed and aggregated into monthly analytical series.

Potential evapotranspiration (PET) is estimated using the Hargreaves–Samani method.

NASA POWER provides gridded meteorological estimates. These data are therefore interpreted as spatially representative estimates rather than direct observations from conventional meteorological stations.

---

## 5. Statistical and Analytical Methodology

The research combines conventional climatological techniques with advanced statistical approaches.

### 5.1. Drought Indices

- Standardized Precipitation Index (SPI-3, SPI-6, SPI-12)
- Standardized Precipitation Evapotranspiration Index (SPEI-3, SPEI-6, SPEI-12)
- SPI–SPEI comparative analysis
- Drought duration and severity assessment

### 5.2. Atmospheric Dryness and Climatic Water Balance

- Vapour Pressure Deficit (VPD)
- Potential Evapotranspiration (PET)
- Climatic Water Balance (CWB)
- VPD anomalies
- High-VPD event frequency and duration

### 5.3. Trend and Structural Change Analysis

- Mann–Kendall trend test
- Modified Mann–Kendall test
- Sen's slope estimator
- Pettitt change-point test
- Lag-1 autocorrelation analysis

### 5.4. Advanced Time-Series and Regime Analysis

- Continuous Wavelet Transform
- Global Wavelet Spectrum
- Hidden Markov Models (HMM)
- Two-, three-, and four-state model comparisons
- Akaike Information Criterion (AIC)
- Bayesian Information Criterion (BIC)
- Regime transition probabilities
- Expected regime duration

### 5.5. Nonlinear Dependence and Information Theory

- Copula-based dependence modelling
- Compound event probability estimation
- Tail dependence assessment
- Transfer Entropy
- Directional information-transfer analysis

Together, these methods provide a framework for examining temporal variability, persistence, structural changes, nonlinear dependence, and climatic regime dynamics.

---

## 6. Main Research Findings

The following findings summarize the preliminary statistical outputs obtained from the analysis.

### 6.1. Atmospheric Dryness: Increasing VPD

A statistically significant positive VPD trend was identified in **eight of the nine provinces**.

This finding indicates that atmospheric dryness has increased across most of the study region during the analysis period.

Potential evapotranspiration also exhibits statistically significant positive trends in all nine provinces.

These results highlight the importance of considering atmospheric evaporative demand when investigating regional drought dynamics.

### 6.2. SPI and SPEI: Different Perspectives on Drought

The SPI-12 analysis identifies statistically significant positive trends in:

- Şanlıurfa
- Siirt
- Şırnak

In contrast, no statistically significant SPEI-12 trends were identified in the preliminary analysis.

The correlation between SPI and SPEI increases with the accumulation period:

| Accumulation Period | Correlation Range |
|---|---:|
| 3 months | 0.790–0.873 |
| 6 months | 0.873–0.929 |
| 12 months | 0.915–0.950 |

These findings demonstrate that precipitation-based and climatic water-balance-based drought indicators provide related but not identical information.

A positive SPI trend should not automatically be interpreted as evidence of increasing drought severity. It indicates a shift towards relatively more positive standardized precipitation conditions.

### 6.3. Pettitt Change-Point Analysis

Significant change points were identified in several hydroclimatic variables.

| Variable | Provinces with Significant Change Points |
|---|---|
| VPD | Batman, Diyarbakır, Mardin, Siirt, Şırnak |
| PET | Diyarbakır, Gaziantep, Kilis, Mardin, Şırnak |
| SPI-12 | Batman, Siirt, Şırnak |
| SPEI-12 | Siirt |
| CWB | Siirt |
| Precipitation | No significant changes identified |

The results indicate that structural changes in atmospheric dryness and evaporative demand are not necessarily accompanied by statistically significant changes in precipitation.

### 6.4. Hidden Markov Models and Climatic Regimes

Hidden Markov Models were applied to investigate latent climatic states and transitions between different hydroclimatic conditions.

The preliminary model comparisons indicate that four-state candidates produce lower AIC and BIC values than the two- and three-state candidates across the nine provinces.

Expected regime durations range approximately from 1.15 to 3.71 months.

However, selecting the final model requires additional assessment of model stability, state separation, initialization sensitivity, and physical interpretability. Lower information criteria alone do not establish that the most complex model is necessarily the most appropriate.

### 6.5. Copula Analysis and Compound Atmospheric Conditions

Copula-based modelling was used to investigate dependence structures and compound atmospheric conditions.

The preliminary results indicate that Kilis has the highest estimated compound-event enhancement, approximately 5.49 at the examined 2% tail threshold.

This result suggests that the dependence structure of compound atmospheric conditions differs between provinces.

### 6.6. Transfer Entropy and Directional Information Transfer

Transfer Entropy was used to explore directional information transfer between precipitation, VPD, and drought indicators.

Significant precipitation-to-VPD information transfer was identified in:

- Gaziantep
- Kilis
- Şanlıurfa

Significant VPD-to-drought information transfer was identified in:

- Kilis

These findings provide an information-theoretic perspective on the relationships between atmospheric moisture conditions and drought dynamics.

Transfer Entropy indicates directional information transfer; it does not independently establish physical causation.

---

## 7. Complete Research Figure Gallery

The following figures provide the visual outputs of the research. All images are linked using relative repository paths.

### 7.1. Drought Indices and Regional Comparisons

**SPI-3: Spatially Comparative Temporal Behaviour**

![SPI-3](./01_SPI3_9provinces.png)

**SPI and SPEI Distribution Comparison**

![SPI-SPEI Boxplot](./01_SPI_SPEI_Box.png)

**SPI-6: Medium-Term Drought Variability**

![SPI-6](./02_SPI6_9provinces.png)

**SPI–SPEI Comparative Heatmap**

![SPI-SPEI Heatmap](./02_SPI_SPEI_Heat.png)

**SPI-12: Long-Term Drought Variability**

![SPI-12](./03_SPI12_9provinces.png)

**VPD Distribution Across the Study Region**

![VPD Boxplot](./03_VPD_Box.png)

**Comparative Drought Metrics**

![Drought Metrics](./04_Drought_Metrics_9provinces.png)

**VPD Trend Analysis**

![VPD Trend](./04_VPD_Trend.png)

**Drought Duration and Severity**

![Duration and Severity](./05_Duration_Severity.png)

**Long-Term SPI-12 Regional Comparison**

![SPI-12 Heatmap](./05_SPI12_Heatmap_9provinces.png)

### 7.2. Climatic Regimes and State Transitions

**Hidden Markov Model Regimes**

![HMM Regimes](./06_HMM_Regimes.png)

**Distribution of Identified Climatic Regimes**

![HMM Share](./07_HMM_Share.png)

### 7.3. Compound Events and Statistical Relationships

**Copula-Based Compound Event Analysis**

![Copula Compound Events](./08_Copula_Compound.png)

**Directional Information and Coupling Structure**

![Coupling Matrix](./09_Coupling_Matrix.png)

### 7.4. Integrated Research Synthesis

**Integrated Hydroclimatic Synthesis**

![Integrated Synthesis](./10_Synthesis_Z.png)

**Additional Research Output**

![Additional Figure](./12.png)

---

## 8. Additional Statistical Outputs

The repository also includes supplementary figures and numerical outputs associated with the following analytical stages:

- SPI and SPEI comparative analysis
- Atmospheric dryness and VPD dynamics
- Trend and change-point analysis
- Wavelet power spectra
- Hidden Markov Model comparisons
- Climatic regime durations and transitions
- Copula dependence structures
- Transfer Entropy analysis

These supplementary outputs should be interpreted together with the main figure gallery and the numerical result files.

---

## 9. Numerical Results and Reproducibility

The repository contains the following CSV outputs:

| File | Analytical Content |
|---|---|
| `S3_SPI_vs_SPEI_Summary.csv` | SPI–SPEI comparison |
| `S4_High_VPD_Spells.csv` | High-VPD event characteristics |
| `S4_VPD_Summary_9provinces.csv` | Regional VPD summaries |
| `S5_Trend_Analysis_Summary.csv` | Trend statistics |
| `S6_Pettitt_Regime_Shift_Summary.csv` | Change-point results |
| `S7_Global_Wavelet_Spectrum.csv` | Global wavelet results |
| `S8_AIC_BIC.csv` | Model comparison |
| `S8_Durations.csv` | Regime duration outputs |
| `S8_HMM_AIC_BIC.csv` | HMM model comparison |
| `S8_HMM_Expected_Durations.csv` | Expected regime durations |
| `S8_Transitions.csv` | Regime transition probabilities |
| `S9_Compound_Probabilities.csv` | Compound event probabilities |
| `S9_Copula_Families.csv` | Copula model results |
| `S10_Transfer_Entropy.csv` | Transfer Entropy outputs |
| `S11_Master_Comparison.csv` | Integrated comparative results |

The numerical files provide supporting evidence for the statistical findings and enable further examination of the regional differences.

---

## 10. Scientific Contribution and Research Significance

The main contribution of this research is the integration of multiple statistical perspectives into a regional assessment of atmospheric drought and climatic regime dynamics.

Rather than treating drought exclusively as a precipitation-deficit phenomenon, the research evaluates atmospheric dryness, evaporative demand, climatic water balance, and drought indicators within a common analytical framework.

The methodological contribution is based on combining:

1. Classical non-parametric trend analysis.
2. Structural change-point detection.
3. Wavelet-based time-frequency analysis.
4. Hidden Markov Models for latent climatic regimes.
5. Copula modelling for nonlinear dependence and compound events.
6. Transfer Entropy for directional information-transfer analysis.

This integrated framework provides a broader understanding of hydroclimatic variability and offers a methodological basis for future research on atmospheric drought, climate extremes, and regional climate-risk assessment.

The comparative nine-province design also makes it possible to identify differences that may remain hidden in analyses based on a single meteorological location.

---

## 11. Limitations and Interpretation

Several limitations should be considered when interpreting the results:

- NASA POWER data are gridded estimates and may differ from station-based observations.
- Independent station validation would strengthen the assessment of data reliability.
- PET estimates depend on the selected estimation method.
- HMM model complexity must be evaluated alongside stability and physical interpretability.
- Copula results depend on the selected dependence structure and parameter estimation.
- Transfer Entropy identifies directional information transfer but does not prove physical causation.
- Statistical significance does not necessarily imply practical or environmental significance.

These limitations are important for maintaining methodological transparency and ensuring that the findings are interpreted within the scope of the available data.

---

## 12. Conclusion

This research investigates atmospheric drought dynamics and climatic regime variability across nine provinces in Southeastern Türkiye during 1981–2025.

The preliminary results reveal widespread increases in atmospheric dryness and potential evapotranspiration, alongside regional differences in drought-index trends and structural change points.

The application of wavelet analysis, Hidden Markov Models, copula modelling, and Transfer Entropy extends the assessment beyond conventional drought trend analysis.

The findings emphasize that regional drought dynamics should be evaluated through the combined behaviour of precipitation, atmospheric evaporative demand, and climatic regime variability.

The research provides a comparative and statistically integrated perspective that may contribute to future studies in climatology, hydroclimatology, and environmental risk assessment.

---

## 13. Researcher

**Ahmet Solmaz**

Geography Graduate | Master's Degree in Geography

Dicle University — Geography Teaching (2018–2022)  
Harran University — Master's Degree in Geography (2023–2026)

**Research Interests:**

- Climatology and Climate Change
- Atmospheric Drought Dynamics
- Hydroclimatic Variability
- Climate Extremes
- Statistical Climatology
- Time-Series Analysis
- Climate Risk Assessment
- Advanced Statistical Modelling

**Research and Analysis Environment:** R  
**Primary Data Source:** NASA POWER

---

<p align="center">
  <strong>Research conducted by Ahmet Solmaz</strong><br>
  <em>Regional Climatology • Atmospheric Drought • Advanced Statistical Analysis</em>
</p>
