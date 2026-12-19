# Changing Atmospheric Drought Persistence and Climatic Regimes in Southeastern Türkiye (1981–2025)

\<p align="center">
&#x20; \<strong>ATMOSPHERIC DROUGHT • HYDROCLIMATIC VARIABILITY • CLIMATIC REGIME SHIFTS • COMPOUND EXTREMES\</strong>
\</p>

\<p align="center">
&#x20; \<strong>Researcher: Ahmet Solmaz\</strong>\<br>
&#x20; Geography | Climatology | Environmental Research\<br>
&#x20; Study Period: 1981–2025 | Study Region: Southeastern Türkiye\<br>
&#x20; Primary Data Source: NASA POWER | Statistical Environment: R
\</p>

---

## Abstract

Atmospheric drought is a multidimensional hydroclimatic phenomenon shaped by precipitation variability, atmospheric evaporative demand, temperature conditions, and changes in the climatic water balance. Assessing drought exclusively through precipitation-based indicators may therefore provide an incomplete representation of atmospheric drying processes.

This study investigates the temporal dynamics, persistence characteristics, and climatic regime variability of atmospheric drought across nine provinces in Southeastern Türkiye during 1981–2025. Daily meteorological data obtained from NASA POWER were processed into monthly analytical series. The research integrates precipitation-based and climatic water-balance-based drought indices with atmospheric dryness indicators, non-parametric trend tests, change-point detection, wavelet analysis, Hidden Markov Models, copula-based dependence modelling, and Transfer Entropy.

The preliminary statistical results reveal statistically significant positive VPD trends in eight of the nine provinces and positive PET trends in all nine provinces. Pettitt analysis identifies significant structural changes in VPD in five provinces and in PET in five provinces. SPI-12 and SPEI-12 exhibit different regional change characteristics. Advanced modelling further identifies province-specific climatic regime persistence, compound-event dependence, and directional information-transfer patterns.

The principal contribution is an integrated regional framework that evaluates atmospheric dryness and drought dynamics beyond conventional precipitation-only assessments.

---

## 1. Research Background and Scientific Rationale

Drought is among the most important environmental hazards affecting water availability, agricultural production, ecosystem functioning, and regional socio-economic systems. Its development is influenced by the interaction of precipitation deficits, temperature variability, atmospheric moisture conditions, and evaporative demand.

Conventional meteorological drought assessments frequently rely on precipitation-based indicators. The Standardized Precipitation Index (SPI), for example, provides a standardized representation of precipitation anomalies at different accumulation periods. However, precipitation alone does not fully describe the atmospheric conditions associated with drought intensification.

Increasing atmospheric evaporative demand can influence the severity of hydroclimatic stress even when precipitation trends are weak or statistically insignificant. Vapour Pressure Deficit (VPD), potential evapotranspiration (PET), and climatic water balance therefore provide complementary information for understanding atmospheric dryness.

Southeastern Türkiye represents an important geographical setting for investigating these interactions. The region experiences pronounced seasonal contrasts, semi-arid climatic characteristics in several areas, and considerable spatial variability in hydroclimatic conditions.

Despite the importance of these processes, an assessment based solely on conventional drought indices may overlook changes in atmospheric dryness, temporal persistence, nonlinear dependence, and transitions between underlying climatic states.

This research was developed to address this analytical gap.

### Central Research Question

**Have atmospheric drought characteristics, atmospheric evaporative demand, and underlying climatic regimes changed across Southeastern Türkiye between 1981 and 2025, and how do these changes differ between provinces?**

### Research Hypotheses

The research is structured around the following hypotheses:

- **H1:** Atmospheric dryness indicators exhibit statistically significant temporal trends across the study region.
- **H2:** Precipitation-based and climatic-water-balance-based drought indices provide related but non-identical information.
- **H3:** Hydroclimatic variables exhibit statistically identifiable structural changes during the study period.
- **H4:** Atmospheric drought conditions display temporal persistence and identifiable latent climatic regimes.
- **H5:** Compound atmospheric conditions exhibit province-specific dependence structures.
- **H6:** Directional information transfer between precipitation, atmospheric dryness, and drought indicators differs spatially.

These hypotheses are examined through a comparative nine-province statistical framework.

---

## 2. Research Objectives

The study has seven principal objectives:

1. Investigate long-term variability in precipitation, temperature, atmospheric dryness, and potential evapotranspiration.
2. Compare SPI and SPEI at short-, medium-, and long-term accumulation periods.
3. Identify statistically significant trends and estimate their magnitudes using non-parametric methods.
4. Detect possible structural change points and evaluate pre-change and post-change conditions.
5. Examine temporal persistence and latent climatic regimes through time-series and state-transition modelling.
6. Investigate nonlinear dependence and compound atmospheric event probabilities.
7. Explore directional information transfer between precipitation, VPD, and drought indicators.

---

## 3. Study Area

The research covers nine provinces in Southeastern Türkiye:

| Province   | Abbreviation used in outputs |
| ---------- | ---------------------------- |
| Adıyaman   | Adiyaman                     |
| Batman     | Batman                       |
| Diyarbakır | Diyarbakir                   |
| Gaziantep  | Gaziantep                    |
| Kilis      | Kilis                        |
| Mardin     | Mardin                       |
| Siirt      | Siirt                        |
| Şırnak     | Sirnak                       |
| Şanlıurfa  | Sanliurfa                    |

The comparative design enables the investigation of regional differences in atmospheric dryness, drought behaviour, and climatic regime characteristics.

The use of nine provinces also provides an opportunity to distinguish regional patterns from conditions observed at individual locations.

---

## 4. Data Source and Meteorological Variables

### 4.1. NASA POWER

The principal meteorological data source is the **NASA Prediction of Worldwide Energy Resources (NASA POWER)** project.

