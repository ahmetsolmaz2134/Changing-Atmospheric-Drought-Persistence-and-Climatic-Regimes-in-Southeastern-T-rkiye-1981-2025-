
# =====================================================================
# COMPLETE SCIENTIFIC README BUILDER
# Changing Atmospheric Drought Persistence and Climatic Regimes
# in Southeastern Türkiye (1981-2025)
#
# Researcher: Ahmet Solmaz
# Data source: NASA POWER
# Language: English
#
# IMPORTANT:
# Run this script from the ROOT directory of the GitHub repository.
# It reads the existing CSV and PNG files and creates README.md.
# =====================================================================

options(stringsAsFactors = FALSE, scipen = 5)

# ---------------------------------------------------------------------
# 1. CHECK REPOSITORY DIRECTORY AND BACK UP EXISTING README
# ---------------------------------------------------------------------

if (!file.exists("S11_Master_Comparison.csv")) {
  stop(
    "Repository root not detected. Set the working directory to the ",
    "folder containing S11_Master_Comparison.csv."
  )
}

if (file.exists("README.md")) {
  backup <- file.path(
    tempdir(),
    paste0("README_backup_", format(Sys.time(), "%Y%m%d_%H%M%S"), ".md")
  )
  file.copy("README.md", backup, overwrite = TRUE)
  cat("Previous README backed up to:", backup, "\n")
}

# ---------------------------------------------------------------------
# 2. READ ALL CSV FILES
# ---------------------------------------------------------------------

csv_files <- sort(list.files(
  ".",
  pattern = "\\.csv$",
  ignore.case = TRUE
))

png_files <- sort(list.files(
  ".",
  pattern = "\\.png$",
  ignore.case = TRUE
))

read_csv_safe <- function(file) {

  x <- tryCatch(
    read.csv(
      file,
      check.names = FALSE,
      stringsAsFactors = FALSE,
      fileEncoding = "UTF-8-BOM"
    ),
    error = function(e) {
      read.csv(
        file,
        check.names = FALSE,
        stringsAsFactors = FALSE
      )
    }
  )

  x
}

csv_data <- setNames(
  lapply(csv_files, read_csv_safe),
  tools::file_path_sans_ext(csv_files)
)

get_data <- function(filename) {
  key <- tools::file_path_sans_ext(filename)

  if (!key %in% names(csv_data)) {
    stop(paste("Required CSV file not found:", filename))
  }

  csv_data[[key]]
}

# Required analytical files
trend <- get_data("S5_Trend_Analysis_Summary.csv")
pettitt <- get_data("S6_Pettitt_Regime_Shift_Summary.csv")
spi_spei <- get_data("S3_SPI_vs_SPEI_Summary.csv")
vpd <- get_data("S4_VPD_Summary_9provinces.csv")
hmm <- get_data("S8_HMM_AIC_BIC.csv")
hmm_duration <- get_data("S8_HMM_Expected_Durations.csv")
copula <- get_data("S9_Compound_Probabilities.csv")
te <- get_data("S10_Transfer_Entropy.csv")
master <- get_data("S11_Master_Comparison.csv")

# ---------------------------------------------------------------------
# 3. MARKDOWN FORMATTING FUNCTIONS
# ---------------------------------------------------------------------

clean_text <- function(x) {
  x <- as.character(x)
  x[is.na(x)] <- "NA"
  x <- gsub("\\|", "\\\\|", x)
  x <- gsub("[\r\n]+", " ", x)
  x
}

format_number <- function(x) {

  if (is.na(x)) return("NA")

  if (is.logical(x)) {
    return(ifelse(x, "TRUE", "FALSE"))
  }

  if (is.numeric(x)) {

    if (x == 0) return("0")

    if (abs(x) < 0.001) {
      return(formatC(x, format = "e", digits = 3))
    }

    return(formatC(x, format = "f", digits = 4))
  }

  clean_text(x)
}

markdown_table <- function(dat) {

  if (is.null(dat) || nrow(dat) == 0) {
    return("_No records available._")
  }

  dat <- as.data.frame(dat, check.names = FALSE)

  header <- paste0(
    "| ",
    paste(clean_text(names(dat)), collapse = " | "),
    " |"
  )

  separator <- paste0(
    "| ",
    paste(rep("---", ncol(dat)), collapse = " | "),
    " |"
  )

  body <- apply(dat, 1, function(r) {
    values <- vapply(
      seq_along(r),
      function(i) format_number(dat[[i]][as.integer(rownames(dat)[1])]),
      character(1)
    )
  })

  # Format rows without losing numeric precision
  body <- vapply(seq_len(nrow(dat)), function(i) {
    values <- vapply(seq_len(ncol(dat)), function(j) {
      format_number(dat[[j]][i])
    }, character(1))

    paste0("| ", paste(values, collapse = " | "), " |")
  }, character(1))

  paste(c(header, separator, body), collapse = "\n")
}