The analysis covers the 1981–2025 period.

The meteorological variables used in the research include:

| Variable    | Description                   | Analytical relevance                      |
| ----------- | ----------------------------- | ----------------------------------------- |
| T2M         | Temperature at 2 metres       | Thermal conditions                        |
| T2M_MAX     | Maximum temperature           | Maximum thermal conditions                |
| T2M_MIN     | Minimum temperature           | Minimum thermal conditions                |
| PRECTOTCORR | Corrected precipitation       | Precipitation variability                 |
| RH2M        | Relative humidity at 2 metres | Atmospheric moisture                      |
| WS2M        | Wind speed at 2 metres        | Atmospheric conditions and PET estimation |

Daily source data are processed and aggregated into monthly analytical series.

### 4.2. Potential Evapotranspiration

Potential evapotranspiration is estimated using the Hargreaves–Samani method.

PET is incorporated into the analysis to examine atmospheric evaporative demand and climatic water-balance conditions.

### 4.3. Vapour Pressure Deficit

VPD is used as an indicator of atmospheric dryness. It represents the difference between saturation vapour pressure and actual vapour pressure.

Higher VPD values indicate a greater atmospheric demand for moisture and can provide information that is not captured by precipitation anomalies alone.

### 4.4. Data Interpretation

NASA POWER provides gridded meteorological estimates rather than direct observations from conventional meteorological stations.

Consequently, the results are interpreted as analyses of NASA POWER-derived climatic estimates. Independent station-based validation would provide an additional assessment of data reliability.

---

## 5. Statistical and Analytical Framework

The research combines conventional climatological methods with advanced statistical approaches.

### 5.1. Standardized Drought Indices

The drought assessment includes:

- SPI-3: Short-term precipitation variability.
- SPI-6: Medium-term precipitation variability.
- SPI-12: Long-term precipitation variability.
- SPEI-3: Short-term climatic water-balance variability.
- SPEI-6: Medium-term climatic water-balance variability.
- SPEI-12: Long-term climatic water-balance variability.

The comparison of SPI and SPEI is designed to investigate the extent to which precipitation anomalies and climatic water-balance anomalies provide similar or different drought signals.

### 5.2. Atmospheric Dryness and Water Balance

The atmospheric and hydroclimatic assessment includes:

- Vapour Pressure Deficit (VPD).
- Potential Evapotranspiration (PET).
- Climatic Water Balance (CWB).
- VPD anomalies.
- Monthly and seasonal VPD variability.
- High-VPD event frequency and duration.
- Precipitation–PET relationships.

### 5.3. Non-parametric Trend Analysis

The trend assessment includes:

- Mann–Kendall trend test.
- Modified Mann–Kendall procedure.
- Kendall's tau.
- Sen's slope estimator.
- Lag-1 autocorrelation.
- Autocorrelation-adjusted significance assessment.

The Mann–Kendall test evaluates the direction and statistical significance of monotonic trends. Sen's slope estimates the magnitude of the trend without requiring a normally distributed series.

The Modified Mann–Kendall procedure is included to account for serial dependence where applicable.

### 5.4. Structural Change-Point Analysis

The Pettitt test is applied to identify potential change points in hydroclimatic time series.

The analysis also compares:

- Pre-change means.
- Post-change means.
- Pre-change and post-change medians.
- Absolute differences.
- Percentage differences.
- Statistical significance of detected shifts.

The estimated change year is not automatically interpreted as the exact beginning of a physical climate transition. It represents a statistically identified candidate change point within the analysed series.

### 5.5. Wavelet Analysis

The wavelet component includes:

- Continuous Wavelet Transform.
- Wavelet Power Spectrum (WPS).
- Global Wavelet Spectrum (GWS).
- Time-frequency variability assessment.
- Comparison of dominant periodic components.

Wavelet analysis is used to investigate how variability is distributed across different temporal scales and whether periodic behaviour changes through time.

### 5.6. Hidden Markov Models

Hidden Markov Models are used to investigate latent climatic regimes.

The model comparison includes:

- Two-state models.
- Three-state models.
- Four-state models.
- Akaike Information Criterion (AIC).
- Bayesian Information Criterion (BIC).
- Regime transition probabilities.
- Expected regime durations.
- Regime frequency distributions.

HMM states are statistical latent states. Their physical interpretation requires examination of the meteorological characteristics associated with each state.

### 5.7. Copula-Based Dependence Analysis

Copula modelling is applied to investigate nonlinear dependence structures and compound atmospheric conditions.

The analysis includes:

- Copula family comparison.
- Kendall's tau.
- Spearman's rank correlation.
- Joint probability estimation.
- Tail-threshold analysis.
- Compound-event enhancement estimates.

### 5.8. Transfer Entropy

Transfer Entropy is used to investigate directional information transfer between:

- Precipitation and VPD.
- VPD and drought indicators.

The analysis evaluates whether the information contained in one variable improves the description of another variable's temporal behaviour.

Transfer Entropy is interpreted as directional statistical information transfer, not as definitive evidence of physical causation.

---

## 6. Main Quantitative Results

This section reports numerical findings extracted from the repository's CSV outputs. Statistical significance is evaluated at the 0.05 level unless otherwise stated.

### 6.1. VPD Trend Analysis

The Mann–Kendall and Sen's slope results identify statistically significant positive VPD trends in eight of the nine provinces.