add_csv_table <- function(file) {

  dat <- read_csv_safe(file)

  c(
    paste0("### ", tools::file_path_sans_ext(file)),
    "",
    paste0("Original dataset: [", file, "](./", file, ")"),
    "",
    markdown_table(dat),
    ""
  )
}

# ---------------------------------------------------------------------
# 4. DYNAMIC STATISTICAL RESULTS
# ---------------------------------------------------------------------

# Trend counts
trend$variable <- as.character(trend$variable)
trend$sig_05 <- as.logical(trend$sig_05)

trend_counts <- aggregate(
  sig_05 ~ variable,
  data = trend,
  FUN = function(x) sum(x, na.rm = TRUE)
)

names(trend_counts)[2] <- "significant_provinces"

trend_totals <- aggregate(
  sig_05 ~ variable,
  data = trend,
  FUN = length
)

names(trend_totals)[2] <- "total_provinces"

trend_summary <- merge(
  trend_counts,
  trend_totals,
  by = "variable"
)

trend_summary$non_significant_provinces <-
  trend_summary$total_provinces -
  trend_summary$significant_provinces

trend_summary$interpretation <- ifelse(
  trend_summary$significant_provinces == 0,
  "No significant trend",
  paste0(
    trend_summary$significant_provinces,
    " of ",
    trend_summary$total_provinces,
    " provinces significant"
  )
)

# Pettitt counts and significant locations
pettitt$sig_05 <- as.logical(pettitt$sig_05)

pettitt_summary <- aggregate(
  sig_05 ~ variable,
  data = pettitt,
  FUN = function(x) sum(x, na.rm = TRUE)
)

names(pettitt_summary)[2] <- "significant_change_points"

pettitt_locations <- function(variable_name) {

  z <- pettitt[
    pettitt$variable == variable_name &
      pettitt$sig_05 == TRUE,
    ,
    drop = FALSE
  ]

  if (nrow(z) == 0) return("None")

  paste(
    paste0(z$province, " (", z$change_year, ")"),
    collapse = ", "
  )
}

# Correlation ranges
correlation_ranges <- do.call(
  rbind,
  lapply(unique(spi_spei$scale), function(s) {

    z <- spi_spei[spi_spei$scale == s, ]

    data.frame(
      scale = s,
      minimum_r = min(z$r, na.rm = TRUE),
      maximum_r = max(z$r, na.rm = TRUE),
      mean_r = mean(z$r, na.rm = TRUE)
    )
  })
)

# VPD results
highest_vpd <- vpd[which.max(vpd$mean_vpd_kpa), ]
lowest_vpd <- vpd[which.min(vpd$mean_vpd_kpa), ]

# HMM duration
min_duration <- min(
  hmm_duration$expected_duration_months,
  na.rm = TRUE
)

max_duration <- max(
  hmm_duration$expected_duration_months,
  na.rm = TRUE
)

# HMM best information-criterion model by province
hmm_best <- do.call(
  rbind,
  lapply(unique(hmm$province), function(p) {

    z <- hmm[hmm$province == p, ]

    data.frame(
      province = p,
      best_AIC_states = z$n_states[which.min(z$AIC)],
      best_BIC_states = z$n_states[which.min(z$BIC)]
    )
  })
)

# Copula 2% tail results
copula_02 <- copula[
  abs(copula$tail_alpha - 0.02) < 1e-8,
]

best_compound <- copula_02[which.max(copula_02$enh), ]

# Transfer entropy significant pathways
te$sig_05 <- as.logical(te$sig_05)

te_significant <- te[te$sig_05 == TRUE, ]

# PET and VPD Sen slope ranges
pet_trend <- trend[trend$variable == "pet", ]
vpd_trend <- trend[trend$variable == "vpd_kpa", ]
spi12_trend <- trend[trend$variable == "spi_12", ]
spei12_trend <- trend[trend$variable == "spei_12", ]

# ---------------------------------------------------------------------
# 5. FIGURE CLASSIFICATION
# ---------------------------------------------------------------------

figure_groups <- list(

  "A. Meteorological Drought: SPI and Drought Characteristics" =
    "^(01_SPI|01_SPI_SPEI|02_SPI|02_SPI_SPEI|03_SPI|04_Drought|05_SPI|05_Duration)",

  "B. Potential Evapotranspiration and Water Balance" =
    "^S3_",

  "C. Atmospheric Dryness and Vapor Pressure Deficit" =
    "^(03_VPD|04_VPD|S4_)",

  "D. Trends and Temporal Persistence" =
    "^S5_",

  "E. Pettitt Structural Change-Point Analysis" =
    "^S6_",

  "F. Wavelet and Multi-Scale Variability" =
    "^S7_",

  "G. Hidden Markov Models and Climatic Regimes" =
    "^(06_|07_|S8_)",

  "H. Copula Dependence and Compound Extremes" =
    "^(08_|09_|S9_)",

  "I. Transfer Entropy and Directional Information" =
    "^S10_",

  "J. Integrated Hydroclimatic Synthesis" =
    "^(10_|12\\.png$)"
)

figure_explanations <- function(file) {

  f <- tolower(file)

  if (grepl("spi3", f))
    return("Displays short-term standardized precipitation variability and meteorological drought conditions.")

  if (grepl("spi6", f))
    return("Shows medium-term precipitation anomalies and the temporal evolution of drought conditions.")

  if (grepl("spi12", f))
    return("Shows long-term standardized precipitation variability and persistent meteorological drought signals.")

  if (grepl("spi_spei_box|spi_spei_heat|spi_spei_correlation", f))
    return("Compares precipitation-based SPI and climatic water-balance-based SPEI, highlighting their statistical agreement and differences.")

  if (grepl("drought_metrics", f))
    return("Summarizes drought characteristics across provinces, allowing comparison of frequency, duration, and severity.")

  if (grepl("duration_severity", f))
    return("Examines the relationship between drought-event duration and accumulated severity.")

  if (grepl("pet_vs_precipitation", f))
    return("Compares precipitation and potential evapotranspiration to examine atmospheric water demand relative to water supply.")

  if (grepl("climatic_water_balance", f))
    return("Displays climatic water-balance variability and the relationship between precipitation and estimated atmospheric water demand.")

  if (grepl("spei", f))
    return("Shows standardized precipitation-evapotranspiration index variability at the specified accumulation scale.")

  if (grepl("monthly_vpd_trajectories", f))
    return("Displays the temporal evolution of monthly vapor pressure deficit across the study provinces.")

  if (grepl("vpd_anomalies", f))
    return("Shows deseasonalized VPD anomalies, helping distinguish unusual atmospheric dryness from the regular seasonal cycle.")

  if (grepl("annual_vpd", f))
    return("Compares annual VPD anomalies across provinces and highlights the temporal distribution of atmospheric dryness.")

  if (grepl("high_vpd_frequency", f))
    return("Summarizes high-VPD event frequency and duration, providing an event-based assessment of atmospheric dryness.")

  if (grepl("seasonal_vpd", f))
    return("Compares seasonal VPD distributions and reveals differences in atmospheric moisture demand between seasons.")

  if (grepl("monthly_vpd_climatology", f))
    return("Shows monthly VPD climatology and its interquartile range, illustrating the seasonal structure and dispersion of atmospheric dryness.")

  if (grepl("lag1_acf", f))
    return("Shows lag-1 autocorrelation, which measures the dependence between consecutive annual observations in the trend-analysis series.")

  if (grepl("mannkendall_tau", f))
    return("Displays Mann-Kendall tau coefficients and the direction of monotonic trends.")

  if (grepl("sen_slope", f))
    return("Compares Sen's slope estimates, quantifying the magnitude and direction of monotonic temporal changes.")

  if (grepl("mk_vs_mmkh", f))
    return("Compares conventional and autocorrelation-adjusted Mann-Kendall significance results.")

  if (grepl("pettitt_change", f))
    return("Shows estimated Pettitt change points and their statistical significance across provinces and variables.")

  if (grepl("pre_vs_post", f))
    return("Compares pre-change and post-change means to evaluate the magnitude and direction of detected shifts.")

  if (grepl("regime_shifts", f))
    return("Displays change-point behavior in the relevant hydroclimatic indicator.")

  if (grepl("wps_", f))
    return("Wavelet power spectrum showing how variability at different temporal scales evolves through time. Significance and cone-of-influence boundaries must be considered.")

  if (grepl("gws_", f))
    return("Global wavelet spectrum summarizing average wavelet power across temporal scales.")

  if (grepl("aic_bic", f))
    return("Compares candidate Hidden Markov Model specifications using information criteria. Lower values indicate better relative fit, subject to model complexity and validation.")

  if (grepl("hmm_regimes|regimes", f))
    return("Displays latent climatic states estimated by Hidden Markov Models.")

  if (grepl("durations", f))
    return("Shows expected residence durations of the estimated latent climatic regimes.")

  if (grepl("transitions", f))
    return("Transition probabilities describe the estimated movement between latent climatic states.")

  if (grepl("copula_dependence|dependence", f))
    return("Illustrates the estimated dependence structure between the variables included in the copula analysis.")

  if (grepl("compound_heatmap|copula_compound", f))
    return("Displays estimated joint extreme-event probabilities or compound-event enhancement across provinces.")

  if (grepl("copula_scatter|pseudo_scatter", f))
    return("Visualizes transformed observations used to investigate dependence and joint-tail behavior.")

  if (grepl("te_heatmap", f))
    return("Shows Transfer Entropy estimates and statistical evidence for directional information transfer.")

  if (grepl("te_by_pathway", f))
    return("Compares directional information-transfer pathways between precipitation, VPD, and drought.")

  if (grepl("synthesis", f) || grepl("coupling_matrix", f))
    return("Integrates multiple hydroclimatic indicators to compare regional patterns and relationships.")

  return("Additional graphical output from the statistical analysis. Interpret together with the corresponding methods and numerical results.")
}