| Province   | Kendall's tau | Sen's slope (kPa/year) |  p-value | Result               |
| ---------- | ------------: | ---------------------: | -------: | -------------------- |
| Adıyaman   |        0.2242 |               0.002702 |  0.03063 | Significant increase |
| Batman     |        0.3636 |               0.004983 | 0.000445 | Significant increase |
| Diyarbakır |        0.3293 |               0.004857 | 0.001477 | Significant increase |
| Gaziantep  |        0.2687 |               0.003868 | 0.009533 | Significant increase |
| Kilis      |        0.1737 |               0.002882 |  0.09437 | Not significant      |
| Mardin     |        0.3535 |               0.004748 | 0.000640 | Significant increase |
| Şanlıurfa  |        0.2242 |               0.003484 |  0.03063 | Significant increase |
| Siirt      |        0.3636 |               0.004226 | 0.000445 | Significant increase |
| Şırnak     |        0.3960 |               0.004799 | 0.000131 | Significant increase |

**Principal finding:** Eight provinces exhibit statistically significant positive VPD trends. Kilis is the only province where the estimated positive trend does not reach the 0.05 significance threshold.

The estimated Sen's slopes range from approximately 0.00270 to 0.00498 kPa/year.

The strongest estimated VPD trend occurs in Batman, while Şırnak exhibits the highest Kendall's tau and the smallest p-value among the nine provinces.

These findings indicate a widespread increase in atmospheric dryness in the NASA POWER-derived series.

### 6.2. Potential Evapotranspiration Trends

PET exhibits statistically significant positive trends in all nine provinces.

| Province   | Sen's slope (annual PET units/year) |  p-value |
| ---------- | ----------------------------------: | -------: |
| Adıyaman   |                              1.5813 |  0.01194 |
| Batman     |                              1.8041 |  0.00323 |
| Diyarbakır |                              1.9130 |  0.00267 |
| Gaziantep  |                              2.3034 | 0.000356 |
| Kilis      |                              2.0467 |  0.00169 |
| Mardin     |                              2.0171 | 0.000356 |
| Şanlıurfa  |                              1.5390 |  0.01840 |
| Siirt      |                              1.4827 |  0.00499 |
| Şırnak     |                              2.0321 | 0.000194 |

**Principal finding:** All nine provinces show statistically significant positive PET trends.

The estimated Sen's slopes range from approximately 1.48 to 2.30 annual PET units per year. The largest estimated slope is observed in Gaziantep.

The PET results provide an important complementary perspective to precipitation-based drought assessment. They indicate increasing potential atmospheric water demand in the analysed series.

### 6.3. SPI-12 Trend Results

The SPI-12 trend analysis identifies statistically significant positive trends in three provinces.

| Province  | Kendall's tau | Sen's slope/year | p-value |
| --------- | ------------: | ---------------: | ------: |
| Şanlıurfa |        0.2040 |          0.02046 | 0.04927 |
| Siirt     |        0.2525 |          0.02954 | 0.01486 |
| Şırnak    |        0.2727 |          0.02756 | 0.00850 |

No statistically significant SPI-12 trends are identified in the other six provinces.

A positive SPI-12 trend indicates a shift towards relatively more positive standardized precipitation conditions. It should not be interpreted as evidence of increasing drought severity.

### 6.4. Climatic Water Balance Trends

The trend analysis does not identify statistically significant CWB trends in the nine provinces at the 0.05 level.

This result is important because the positive PET trends do not automatically translate into statistically significant monotonic trends in the calculated climatic water-balance series.

The different behaviour of PET, precipitation, and CWB demonstrates the importance of evaluating individual hydroclimatic components rather than assuming that one variable determines the behaviour of the entire system.

---

## 7. Pettitt Change-Point Results

### 7.1. VPD Structural Changes

The Pettitt test identifies statistically significant VPD change points in five provinces.

| Province   | Estimated change year | Pettitt p-value | Pre-change mean (kPa) | Post-change mean (kPa) | Mean shift |
| ---------- | --------------------: | --------------: | --------------------: | ---------------------: | ---------: |
| Batman     |                  2004 |         0.01588 |                1.8198 |                 1.9495 |     +7.13% |
| Diyarbakır |                  2004 |         0.02748 |                1.8019 |                 1.9306 |     +7.14% |
| Mardin     |                  1997 |         0.00888 |                1.7973 |                 1.9324 |     +7.52% |
| Siirt      |                  1997 |         0.01958 |                1.6436 |                 1.7585 |     +6.99% |
| Şırnak     |                  1997 |         0.00444 |                1.6908 |                 1.8236 |     +7.85% |

The remaining four provinces do not exhibit statistically significant Pettitt change points for VPD at the 0.05 level.

**Principal finding:** The detected VPD change points are concentrated in the late 1990s and early 2000s. All five significant shifts are upward.

Şırnak exhibits the largest relative mean increase among these five provinces, approximately 7.85%.

### 7.2. PET Structural Changes

Significant PET change points are identified in five provinces.

| Province   | Estimated change year | Pettitt p-value | Mean shift |
| ---------- | --------------------: | --------------: | ---------: |
| Diyarbakır |                  2004 |         0.03570 |     +2.92% |
| Gaziantep  |                  2005 |         0.01479 |     +3.18% |
| Kilis      |                  2005 |         0.02246 |     +2.92% |
| Mardin     |                  1998 |         0.01282 |     +2.95% |
| Şırnak     |                  1997 |         0.01588 |     +2.88% |

The remaining four provinces do not exhibit statistically significant PET change points at the 0.05 level.

All five statistically significant PET shifts are upward.

### 7.3. Precipitation Structural Changes

The Pettitt test does not identify statistically significant precipitation change points in any of the nine provinces at the 0.05 level.

This does not mean precipitation remained constant. It means that the applied test did not identify a statistically significant single change point in the annual precipitation series.

### 7.4. SPI-12 Structural Changes

Significant SPI-12 change points are identified in:

| Province | Change year | Pettitt p-value |
| -------- | ----------: | --------------: |
| Batman   |        2000 |         0.04600 |
| Siirt    |        2000 |         0.00297 |
| Şırnak   |        2000 |         0.00151 |

The estimated shifts are upward in all three provinces.