# ---------------------------------------------------------------------
# 6. BUILD ALL FIGURE SECTIONS
# ---------------------------------------------------------------------

figure_section <- c(
  "# 6. Complete Graphical Results",
  "",
  "All PNG figures available in the repository are displayed below.",
  "Each figure is accompanied by a short explanation of its analytical purpose.",
  ""
)

used_figures <- character(0)

for (group_name in names(figure_groups)) {

  selected <- png_files[
    grepl(
      figure_groups[[group_name]],
      png_files,
      ignore.case = TRUE
    )
  ]

  if (length(selected) == 0) next

  figure_section <- c(
    figure_section,
    paste0("## ", group_name),
    ""
  )

  for (f in selected) {

    title <- tools::file_path_sans_ext(f)
    title <- gsub("_", " ", title)

    figure_section <- c(
      figure_section,
      paste0("### ", title),
      "",
      figure_explanations(f),
      "",
      paste0("![", title, "](./", f, ")"),
      ""
    )
  }

  used_figures <- c(used_figures, selected)
}

# Any unmatched images are still included
remaining <- setdiff(png_files, used_figures)

if (length(remaining) > 0) {

  figure_section <- c(
    figure_section,
    "## Additional Figures",
    ""
  )

  for (f in remaining) {

    title <- tools::file_path_sans_ext(f)

    figure_section <- c(
      figure_section,
      paste0("### ", gsub("_", " ", title)),
      "",
      figure_explanations(f),
      "",
      paste0("![", title, "](./", f, ")"),
      ""
    )
  }
}

# ---------------------------------------------------------------------
# 7. DYNAMIC RESULTS TEXT
# ---------------------------------------------------------------------

get_count <- function(variable_name) {

  z <- trend[trend$variable == variable_name, ]

  if (nrow(z) == 0) return(NA_integer_)

  sum(z$sig_05, na.rm = TRUE)
}

vpd_sig <- get_count("vpd_kpa")
pet_sig <- get_count("pet")
spi12_sig <- get_count("spi_12")
spei12_sig <- get_count("spei_12")
precip_sig <- get_count("pre")
cwb_sig <- get_count("cwb")

vpd_pettitt <- pettitt_locations("vpd_kpa")
pet_pettitt <- pettitt_locations("pet")
pre_pettitt <- pettitt_locations("pre")
spi_pettitt <- pettitt_locations("spi_12")
spei_pettitt <- pettitt_locations("spei_12")
cwb_pettitt <- pettitt_locations("cwb")

vpd_slope_min <- min(vpd_trend$sen_slope_yr, na.rm = TRUE)
vpd_slope_max <- max(vpd_trend$sen_slope_yr, na.rm = TRUE)

pet_slope_min <- min(pet_trend$sen_slope_yr, na.rm = TRUE)
pet_slope_max <- max(pet_trend$sen_slope_yr, na.rm = TRUE)

cor_text <- paste(
  apply(correlation_ranges, 1, function(x) {
    paste0(
      x[1], ": r = ",
      round(as.numeric(x[2]), 3), "–",
      round(as.numeric(x[3]), 3)
    )
  }),
  collapse = "; "
)

significant_te_text <- if (nrow(te_significant) > 0) {
  paste(
    paste0(
      te_significant$province,
      " (",
      te_significant$pathway,
      ", TE = ",
      round(te_significant$te_bits, 4),
      " bits, p = ",
      signif(te_significant$p_value, 3),
      ")"
    ),
    collapse = "; "
  )
} else {
  "No statistically significant pathways were identified."
}

results_section <- c(

"# 7. Statistical Results and Scientific Interpretation",

"## 7.1. Trend Analysis",

"Trend analysis was conducted using the Mann-Kendall test and Sen's slope estimator. The modified Mann-Kendall results were also evaluated to consider the possible influence of serial autocorrelation.",

"All trend counts below are calculated directly from `S5_Trend_Analysis_Summary.csv`, using the `sig_05` field.",

paste0(
  "**VPD:** ",
  vpd_sig,
  " of 9 provinces exhibit statistically significant trends at the 0.05 level."
),

paste0(
  "**Potential evapotranspiration:** ",
  pet_sig,
  " of 9 provinces exhibit statistically significant trends."
),

paste0(
  "**SPI-12:** ",
  spi12_sig,
  " of 9 provinces exhibit statistically significant trends."
),

paste0(
  "**SPEI-12:** ",
  spei12_sig,
  " of 9 provinces exhibit statistically significant trends."
),

paste0(
  "**Precipitation:** ",
  precip_sig,
  " of 9 provinces exhibit statistically significant trends."
),

paste0(
  "**Climatic water balance:** ",
  cwb_sig,
  " of 9 provinces exhibit statistically significant trends."
),

paste0(
  "The VPD Sen slope estimates range from ",
  signif(vpd_slope_min, 4),
  " to ",
  signif(vpd_slope_max, 4),
  " kPa per year in the annual trend summary."
),

paste0(
  "The PET Sen slope estimates range from ",
  signif(pet_slope_min, 4),
  " to ",
  signif(pet_slope_max, 4),
  " in the source variable's reported units per year."
),

"**Scientific interpretation:** The widespread positive VPD trends indicate increasing atmospheric moisture demand in most provinces. The positive PET trends are consistent with an increase in estimated atmospheric evaporative demand. However, the absence of significant SPEI-12 trends indicates that the long-term response of the precipitation-evapotranspiration balance is not identical to the VPD trend pattern.",

"Positive SPI-12 trends in three provinces should not be interpreted as increasing drought. A positive trend in a standardized precipitation index indicates a shift toward relatively wetter standardized precipitation conditions.",

"",

"## 7.2. SPI and SPEI Comparison",

paste0(
  "The SPI-SPEI correlation ranges are: ",
  cor_text,
  "."
),

"**Scientific interpretation:** Correlations generally become stronger at longer accumulation scales. This indicates a closer statistical correspondence between SPI and SPEI at longer time scales. Nevertheless, SPI and SPEI are not interchangeable: SPI represents precipitation anomalies, whereas SPEI also incorporates potential evapotranspiration.",

"",

"## 7.3. Atmospheric Dryness and VPD",

paste0(
  "The highest mean VPD is recorded in ",
  highest_vpd$province,
  " (",
  round(highest_vpd$mean_vpd_kpa, 3),
  " kPa)."
),

paste0(
  "The lowest mean VPD is recorded in ",
  lowest_vpd$province,
  " (",
  round(lowest_vpd$mean_vpd_kpa, 3),
  " kPa)."
),

"**Scientific interpretation:** VPD describes the difference between saturation vapor pressure and actual vapor pressure. Higher VPD represents greater atmospheric moisture demand. It is relevant to atmospheric dryness and potential plant water stress, but it is not a direct measurement of soil moisture.",

"",

"## 7.4. Pettitt Change-Point Analysis",

"Significant change points were evaluated at p < 0.05. The locations and years below are taken directly from the Pettitt summary file.",

paste0("**VPD significant change points:** ", vpd_pettitt, "."),

paste0("**PET significant change points:** ", pet_pettitt, "."),

paste0("**Precipitation significant change points:** ", pre_pettitt, "."),

paste0("**SPI-12 significant change points:** ", spi_pettitt, "."),

paste0("**SPEI-12 significant change points:** ", spei_pettitt, "."),

paste0("**Climatic water balance significant change points:** ", cwb_pettitt, "."),

"**Scientific interpretation:** The change-point results indicate that the timing and statistical significance of structural shifts vary between variables and provinces. A detected change point identifies a statistical distributional shift; it does not independently establish the physical cause of that shift.",

"",

"## 7.5. Hidden Markov Models",

"The two-, three-, and four-state HMM specifications were compared using Akaike and Bayesian information criteria.",

paste0(
  "The four-state specification has the lowest AIC in ",
  sum(hmm_best$best_AIC_states == 4),
  " of 9 provinces and the lowest BIC in ",
  sum(hmm_best$best_BIC_states == 4),
  " of 9 provinces."
),

paste0(
  "The estimated expected state durations range from ",
  round(min_duration, 2),
  " to ",
  round(max_duration, 2),
  " months."
),

"**Scientific interpretation:** The estimated states represent latent statistical regimes inferred from the observed hydroclimatic series. Expected duration describes the estimated residence time within a state. The four-state model's lower information criteria provide evidence of better relative fit among the tested candidates, but the final model choice should also consider state separation, stability, parameter uncertainty, and physical interpretability.",

"",

"## 7.6. Copula and Compound Extreme Events",

paste0(
  "At the 2% tail threshold, the largest compound-event enhancement value is ",
  round(best_compound$enh, 3),
  " in ",
  best_compound$province,
  ". The corresponding estimated joint probability is ",
  signif(best_compound$p_joint, 4),
  "."
),

"**Scientific interpretation:** Copula analysis evaluates the dependence structure and joint-tail behavior of the variables included in the model. The enhancement coefficient should be interpreted according to its calculation and reference probability. It is not automatically equivalent to an observed increase in event counts.",

"",

"## 7.7. Transfer Entropy",

paste0(
  "The statistically significant directional information-transfer pathways are: ",
  significant_te_text,
  "."
),

"**Scientific interpretation:** Transfer Entropy evaluates whether the past of one variable provides additional information about another variable beyond the latter's own past, under the specified model. It is a measure of directional information transfer and should not be presented as definitive physical causation.",

"",

"## 7.8. Integrated Provincial Comparison",

"The master comparison table combines drought-related indicators, VPD, estimated VPD trend slopes, maximum drought-spell duration, cumulative severity, Kendall association, and joint probability estimates. It is included in the numerical appendix below so that provincial differences can be inspected directly.",

""
)