### 7.5. SPEI-12 Structural Changes

The Pettitt analysis identifies one statistically significant SPEI-12 change point:

| Province | Change year | Pettitt p-value |
| -------- | ----------: | --------------: |
| Siirt    |        2000 |         0.04895 |

The remaining provinces do not exhibit statistically significant SPEI-12 change points at the 0.05 level.

### 7.6. Climatic Water Balance Structural Changes

A statistically significant CWB change point is identified in Siirt:

| Province | Change year | Pettitt p-value |
| -------- | ----------: | --------------: |
| Siirt    |        2000 |         0.04600 |

This result indicates that Siirt exhibits a statistically identifiable structural change in the analysed CWB series.

---

## 8. SPI–SPEI Comparative Results

The relationship between SPI and SPEI was examined at three accumulation periods.

### 8.1. Correlation Results

| Accumulation period | Minimum correlation | Maximum correlation |
| ------------------- | ------------------: | ------------------: |
| 3 months            |              0.7899 |              0.8734 |
| 6 months            |              0.8728 |              0.9288 |
| 12 months           |              0.9153 |              0.9501 |

The strongest 3-month correlation is observed in Siirt (r = 0.8734).

The strongest 6-month correlation is observed in Diyarbakır (r = 0.9288).

The strongest 12-month correlation is also observed in Diyarbakır (r = 0.9501).

The lowest correlation at all three accumulation periods is observed in Şanlıurfa.

### 8.2. Interpretation

The correlation between SPI and SPEI generally increases as the accumulation period becomes longer.

This suggests that precipitation-based and climatic-water-balance-based drought indicators share a stronger long-term signal than short-term variability.

However, high correlation does not mean that SPI and SPEI are interchangeable. Their underlying formulations represent different aspects of hydroclimatic variability.

The comparison therefore supports the use of both indicators in regional drought assessment.

---

## 9. VPD Distribution and High-VPD Events

The VPD summary outputs provide information on mean atmospheric dryness and high-VPD event characteristics.

### 9.1. Mean VPD by Province

| Province   | Mean VPD (kPa) |
| ---------- | -------------: |
| Adıyaman   |         1.2255 |
| Gaziantep  |         1.6833 |
| Siirt      |         1.7151 |
| Kilis      |         1.7242 |
| Şırnak     |         1.7734 |
| Diyarbakır |         1.8620 |
| Batman     |         1.8803 |
| Mardin     |         1.8813 |
| Şanlıurfa  |         2.0514 |

Şanlıurfa exhibits the highest mean VPD (2.0514 kPa), while Adıyaman exhibits the lowest mean VPD (1.2255 kPa).

This difference demonstrates substantial regional variability in atmospheric dryness.

### 9.2. High-VPD Event Characteristics

The VPD summary identifies 60 high-VPD months for each province, corresponding to 11.11% of the 540-month analysis period.

| Province   | Number of events | Mean duration (months) | Maximum duration (months) |
| ---------- | ---------------: | ---------------------: | ------------------------: |
| Adıyaman   |               45 |                   1.33 |                         4 |
| Batman     |               47 |                   1.28 |                         3 |
| Diyarbakır |               45 |                   1.33 |                         4 |
| Gaziantep  |               48 |                   1.25 |                         4 |
| Kilis      |               47 |                   1.28 |                         6 |
| Mardin     |               46 |                   1.30 |                         4 |
| Şanlıurfa  |               47 |                   1.28 |                         3 |
| Siirt      |               46 |                   1.30 |                         4 |
| Şırnak     |               42 |                   1.43 |                         5 |

Kilis exhibits the longest maximum high-VPD event duration, reaching six months.

Şırnak has the longest mean event duration, approximately 1.43 months.

These results describe the temporal characteristics of high-VPD events under the threshold definition used in the analysis. They should not be interpreted as equivalent to drought-event durations derived from SPI or SPEI.

---

## 10. Hidden Markov Models and Climatic Regimes

### 10.1. Model Comparison

Two-, three-, and four-state Hidden Markov Models were compared using AIC and BIC.

The four-state candidate produced lower AIC and BIC values than the two- and three-state candidates in all nine provinces.

| Province   | AIC: 2 states | AIC: 3 states | AIC: 4 states | Lowest AIC |
| ---------- | ------------: | ------------: | ------------: | ---------- |
| Adıyaman   |       -189.37 |       -281.30 |       -352.03 | 4 states   |
| Batman     |       -175.94 |       -272.23 |       -350.56 | 4 states   |
| Diyarbakır |       -194.35 |       -285.72 |       -357.65 | 4 states   |
| Gaziantep  |       -182.72 |       -289.51 |       -356.78 | 4 states   |
| Kilis      |       -185.19 |       -276.37 |       -350.77 | 4 states   |
| Mardin     |       -185.13 |       -283.04 |       -354.58 | 4 states   |
| Şanlıurfa  |       -167.83 |       -271.21 |       -337.37 | 4 states   |
| Siirt      |       -171.75 |       -271.99 |       -369.47 | 4 states   |
| Şırnak     |       -169.38 |       -273.55 |       -357.82 | 4 states   |

The same ordering is observed in the BIC comparisons.

These results indicate that the four-state candidate provides the lowest information criteria among the tested models.

Nevertheless, model complexity must be considered carefully. A lower AIC or BIC does not independently prove that a more complex model is physically superior. State separation, convergence, initialization sensitivity, and interpretability should also be assessed before selecting a final model.

### 10.2. Expected Regime Durations

The four-state HMM outputs provide province-specific expected regime durations.

The shortest expected duration is approximately 1.16 months for Mardin's first regime.

The longest expected duration is approximately 3.71 months for Siirt's fourth regime.

Selected results include:

| Province   | Regime | Expected duration (months) |
| ---------- | -----: | -------------------------: |
| Adıyaman   |      2 |                       3.25 |
| Batman     |      2 |                       2.64 |
| Diyarbakır |      3 |                       2.84 |
| Gaziantep  |      2 |                       2.69 |
| Kilis      |      4 |                       3.39 |
| Mardin     |      2 |                       2.76 |
| Şanlıurfa  |      1 |                       2.62 |
| Siirt      |      4 |                       3.71 |
| Şırnak     |      1 |                       2.76 |

The expected durations indicate that the persistence of latent statistical states varies considerably between provinces and regimes.

These state labels are statistical identifiers. Their interpretation as wet, dry, or transitional regimes requires examination of the meteorological distributions associated with each state.

### 10.3. Regime Transition Probabilities

The transition matrices provide information on the probability of remaining in or moving between latent states.

For example:

- Kilis exhibits a State 4 self-transition probability of approximately 0.705.
- Siirt exhibits a State 4 self-transition probability of approximately 0.730.
- Mardin exhibits a State 2 self-transition probability of approximately 0.638.
- Diyarbakır exhibits a State 3 self-transition probability of approximately 0.648.
- Şanlıurfa exhibits a State 1 self-transition probability of approximately 0.619.

These values indicate differences in the persistence of individual latent states.

They should be interpreted as transition probabilities within the fitted HMM rather than direct probabilities of a physically defined drought event.

---

## 11. Copula Analysis and Compound Atmospheric Conditions

### 11.1. Compound Event Probability

Copula-based modelling was used to estimate the dependence structure and joint probability of compound atmospheric conditions.

The analysis evaluates three tail thresholds: 10%, 5%, and 2%.

At the 2% threshold, the estimated results are:

| Province   | Joint probability | Enhancement estimate |
| ---------- | ----------------: | -------------------: |
| Adıyaman   |          0.000549 |                1.372 |
| Batman     |          0.000449 |                1.123 |
| Diyarbakır |          0.000455 |                1.138 |
| Gaziantep  |          0.000768 |                1.921 |
| Kilis      |          0.002194 |                5.486 |
| Mardin     |          0.000459 |                1.147 |
| Şanlıurfa  |          0.000576 |                1.441 |
| Siirt      |          0.000448 |                1.120 |
| Şırnak     |          0.000454 |                1.134 |

Kilis exhibits the largest estimated compound-event enhancement at the 2% threshold, approximately 5.486.

Gaziantep exhibits the second-largest estimate, approximately 1.921.

These estimates suggest that compound-event dependence differs substantially between provinces.

The enhancement values are model-based estimates and should not be interpreted as direct observed increases in event frequency. Their interpretation depends on the marginal distributions, copula specification, and reference probability used in the calculation.

### 11.2. Copula Family Selection

The selected copula families differ across the study region.

| Province   | Selected family     |
| ---------- | ------------------- |
| Adıyaman   | Rotated Gumbel 270° |
| Batman     | Rotated Clayton 90° |
| Diyarbakır | Rotated Clayton 90° |
| Gaziantep  | Gaussian            |
| Kilis      | Rotated Gumbel 90°  |
| Mardin     | Rotated Clayton 90° |
| Şanlıurfa  | Rotated Gumbel 270° |
| Siirt      | Rotated Clayton 90° |
| Şırnak     | Rotated Clayton 90° |

The variation in selected copula families indicates that a single dependence structure may not adequately represent all provinces.

---

## 12. Transfer Entropy and Directional Information Transfer

Transfer Entropy was applied to investigate two pathways:

1. Precipitation → VPD
2. VPD → Drought

### 12.1. Statistically Significant Results

| Province  | Information pathway | TE (bits) | p-value | Significance |
| --------- | ------------------- | --------: | ------: | ------------ |
| Gaziantep | Precipitation → VPD |   0.05367 |    0.04 | Significant  |
| Kilis     | Precipitation → VPD |   0.06015 |    0.02 | Significant  |
| Şanlıurfa | Precipitation → VPD |   0.07843 |    0.04 | Significant  |
| Kilis     | VPD → Drought       |   0.03049 |    0.02 | Significant  |

The remaining tested pathways do not reach the 0.05 significance threshold.

### 12.2. Interpretation

The strongest estimated precipitation-to-VPD information transfer occurs in Şanlıurfa (0.07843 bits).

Kilis is the only province in which both examined pathways are statistically significant:

- Precipitation → VPD: 0.06015 bits, p = 0.02.
- VPD → Drought: 0.03049 bits, p = 0.02.

This result identifies Kilis as a particularly interesting location for further investigation of the statistical relationships between precipitation variability, atmospheric dryness, and drought indicators.

Transfer Entropy is an information-theoretic measure. It does not independently establish physical causation or rule out the influence of unobserved variables.

---

## 13. Integrated Regional Comparison

The master comparison file provides a consolidated overview of drought and atmospheric dryness characteristics.

Selected values from the integrated comparison are shown below.

| Province   | Mean VPD (kPa) | Maximum drought spell (months) | Cumulative severity |
| ---------- | -------------: | -----------------------------: | ------------------: |
| Adıyaman   |         1.2255 |                             14 |               40.58 |
| Batman     |         1.8803 |                             15 |               41.88 |
| Diyarbakır |         1.8620 |                             14 |               41.80 |
| Gaziantep  |         1.6833 |                             14 |               41.32 |
| Kilis      |         1.7242 |                             25 |               41.43 |
| Mardin     |         1.8813 |                             19 |               42.56 |
| Şanlıurfa  |         2.0514 |                             18 |               44.83 |
| Siirt      |         1.7151 |                             19 |               40.27 |
| Şırnak     |         1.7734 |                             19 |               40.97 |

Within this integrated output:

- Şanlıurfa has the highest mean VPD.
- Kilis has the longest maximum drought spell, at 25 months.
- Şanlıurfa has the highest cumulative severity value in the master comparison.
- Siirt has the lowest cumulative severity value in the same output.

The drought spell and cumulative severity metrics are interpreted according to the definitions used in the master comparison file. They should not be treated as interchangeable with high-VPD event duration or HMM expected regime duration.

---

## 14. Complete Research Figure Gallery

The figures below are embedded directly from files in the repository root. Each image uses its exact, case-sensitive filename; no external image hosting or HTML is required.

### Main Figures

**01_SPI_SPEI_Box.png**

![01_SPI_SPEI_Box.png](./01_SPI_SPEI_Box.png)

**01_SPI3_9provinces.png**

![01_SPI3_9provinces.png](./01_SPI3_9provinces.png)

**02_SPI_SPEI_Heat.png**

![02_SPI_SPEI_Heat.png](./02_SPI_SPEI_Heat.png)

**02_SPI6_9provinces.png**

![02_SPI6_9provinces.png](./02_SPI6_9provinces.png)

**03_SPI12_9provinces.png**

![03_SPI12_9provinces.png](./03_SPI12_9provinces.png)

**03_VPD_Box.png**

![03_VPD_Box.png](./03_VPD_Box.png)

**04_Drought_Metrics_9provinces.png**

![04_Drought_Metrics_9provinces.png](./04_Drought_Metrics_9provinces.png)

**04_VPD_Trend.png**

![04_VPD_Trend.png](./04_VPD_Trend.png)

**05_Duration_Severity.png**

![05_Duration_Severity.png](./05_Duration_Severity.png)

**05_SPI12_Heatmap_9provinces.png**

![05_SPI12_Heatmap_9provinces.png](./05_SPI12_Heatmap_9provinces.png)

**06_HMM_Regimes.png**

![06_HMM_Regimes.png](./06_HMM_Regimes.png)

**07_HMM_Share.png**

![07_HMM_Share.png](./07_HMM_Share.png)

**08_Copula_Compound.png**

![08_Copula_Compound.png](./08_Copula_Compound.png)

**09_Coupling_Matrix.png**

![09_Coupling_Matrix.png](./09_Coupling_Matrix.png)

**10_Synthesis_Z.png**

![10_Synthesis_Z.png](./10_Synthesis_Z.png)

**12.png**

![12.png](./12.png)

### S3 — PET, Water Balance and SPI–SPEI

**S3_01_PET_vs_Precipitation.png**

![S3_01_PET_vs_Precipitation.png](./S3_01_PET_vs_Precipitation.png)

**S3_02_Climatic_Water_Balance.png**

![S3_02_Climatic_Water_Balance.png](./S3_02_Climatic_Water_Balance.png)

**S3_03_SPEI3_9provinces.png**

![S3_03_SPEI3_9provinces.png](./S3_03_SPEI3_9provinces.png)

**S3_04_SPEI6_9provinces.png**

![S3_04_SPEI6_9provinces.png](./S3_04_SPEI6_9provinces.png)

**S3_05_SPEI12_9provinces.png**

![S3_05_SPEI12_9provinces.png](./S3_05_SPEI12_9provinces.png)

**S3_06_SPI12_vs_SPEI12.png**

![S3_06_SPI12_vs_SPEI12.png](./S3_06_SPI12_vs_SPEI12.png)

**S3_07_SPI_SPEI_Correlation.png**

![S3_07_SPI_SPEI_Correlation.png](./S3_07_SPI_SPEI_Correlation.png)

### S4 — VPD Dynamics

**S4_01_Monthly_VPD_Trajectories.png**

![S4_01_Monthly_VPD_Trajectories.png](./S4_01_Monthly_VPD_Trajectories.png)

**S4_02_VPD_Anomalies_Deseasonalized.png**

![S4_02_VPD_Anomalies_Deseasonalized.png](./S4_02_VPD_Anomalies_Deseasonalized.png)

**S4_03_Annual_VPD_Anomaly_Heatmap.png**

![S4_03_Annual_VPD_Anomaly_Heatmap.png](./S4_03_Annual_VPD_Anomaly_Heatmap.png)

**S4_04_High_VPD_Frequency_Duration.png**

![S4_04_High_VPD_Frequency_Duration.png](./S4_04_High_VPD_Frequency_Duration.png)

**S4_05_Seasonal_VPD_Distribution.png**

![S4_05_Seasonal_VPD_Distribution.png](./S4_05_Seasonal_VPD_Distribution.png)

**S4_06_Monthly_VPD_Climatology_IQR.png**

![S4_06_Monthly_VPD_Climatology_IQR.png](./S4_06_Monthly_VPD_Climatology_IQR.png)

### S5 — Trend and Persistence Diagnostics

**S5_01_Lag1_ACF_Heatmap.png**

![S5_01_Lag1_ACF_Heatmap.png](./S5_01_Lag1_ACF_Heatmap.png)

**S5_02_MannKendall_Tau_Heatmap.png**

![S5_02_MannKendall_Tau_Heatmap.png](./S5_02_MannKendall_Tau_Heatmap.png)

**S5_03_Sen_Slope_DotPlot.png**

![S5_03_Sen_Slope_DotPlot.png](./S5_03_Sen_Slope_DotPlot.png)

**S5_04_MK_vs_MMKH_Pvalues.png**

![S5_04_MK_vs_MMKH_Pvalues.png](./S5_04_MK_vs_MMKH_Pvalues.png)

### S6 — Pettitt Change-Point Analysis

**S6_01_Pettitt_ChangePoint_Heatmap.png**

![S6_01_Pettitt_ChangePoint_Heatmap.png](./S6_01_Pettitt_ChangePoint_Heatmap.png)

**S6_02_Pre_vs_Post_Mean_Shift.png**