# ---------------------------------------------------------------------
# 8. FULL NUMERICAL TABLES FROM EVERY CSV
# ---------------------------------------------------------------------

numerical_section <- c(
  "# 8. Complete Numerical Results",
  "",
  "The following tables reproduce the numerical contents of the CSV files stored in the repository. Numeric values are formatted for readability; the linked CSV files retain the original stored precision.",
  ""
)

for (f in csv_files) {
  numerical_section <- c(
    numerical_section,
    add_csv_table(f)
  )
}

# ---------------------------------------------------------------------
# 9. COMPLETE RESEARCH NARRATIVE
# ---------------------------------------------------------------------

intro <- c(

"# Changing Atmospheric Drought Persistence and Climatic Regimes in Southeastern Türkiye (1981–2025)",

"**Researcher:** Ahmet Solmaz",

"**Research field:** Climatology | Hydroclimatic Variability | Atmospheric Drought",

"**Data source:** NASA POWER",

"**Study period:** 1981–2025",

"**Study region:** Southeastern Türkiye",

"**Analytical environment:** R",

"",

"## 1. Abstract",

"This research investigates the temporal dynamics of atmospheric dryness, meteorological drought, drought persistence, and latent climatic regimes across nine provinces in Southeastern Türkiye during 1981–2025. The study integrates precipitation-based drought indices, precipitation-evapotranspiration-based drought indices, vapor pressure deficit, potential evapotranspiration, climatic water balance, non-parametric trend analysis, change-point detection, wavelet methods, Hidden Markov Models, copula dependence analysis, and Transfer Entropy.",

"By combining these approaches, the research examines whether atmospheric dryness and drought indicators exhibit similar temporal behavior, whether structural changes differ between provinces, and whether the hydroclimatic system can be characterized through latent regimes and nonlinear dependence structures.",

"",

"## 2. Why Was This Research Conducted?",

"Atmospheric drought cannot be fully characterized by precipitation deficits alone. Changes in temperature, relative humidity, and atmospheric evaporative demand may modify the relationship between precipitation and drought conditions.",

"Conventional drought assessments often focus on the magnitude or frequency of dry conditions. However, the duration, persistence, temporal structure, and interactions between hydroclimatic variables are also important for understanding regional drought dynamics.",

"This research was therefore designed to address the following scientific problems:",

"- Whether atmospheric moisture demand has changed across the study region.",
"- Whether precipitation-based and water-balance-based drought indicators reveal consistent trends.",
"- Whether significant structural shifts have occurred in hydroclimatic time series.",
"- Whether drought and atmospheric dryness exhibit temporal persistence.",
"- Whether latent climatic regimes can be identified statistically.",
"- Whether nonlinear dependence contributes to compound extreme conditions.",
"- Whether directional information-transfer pathways differ between provinces.",

"",

"## 3. Research Objectives",

"The principal objective is to develop an integrated statistical assessment of changing atmospheric drought dynamics and climatic regimes in Southeastern Türkiye.",

"The specific objectives are:",

"1. Quantify the temporal behavior of SPI and SPEI at multiple accumulation scales.",
"2. Investigate long-term changes in VPD and potential evapotranspiration.",
"3. Estimate monotonic trends using Mann-Kendall and Sen's slope.",
"4. Evaluate serial dependence and temporal persistence.",
"5. Identify statistical change points using Pettitt's test.",
"6. Examine multi-scale variability using wavelet analysis.",
"7. Identify latent climatic states using Hidden Markov Models.",
"8. Estimate state transitions and expected regime durations.",
"9. Investigate nonlinear dependence and compound extremes using copula methods.",
"10. Evaluate directional information transfer using Transfer Entropy.",

"",

"## 4. Study Area",

"The study covers nine provinces in Southeastern Türkiye: Adıyaman, Batman, Diyarbakır, Gaziantep, Kilis, Mardin, Siirt, Şırnak, and Şanlıurfa.",

"The regional design allows the investigation of provincial contrasts within a common broad climatic setting while recognizing local differences in hydroclimatic variability.",

"",

"## 5. Data and Variables",

"Daily meteorological data were obtained from NASA POWER and organized into monthly analytical series. The study period covers 1981–2025.",

"| Variable | NASA POWER parameter | Analytical role |",
"|---|---|---|",
"| Mean air temperature | T2M | Thermal conditions and VPD calculation inputs |",
"| Maximum air temperature | T2M_MAX | Temperature variability |",
"| Minimum air temperature | T2M_MIN | Temperature variability |",
"| Precipitation | PRECTOTCORR | Meteorological water input |",
"| Relative humidity | RH2M | Atmospheric moisture conditions |",
"| Wind speed | WS2M | Meteorological context |",

"Potential evapotranspiration was estimated using the Hargreaves-Samani approach. SPI and SPEI were calculated at 3-, 6-, and 12-month accumulation scales.",

"NASA POWER is a gridded meteorological data product. Its estimates should not be treated as direct station observations. Independent station validation is recommended where suitable observations are available.",

"",

"## 6. Statistical and Analytical Methods",

"### 6.1. Drought indices",

"SPI-3, SPI-6, and SPI-12 characterize standardized precipitation anomalies at short, medium, and long accumulation scales. SPEI-3, SPEI-6, and SPEI-12 incorporate precipitation and potential evapotranspiration and therefore represent climatic water-balance anomalies.",

"### 6.2. Atmospheric dryness",

"Vapor Pressure Deficit is used to characterize atmospheric moisture demand. Monthly trajectories, seasonal distributions, anomalies, climatology, and high-VPD event characteristics are evaluated.",

"### 6.3. Trend and persistence",

"The Mann-Kendall test evaluates monotonic trends, while Sen's slope estimates their magnitude. Modified Mann-Kendall results are used to examine the possible influence of serial autocorrelation. Lag-1 autocorrelation and event-duration metrics provide complementary information about temporal persistence.",

"### 6.4. Structural changes",

"Pettitt's test is used to identify potential single change points in the statistical distribution of hydroclimatic time series. Pre-change and post-change conditions are compared.",

"### 6.5. Wavelet analysis",

"Wavelet power spectra and global wavelet spectra are used to examine temporal variability at multiple scales. Interpretation considers statistical significance and the cone of influence.",

"### 6.6. Hidden Markov Models",

"Two-, three-, and four-state HMM specifications are compared using AIC and BIC. Latent regime frequencies, transition probabilities, and expected state durations are evaluated.",

"### 6.7. Copula analysis",

"Copula methods are used to investigate dependence structures and joint-tail probabilities associated with compound hydroclimatic extremes.",

"### 6.8. Transfer Entropy",

"Transfer Entropy is used to evaluate directional information transfer between precipitation, VPD, and drought indicators.",

""
)