![S6_02_Pre_vs_Post_Mean_Shift.png](./S6_02_Pre_vs_Post_Mean_Shift.png)

**S6_03_SPEI12_Regime_Shifts.png**

![S6_03_SPEI12_Regime_Shifts.png](./S6_03_SPEI12_Regime_Shifts.png)

**S6_04_VPD_Regime_Shifts.png**

![S6_04_VPD_Regime_Shifts.png](./S6_04_VPD_Regime_Shifts.png)

**S6_05_CWB_Regime_Shifts.png**

![S6_05_CWB_Regime_Shifts.png](./S6_05_CWB_Regime_Shifts.png)

### S7 — Wavelet Analysis

**S7_GWS_pre_9provinces.png**

![S7_GWS_pre_9provinces.png](./S7_GWS_pre_9provinces.png)

**S7_GWS_spei_12_9provinces.png**

![S7_GWS_spei_12_9provinces.png](./S7_GWS_spei_12_9provinces.png)

**S7_GWS_spi_12_9provinces.png**

![S7_GWS_spi_12_9provinces.png](./S7_GWS_spi_12_9provinces.png)

**S7_GWS_vpd_kpa_9provinces.png**

![S7_GWS_vpd_kpa_9provinces.png](./S7_GWS_vpd_kpa_9provinces.png)

**S7_WPS_pre_9provinces.png**

![S7_WPS_pre_9provinces.png](./S7_WPS_pre_9provinces.png)

**S7_WPS_spei_12_9provinces.png**

![S7_WPS_spei_12_9provinces.png](./S7_WPS_spei_12_9provinces.png)

**S7_WPS_spi_12_9provinces.png**

![S7_WPS_spi_12_9provinces.png](./S7_WPS_spi_12_9provinces.png)

**S7_WPS_vpd_kpa_9provinces.png**

![S7_WPS_vpd_kpa_9provinces.png](./S7_WPS_vpd_kpa_9provinces.png)

### S8 — Hidden Markov Models

**S8_01_AIC_BIC.png**

![S8_01_AIC_BIC.png](./S8_01_AIC_BIC.png)

**S8_01_HMM_AIC_BIC.png**

![S8_01_HMM_AIC_BIC.png](./S8_01_HMM_AIC_BIC.png)

**S8_02_HMM_Regimes.png**

![S8_02_HMM_Regimes.png](./S8_02_HMM_Regimes.png)

**S8_02_Regimes.png**

![S8_02_Regimes.png](./S8_02_Regimes.png)

**S8_03_Durations.png**

![S8_03_Durations.png](./S8_03_Durations.png)

**S8_03_HMM_Durations.png**

![S8_03_HMM_Durations.png](./S8_03_HMM_Durations.png)

### S9 — Copula and Compound Events

**S9_01_Copula_Dependence.png**

![S9_01_Copula_Dependence.png](./S9_01_Copula_Dependence.png)

**S9_01_Dependence.png**

![S9_01_Dependence.png](./S9_01_Dependence.png)

**S9_02_Compound_Heatmap.png**

![S9_02_Compound_Heatmap.png](./S9_02_Compound_Heatmap.png)

**S9_03_Copula_Scatter.png**

![S9_03_Copula_Scatter.png](./S9_03_Copula_Scatter.png)

**S9_03_Pseudo_Scatter.png**

![S9_03_Pseudo_Scatter.png](./S9_03_Pseudo_Scatter.png)

### S10 — Transfer Entropy

**S10_01_TE_Heatmap.png**

![S10_01_TE_Heatmap.png](./S10_01_TE_Heatmap.png)

**S10_02_TE_By_Pathway.png**

![S10_02_TE_By_Pathway.png](./S10_02_TE_By_Pathway.png)

## 15. Numerical Output Files

The repository includes CSV files containing the statistical results and supporting numerical outputs.

| File                                  | Description                                                        |
| ------------------------------------- | ------------------------------------------------------------------ |
| `S3_SPI_vs_SPEI_Summary.csv`          | SPI–SPEI correlations and RMSE values                              |
| `S4_High_VPD_Spells.csv`              | High-VPD event records                                             |
| `S4_VPD_Summary_9provinces.csv`       | VPD summaries for nine provinces                                   |
| `S5_Trend_Analysis_Summary.csv`       | Mann–Kendall, Modified MK, Sen's slope and autocorrelation results |
| `S6_Pettitt_Regime_Shift_Summary.csv` | Pettitt change points and pre/post comparisons                     |
| `S7_Global_Wavelet_Spectrum.csv`      | Global wavelet spectrum numerical outputs                          |
| `S8_AIC_BIC.csv`                      | Model comparison results                                           |
| `S8_Durations.csv`                    | Regime duration outputs                                            |
| `S8_HMM_AIC_BIC.csv`                  | HMM AIC and BIC results                                            |
| `S8_HMM_Expected_Durations.csv`       | Expected regime durations                                          |
| `S8_Transitions.csv`                  | Regime transition probabilities                                    |
| `S9_Compound_Probabilities.csv`       | Compound event probability estimates                               |
| `S9_Copula_Families.csv`              | Selected copula families and dependence statistics                 |
| `S10_Transfer_Entropy.csv`            | Transfer Entropy estimates and significance                        |
| `S11_Master_Comparison.csv`           | Integrated nine-province comparison                                |

The CSV files are provided to support transparent examination of the reported findings.

---

## 16. Scientific Contribution and Originality

The principal contribution of this research is the development of an integrated statistical framework for examining atmospheric drought dynamics across a multi-province region.

The study moves beyond a conventional precipitation-only approach by jointly evaluating precipitation anomalies, atmospheric dryness, potential evapotranspiration, climatic water balance, and latent climatic regimes.

Its methodological contribution is based on the combination of:

1. **Multi-scale drought assessment:** SPI and SPEI at 3-, 6-, and 12-month accumulation periods.
2. **Atmospheric dryness analysis:** VPD variability, trends, anomalies, and high-VPD event characteristics.
3. **Non-parametric statistical inference:** Mann–Kendall, Modified Mann–Kendall, and Sen's slope.
4. **Structural change detection:** Pettitt change-point analysis and pre/post-change comparisons.
5. **Time-frequency analysis:** Wavelet Power Spectrum and Global Wavelet Spectrum.
6. **Latent-state modelling:** Hidden Markov Models and regime transition probabilities.
7. **Nonlinear dependence analysis:** Copula families and compound-event probabilities.
8. **Information-theoretic analysis:** Transfer Entropy and directional information transfer.

The combination of these approaches provides a broader analytical perspective on regional atmospheric drought than the application of individual drought indices or trend tests alone.

The comparative nine-province framework also makes it possible to investigate spatial differences in the statistical characteristics of atmospheric dryness and drought.

### Main Scientific Insights

The preliminary findings support four central insights:

- Atmospheric dryness and potential evapotranspiration show widespread positive trends, even though precipitation does not exhibit statistically significant Pettitt change points.
- SPI and SPEI are strongly correlated, particularly at longer accumulation periods, but their trend and change-point results are not identical.
- Latent climatic regimes and their expected durations differ across provinces, suggesting heterogeneous temporal behaviour.
- Copula and Transfer Entropy results identify spatial differences in compound-event dependence and directional information transfer.

These findings provide a basis for further research on atmospheric drought monitoring, regional hydroclimatic variability, and climate-related environmental risks.

---

## 17. Limitations and Methodological Considerations

The findings should be interpreted within the limitations of the data and analytical methods.

### 17.1. Gridded Meteorological Data

NASA POWER provides gridded estimates. The outputs may differ from conventional station observations because of spatial resolution, interpolation, and underlying data sources.

Independent station validation is recommended.

### 17.2. PET Estimation

Potential evapotranspiration is estimated using the Hargreaves–Samani method. Alternative PET formulations may produce different estimates.

### 17.3. Statistical Trends

A statistically significant monotonic trend does not necessarily imply a linear physical process. Trend magnitude, temporal variability, and possible non-stationarity should be considered together.

### 17.4. Change-Point Interpretation

Pettitt identifies a candidate statistical change point. It does not independently identify the physical mechanism responsible for the shift.

### 17.5. HMM Model Selection

The four-state candidate produces the lowest AIC and BIC values among the tested models. However, model selection should also consider state interpretability, parameter stability, initialization sensitivity, and possible overfitting.

### 17.6. Copula Modelling

Compound-event probability estimates depend on the selected marginal distributions, copula family, and tail-threshold definition.

### 17.7. Transfer Entropy

Transfer Entropy measures directional information transfer. It does not independently demonstrate a physical causal relationship.

### 17.8. Statistical Significance

Statistical significance does not automatically imply practical, ecological, or socio-economic significance. The magnitude and physical interpretation of the estimated changes remain important.

---

## 18. Conclusion

This research provides an integrated assessment of atmospheric drought dynamics and climatic regime variability across nine provinces in Southeastern Türkiye during 1981–2025.

The trend analysis identifies statistically significant positive VPD trends in eight provinces and statistically significant positive PET trends in all nine provinces. These results indicate widespread changes in atmospheric dryness and potential evaporative demand in the analysed NASA POWER-derived series.

The Pettitt results identify significant VPD change points in Batman, Diyarbakır, Mardin, Siirt, and Şırnak, while significant PET change points occur in Diyarbakır, Gaziantep, Kilis, Mardin, and Şırnak.

The SPI-12 and SPEI-12 results demonstrate that precipitation-based and climatic-water-balance-based indicators do not necessarily exhibit identical temporal behaviour. The SPI–SPEI correlations become stronger at longer accumulation periods, reaching values as high as 0.9501 at the 12-month scale.

The Hidden Markov Model results reveal province-specific regime persistence and transition characteristics. Copula analysis identifies particularly high estimated compound-event enhancement in Kilis at the examined 2% tail threshold. Transfer Entropy identifies significant directional information-transfer pathways in Gaziantep, Kilis, and Şanlıurfa.

Taken together, these findings demonstrate the importance of examining drought through multiple atmospheric and hydroclimatic dimensions.

The research provides a comparative regional framework for investigating atmospheric dryness, drought persistence, climatic regime variability, and compound hydroclimatic conditions.

---

## 19. Researcher and Academic Profile

**Ahmet Solmaz**

**Academic Research Interests**

- Climatology
- Climate Variability and Change
- Atmospheric Drought Dynamics
- Hydroclimatic Variability
- Extreme Climate Events
- Statistical Climatology
- Time-Series Analysis
- Climate Risk Analysis
- Environmental Geography
- Advanced Statistical Modelling

**Research Data:** NASA POWER
**Statistical Environment:** R
**Study Region:** Southeastern Türkiye
**Study Period:** 1981–2025

---

## 20. Research Statement

This project was designed and conducted by **Ahmet Solmaz** as an independent academic research study focusing on atmospheric drought dynamics, hydroclimatic variability, and climatic regime changes in Southeastern Türkiye.

The project aims to contribute to regional climatology through the integration of conventional drought indicators and advanced statistical methods.

The figures, numerical outputs, and statistical summaries presented in this repository document the analytical results of the research.

---

\<p align="center">
&#x20; \<strong>RESEARCH CONDUCTED BY AHMET SOLMAZ\</strong>
\</p>

\<p align="center">
&#x20; \<em>Atmospheric Drought • Climatology • Hydroclimatic Variability • Advanced Statistical Analysis\</em>
\</p>