# ---------------------------------------------------------------------
# 10. SCIENTIFIC CONTRIBUTION AND LIMITATIONS
# ---------------------------------------------------------------------

conclusion <- c(

"# 9. Overall Discussion",

"The preliminary results indicate that atmospheric dryness, precipitation-based drought, and climatic water-balance indicators do not exhibit identical temporal behavior across Southeastern Türkiye.",

"The widespread positive VPD trends and positive PET trends contrast with the more spatially limited significant SPI-12 trends and the absence of significant SPEI-12 trends in the trend summary. This distinction emphasizes the need to evaluate atmospheric moisture demand alongside precipitation anomalies.",

"The Pettitt results further indicate that significant structural changes are variable-dependent and spatially heterogeneous. HMM results provide a probabilistic description of latent climatic states, while copula and Transfer Entropy analyses offer additional perspectives on dependence and directional information transfer.",

"These findings support a multidimensional interpretation of atmospheric drought rather than reliance on a single indicator.",

"",

"## 10. Scientific Contribution",

"The main contribution of this research is its integrated statistical framework for evaluating atmospheric drought dynamics and climatic regimes across nine provinces.",

"The research combines:",

"- Multi-scale meteorological and climatic drought indices.",
"- Atmospheric dryness assessment using VPD.",
"- Trend magnitude and significance evaluation.",
"- Autocorrelation and temporal persistence diagnostics.",
"- Statistical change-point detection.",
"- Multi-scale wavelet analysis.",
"- Probabilistic latent-regime classification.",
"- Regime transition and expected-duration assessment.",
"- Nonlinear dependence and compound-event probability analysis.",
"- Directional information-transfer analysis.",

"The combination of these approaches allows the study to examine not only whether hydroclimatic indicators have changed, but also how their temporal structures and statistical relationships differ across the region.",

"",

"## 11. Methodological Limitations",

"Several considerations are important when interpreting the results:",

"1. NASA POWER gridded estimates should ideally be validated against independent meteorological station observations.",
"2. Hargreaves-Samani PET is an empirical estimate and may differ from estimates obtained using more complete meteorological inputs.",
"3. Serial autocorrelation and seasonality can influence trend and dependence tests.",
"4. Wavelet interpretation must consider significance testing and edge effects.",
"5. HMM selection requires assessment of state stability, separation, uncertainty, and physical interpretability in addition to information criteria.",
"6. Copula results depend on the selected dependence family and tail specification.",
"7. Transfer Entropy indicates directional information transfer, not definitive physical causality.",
"8. Multiple hypothesis testing should be considered when interpreting large collections of province-variable tests.",

"",

"## 12. Reproducibility and Data Availability",

"All PNG graphical outputs in the repository are embedded in this README. Numerical results are presented using the available CSV files, which are also linked individually.",

"The R scripts used for the analytical workflow are retained in the repository. The figures and tables should be interpreted together with their corresponding analytical definitions and model assumptions.",

"",

"## 13. Researcher",

"**Ahmet Solmaz**",

"Geography | Climatology | Environmental Research",

"Research interests: Climate Variability and Change; Atmospheric Drought; Statistical Climatology; Hydroclimatic Variability; Extreme Climate Events; Climatic Regime Analysis.",

"",

"**Data source:** NASA POWER",

"**Study period:** 1981–2025",

"**Study region:** Southeastern Türkiye",

"**Statistical environment:** R",

"",

"*This repository presents a reproducible regional climatological research project. Numerical interpretations are based on the analytical CSV outputs available in the repository and should be considered alongside the stated methodological limitations.*",

""
)

# ---------------------------------------------------------------------
# 11. ASSEMBLE FINAL README
# ---------------------------------------------------------------------

readme <- c(
  intro,
  results_section,
  figure_section,
  numerical_section,
  conclusion
)

writeLines(
  enc2utf8(readme),
  con = "README.md",
  useBytes = TRUE
)

# ---------------------------------------------------------------------
# 12. FINAL VALIDATION
# ---------------------------------------------------------------------

cat("\n==============================================\n")
cat("ACADEMIC README CREATED SUCCESSFULLY\n")
cat("==============================================\n")

cat("PNG figures included:", length(png_files), "\n")
cat("CSV files included:", length(csv_files), "\n")
cat("Trend records:", nrow(trend), "\n")
cat("Pettitt records:", nrow(pettitt), "\n")
cat("HMM model records:", nrow(hmm), "\n")
cat("Transfer Entropy records:", nrow(te), "\n")
cat("README lines:", length(readme), "\n")
cat("Output: README.md\n")

cat("\nKey calculated findings:\n")
cat("VPD significant trends:", vpd_sig, "/9\n")
cat("PET significant trends:", pet_sig, "/9\n")
cat("SPI-12 significant trends:", spi12_sig, "/9\n")
cat("SPEI-12 significant trends:", spei12_sig, "/9\n")
cat("Highest mean VPD:", highest_vpd$province,
    round(highest_vpd$mean_vpd_kpa, 3), "kPa\n")
cat("HMM duration range:", round(min_duration, 2),
    "-", round(max_duration, 2), "months\n")
cat("Highest 2% copula enhancement:",
    best_compound$province,
    round(best_compound$enh, 3), "\n")

cat("\nPlease inspect README.md before pushing it to GitHub.\n")
