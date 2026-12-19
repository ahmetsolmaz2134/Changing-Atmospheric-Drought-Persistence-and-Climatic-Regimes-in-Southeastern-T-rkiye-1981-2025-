
# ================================================================
# COMPREHENSIVE ACADEMIC README GENERATOR
# Project:
# Changing Atmospheric Drought Persistence and Climatic Regimes
# in Southeastern Türkiye (1981–2025)
#
# Researcher: Ahmet Solmaz
# Data: NASA POWER
# Language: English
# ================================================================

# ------------------------------------------------
# 1. WORKING DIRECTORY
# ------------------------------------------------

cat("\n============================================\n")
cat("ACADEMIC README GENERATOR\n")
cat("============================================\n")

cat("\nCurrent working directory:\n")
print(getwd())

# Set your working directory to the GitHub repository root
# Example:
# setwd("C:/Users/oem/OneDrive/Belgeler/YourRepository")

# ------------------------------------------------
# 2. FIND ALL FIGURES AND CSV FILES
# ------------------------------------------------

figures <- list.files(
  path = ".",
  pattern = "\\.png$",
  ignore.case = TRUE,
  full.names = FALSE
)

csv_files <- list.files(
  path = ".",
  pattern = "\\.csv$",
  ignore.case = TRUE,
  full.names = FALSE
)

figures <- sort(figures)
csv_files <- sort(csv_files)

cat("\nPNG files found:", length(figures), "\n")
cat("CSV files found:", length(csv_files), "\n")

if (length(figures) == 0) {
  stop("No PNG files found. Check your repository directory.")
}

# ------------------------------------------------
# 3. MARKDOWN TABLE FUNCTION
# ------------------------------------------------

escape_markdown <- function(x) {
  x <- as.character(x)
  x[is.na(x)] <- "NA"
  x <- gsub("\\|", "\\\\|", x)
  x <- gsub("\r|\n", " ", x)
  x
}

make_markdown_table <- function(data) {

  if (is.null(data) || nrow(data) == 0 || ncol(data) == 0) {
    return("No numerical records available.")
  }

  data <- as.data.frame(data, check.names = FALSE)

  header <- paste0(
    "| ",
    paste(escape_markdown(names(data)), collapse = " | "),
    " |"
  )

  separator <- paste0(
    "| ",
    paste(rep("---", ncol(data)), collapse = " | "),
    " |"
  )

  rows <- apply(data, 1, function(r) {
    paste0(
      "| ",
      paste(escape_markdown(r), collapse = " | "),
      " |"
    )
  })

  paste(c(header, separator, rows), collapse = "\n")
}

# ------------------------------------------------
# 4. FIGURE GROUPS
# ------------------------------------------------

figure_groups <- list(

  "SPI and Meteorological Drought Analysis" =
    "^(01_|02_|03_SPI|04_Drought|05_)",

  "PET and Climatic Water Balance" =
    "^S3_",

  "Atmospheric Dryness and VPD" =
    "^(03_VPD|04_VPD|S4_)",

  "Trend Analysis and Temporal Persistence" =
    "^S5_",

  "Pettitt Change-Point Analysis" =
    "^S6_",

  "Wavelet Analysis and Multi-Scale Variability" =
    "^S7_",

  "Hidden Markov Models and Climatic Regimes" =
    "^(06_|07_|S8_)",

  "Copula and Compound Extreme Events" =
    "^(08_|09_|S9_)",

  "Transfer Entropy and Information Flow" =
    "^S10_",

  "Integrated Hydroclimatic Assessment" =
    "^(10_|12\\.png$)"
)

# ------------------------------------------------
# 5. SCIENTIFIC FIGURE GALLERY
# ------------------------------------------------

figure_section <- c(
  "# 5. Complete Graphical Results",
  "",
  "This section presents the complete collection of graphical outputs",
  "generated during the research.",
  "",
  "All figures are displayed directly from the repository files.",
  ""
)

used_figures <- character(0)

for (group_name in names(figure_groups)) {

  selected <- figures[
    grepl(
      figure_groups[[group_name]],
      figures,
      ignore.case = TRUE
    )
  ]

  if (length(selected) > 0) {

    figure_section <- c(
      figure_section,
      paste0("## ", group_name),
      ""
    )

    for (f in selected) {

      figure_title <- tools::file_path_sans_ext(f)

      figure_section <- c(
        figure_section,
        paste0("### ", figure_title),
        "",
        paste0("![", figure_title, "](./", f, ")"),
        ""
      )
    }

    used_figures <- c(used_figures, selected)
  }
}

# Add any remaining PNG files
remaining_figures <- setdiff(figures, used_figures)

if (length(remaining_figures) > 0) {

  figure_section <- c(
    figure_section,
    "## Additional Graphical Outputs",
    ""
  )

  for (f in remaining_figures) {

    figure_section <- c(
      figure_section,
      paste0("### ", tools::file_path_sans_ext(f)),
      "",
      paste0("![", f, "](./", f, ")"),
      ""
    )
  }
}

# ------------------------------------------------
# 6. READ NUMERICAL CSV RESULTS
# ------------------------------------------------

numerical_section <- c(
  "# 6. Numerical Results and Statistical Summaries",
  "",
  "The following tables are generated automatically from the CSV",
  "files stored in this repository. Values are taken from the",
  "available analytical outputs rather than manually reconstructed.",
  ""
)

read_csv_safely <- function(file) {

  result <- tryCatch(
    read.csv(
      file,
      stringsAsFactors = FALSE,
      check.names = FALSE,
      fileEncoding = "UTF-8-BOM"
    ),
    error = function(e) {
      tryCatch(
        read.csv(
          file,
          stringsAsFactors = FALSE,
          check.names = FALSE
        ),
        error = function(e2) NULL
      )
    }
  )

  result
}

for (f in csv_files) {

  dat <- read_csv_safely(f)

  numerical_section <- c(
    numerical_section,
    paste0("## ", tools::file_path_sans_ext(f)),
    "",
    paste0(
      "**Source file:** [",
      f,
      "](./",
      f,
      ")"
    ),
    ""
  )

  if (is.null(dat) || nrow(dat) == 0) {

    numerical_section <- c(
      numerical_section,
      "The file could not be read or contains no records.",
      ""
    )

    next
  }

  # Prevent excessively long README tables
  max_rows <- 60

  displayed <- dat

  if (nrow(dat) > max_rows) {
    displayed <- dat[seq_len(max_rows), , drop = FALSE]
  }

  numerical_section <- c(
    numerical_section,
    make_markdown_table(displayed),
    ""
  )

  if (nrow(dat) > max_rows) {

    numerical_section <- c(
      numerical_section,
      paste0(
        "The table displays the first ",
        max_rows,
        " rows. The complete dataset is available in the linked CSV file."
      ),
      ""
    )
  }

  numerical_section <- c(
    numerical_section,
    ""
  )
}

# ------------------------------------------------
# 7. RESEARCH OVERVIEW
# ------------------------------------------------

overview <- c(

"# Changing Atmospheric Drought Persistence and Climatic Regimes in Southeastern Türkiye (1981–2025)",

"<p align=\"center\">",
"<img src=\"https://img.shields.io/badge/Research-Regional_Climatology-blue?style=for-the-badge\"/>",
"<img src=\"https://img.shields.io/badge/Data-NASA_POWER-orange?style=for-the-badge\"/>",
"<img src=\"https://img.shields.io/badge/Analysis-R-276DC3?style=for-the-badge\"/>",
"<img src=\"https://img.shields.io/badge/Period-1981--2025-green?style=for-the-badge\"/>",
"</p>",

"",

"## 1. Research Background and Scientific Motivation",

"Atmospheric drought is a multidimensional hydroclimatic phenomenon",
"associated with precipitation variability, atmospheric evaporative",
"demand, moisture availability, and the persistence of dry conditions.",

"Conventional precipitation-based drought indicators provide valuable",
"information about meteorological drought. However, they may not fully",
"represent changes in atmospheric moisture demand and the temporal",
"structure of hydroclimatic extremes.",

"In a warming climate, increasing atmospheric moisture demand may",
"modify the relationship between precipitation deficits and drought",
"conditions. Consequently, an assessment based exclusively on",
"precipitation-based indicators may provide an incomplete understanding",
"of regional atmospheric drought dynamics.",

"This research was designed to investigate these interconnected",
"processes across Southeastern Türkiye during 1981–2025.",

"The study combines conventional drought indices with atmospheric",
"dryness indicators, non-parametric trend analysis, change-point",
"detection, wavelet analysis, Hidden Markov Models, copula methods,",
"and information-theoretic approaches.",

"",

"## 2. Why Was This Research Conducted?",

"The principal motivation is to examine whether atmospheric drought",
"has changed not only in magnitude but also in its temporal persistence,",
"statistical structure, and interactions with other hydroclimatic",
"variables.",

"Five scientific gaps motivate the research:",

"1. Precipitation-based drought indicators do not independently",
"   represent atmospheric evaporative demand.",

"2. Long-term trends do not fully describe the persistence and",
"   duration of drought events.",

"3. Conventional trend tests cannot independently identify all",
"   structural changes in hydroclimatic time series.",

"4. Linear correlation may be insufficient for describing nonlinear",
"   dependence and joint extreme-event probabilities.",

"5. Conventional statistical methods do not fully characterize",
"   latent climatic regimes or directional information transfer.",

"Therefore, this research adopts an integrated statistical framework",
"to investigate the temporal dynamics and structural complexity of",
"atmospheric drought.",

"",

"## 3. Research Objectives and Questions",

"The main objective is to investigate changing atmospheric drought",
"characteristics, persistence, and climatic regimes across nine",
"provinces in Southeastern Türkiye.",

"Specific research questions include:",

"- Have atmospheric dryness indicators exhibited significant",
"  long-term changes between 1981 and 2025?",

"- Do SPI and SPEI reveal similar or different drought trends?",

"- Have significant hydroclimatic change points occurred, and",
"  do their timing and magnitude vary between provinces?",

"- Do precipitation, drought indices, and VPD exhibit variability",
"  at different temporal scales?",

"- Can latent climatic regimes be identified through Hidden",
"  Markov Models?",

"- How persistent are the identified climatic states?",

"- Do atmospheric dryness and drought indicators exhibit nonlinear",
"  dependence and compound extreme-event behavior?",

"- Is there directional information transfer between precipitation,",
"  atmospheric dryness, and drought indicators?",

"",

"## 4. Study Area and Data",

"The study covers nine provinces in Southeastern Türkiye:",

"Adıyaman, Batman, Diyarbakır, Gaziantep, Kilis, Mardin, Siirt,",
"Şırnak, and Şanlıurfa.",

"| Parameter | Description |",
"|---|---|",
"| Study period | 1981–2025 |",
"| Study region | Southeastern Türkiye |",
"| Number of provinces | 9 |",
"| Data source | NASA POWER |",
"| Input temporal resolution | Daily |",
"| Analytical temporal resolution | Monthly |",
"| Statistical environment | R |",

"### NASA POWER Variables",

"| Variable | Parameter |",
"|---|---|",
"| Mean air temperature | T2M |",
"| Maximum air temperature | T2M_MAX |",
"| Minimum air temperature | T2M_MIN |",
"| Precipitation | PRECTOTCORR |",
"| Relative humidity | RH2M |",
"| Wind speed | WS2M |",

"Potential evapotranspiration was estimated using the",
"Hargreaves–Samani approach.",

"NASA POWER provides gridded meteorological estimates. These data",
"should not be interpreted as direct conventional weather-station",
"measurements.",

"",

"## 5. Methodological Framework",

"### 5.1. Meteorological Drought",

"- SPI-3, SPI-6, and SPI-12",
"- SPEI-3, SPEI-6, and SPEI-12",
"- Drought frequency, duration, and severity",
"- SPI–SPEI correlation and comparison",
"- Potential evapotranspiration",
"- Climatic water balance",

"SPI characterizes standardized precipitation anomalies, whereas",
"SPEI incorporates precipitation and potential evapotranspiration.",
"Their comparison helps evaluate the contribution of atmospheric",
"water demand to drought characterization.",

"### 5.2. Atmospheric Dryness",

"- Vapor Pressure Deficit (VPD)",
"- Monthly and seasonal VPD variability",
"- Deseasonalized VPD anomalies",
"- High-VPD event frequency and duration",
"- Monthly VPD climatology",

"VPD is used to investigate atmospheric moisture demand. It is",
"not, by itself, a direct measurement of soil moisture or agricultural",
"water stress.",

"### 5.3. Trend and Persistence Analysis",

"- Mann–Kendall trend test",
"- Modified Mann–Kendall assessment",
"- Sen's slope estimator",
"- Lag-1 autocorrelation",
"- Drought event duration and severity",

"Trend analysis evaluates the direction and magnitude of temporal",
"changes. Persistence analysis examines temporal dependence and",
"the duration of dry conditions.",

"### 5.4. Change-Point Detection",

"- Pettitt change-point test",
"- Estimated change years",
"- Pre-change and post-change comparisons",
"- Provincial differences in structural shifts",

"### 5.5. Wavelet Analysis",

"- Continuous Wavelet Transform",
"- Wavelet Power Spectrum",
"- Global Wavelet Spectrum",
"- Multi-scale temporal variability",

"Wavelet methods are used to investigate the temporal evolution",
"of variability across different periodic scales.",

"### 5.6. Hidden Markov Models",

"- Two-state, three-state, and four-state specifications",
"- AIC and BIC comparison",
"- Latent climatic state classification",
"- State transition probabilities",
"- Expected state duration",

"HMMs provide a probabilistic framework for investigating latent",
"climatic states and transitions between them.",

"### 5.7. Copula Analysis",

"- Dependence structure assessment",
"- Copula family comparison",
"- Tail dependence",
"- Joint extreme-event probabilities",
"- Compound atmospheric dryness and drought conditions",

"### 5.8. Transfer Entropy",

"- Precipitation → VPD",
"- VPD → Drought",
"- Directional information transfer",
"- Provincial comparison",

"Transfer Entropy is interpreted as directional information transfer,",
"not as definitive evidence of physical causation.",

""
)

# ------------------------------------------------
# 8. SCIENTIFIC FINDINGS AND INTERPRETATION
# ------------------------------------------------

interpretation <- c(

"# 7. Principal Findings and Scientific Interpretation",

"## 7.1. SPI and SPEI: Different Dimensions of Drought",

"The comparison of SPI and SPEI indicates that precipitation-based",
"and climatic water-balance-based drought indicators share important",
"common variability, while potentially representing different",
"hydroclimatic responses.",

"The reported SPI-12 and SPEI-12 correlation coefficients range",
"approximately from 0.915 to 0.950 across the study provinces.",

"Despite this strong association, their long-term trend results",
"are not identical. Three provinces exhibit statistically significant",
"positive SPI-12 trends, whereas no statistically significant",
"SPEI-12 trends were identified in the preliminary results.",

"This difference highlights the importance of evaluating both",
"precipitation anomalies and atmospheric water demand.",

"A positive SPI trend should not automatically be interpreted",
"as increasing drought severity. Its direction must be understood",
"as a shift toward relatively more positive standardized",
"precipitation conditions.",

"",

"## 7.2. VPD: Increasing Atmospheric Dryness",

"Positive and statistically significant VPD trends were identified",
"in eight of the nine provinces.",

"Şanlıurfa exhibited the highest reported mean VPD, approximately",
"2.05 kPa.",

"These results suggest a widespread increase in atmospheric",
"moisture demand across the study region.",

"The spatial consistency of the positive VPD trends is an important",
"finding because it indicates that atmospheric dryness may be",
"changing even where precipitation-based drought trends are",
"not statistically significant.",

"However, VPD trends should not be interpreted as direct evidence",
"of soil moisture depletion without independent soil moisture",
"or land-surface validation.",

"",

"## 7.3. Trend Analysis and Temporal Persistence",

"The trend results demonstrate that hydroclimatic indicators",
"do not exhibit identical temporal behavior.",

"The positive VPD trends contrast with the more limited",
"statistically significant SPI-12 trends.",

"Lag-1 autocorrelation provides information about temporal",
"dependence between consecutive observations. Drought event",
"duration and severity provide complementary information about",
"the persistence of dry episodes.",

"Persistence should be evaluated through event definitions,",
"consecutive dry months, event duration, and transition behavior,",
"rather than inferred from trend significance alone.",

"",

"## 7.4. Pettitt Analysis: Spatially Heterogeneous Change Points",

"The preliminary Pettitt results indicate significant VPD",
"change points in five provinces and significant PET change",
"points in five provinces.",

"Significant precipitation change points were identified in",
"Siirt and Şırnak.",

"For SPI-12, significant change points were identified in",
"Batman, Siirt, and Şırnak.",

"For SPEI-12, a significant change point was identified",
"in Siirt.",

"These results suggest that hydroclimatic structural changes",
"are spatially heterogeneous rather than occurring uniformly",
"across Southeastern Türkiye.",

"A Pettitt change point indicates a statistical shift in the",
"series distribution; it does not independently establish",
"the physical cause of that shift.",

"",

"## 7.5. Wavelet Analysis: Multi-Scale Variability",

"The wavelet results provide a framework for investigating",
"the temporal and scale-dependent structure of precipitation,",
"SPI, SPEI, and VPD.",

"Interpretation should focus on statistically significant",
"power regions, dominant periodic scales, temporal continuity,",
"and the Cone of Influence.",

"Apparent high-power regions should not be described as",
"significant periodicities unless the relevant significance",
"assessment supports that interpretation.",

"",

"## 7.6. Hidden Markov Models: Climatic Regimes",

"Among the tested model specifications, the four-state model",
"produced lower AIC and BIC values than the two-state and",
"three-state alternatives in all nine provinces.",

"Estimated state durations range approximately from",
"1.15 to 3.71 months.",

"These results suggest that the temporal structure of latent",
"climatic conditions may differ between provinces.",

"Nevertheless, the four-state specification should not be",
"considered definitively superior solely because it has",
"lower information criteria.",

"Model stability, state separation, sensitivity to initial",
"conditions, uncertainty, and physical interpretability",
"should also be evaluated.",

"",

"## 7.7. Copula Analysis: Compound Extreme Events",

"The preliminary copula results identify Kilis as the province",
"with the strongest reported compound-event enhancement.",

"At the 2% tail threshold, the estimated enhancement coefficient",
"is approximately 5.49.",

"This suggests that the dependence structure between the",
"investigated variables may substantially affect the probability",
"of joint extreme conditions.",

"The coefficient must be interpreted according to its exact",
"definition, reference probability, selected copula family,",
"and uncertainty interval.",

"It should not automatically be interpreted as an observed",
"5.49-fold increase in the number of real-world events.",

"",

"## 7.8. Transfer Entropy: Directional Information Transfer",

"Significant precipitation-to-VPD information transfer was",
"identified in Gaziantep, Kilis, and Şanlıurfa.",

"A significant VPD-to-drought information-transfer pathway",
"was identified only in Kilis.",

"These findings suggest that directional information-transfer",
"structures differ between provinces.",

"Transfer Entropy identifies directional statistical information",
"transfer under the specified model and assumptions. It does",
"not independently demonstrate physical causation.",

"",

"## 7.9. Integrated Interpretation",

"Taken together, the preliminary findings indicate that",
"atmospheric dryness, precipitation-based drought, and",
"climatic water-balance indicators exhibit different",
"temporal characteristics across Southeastern Türkiye.",

"The widespread positive VPD trends, spatially heterogeneous",
"change points, latent climatic regimes, and compound-event",
"dependence provide complementary perspectives on regional",
"hydroclimatic variability.",

"The integrated interpretation emphasizes that atmospheric",
"drought should be investigated through multiple indicators",
"and statistical approaches rather than a single drought index.",

""
)

# ------------------------------------------------
# 9. LIMITATIONS AND SCIENTIFIC ROBUSTNESS
# ------------------------------------------------

limitations <- c(

"# 8. Limitations and Methodological Considerations",

"Several limitations should be considered when interpreting",
"the findings.",

"1. NASA POWER is a gridded meteorological product. Independent",
"   station-based validation is recommended where observations",
"   are available.",

"2. Potential evapotranspiration estimated using Hargreaves–Samani",
"   is an approximation and may differ from estimates obtained",
"   using more comprehensive meteorological inputs.",

"3. Autocorrelation and seasonality may influence the significance",
"   of trend and dependence analyses.",

"4. Wavelet results require careful consideration of significance",
"   testing and edge effects.",

"5. HMM model selection should consider stability and physical",
"   interpretability in addition to AIC and BIC.",

"6. Copula estimates should be accompanied by uncertainty",
"   assessment and sensitivity to the selected dependence model.",

"7. Transfer Entropy results should not be interpreted as",
"   definitive causal relationships.",

"8. Multiple statistical tests may increase the probability",
"   of false-positive findings. Where appropriate, multiple",
"   testing procedures should be considered.",

"",

"## 9. Research Contributions",

"The research provides an integrated regional climatological",
"framework through:",

"- A nine-province assessment of atmospheric dryness and drought.",
"- A combined analysis of SPI, SPEI, and VPD.",
"- Non-parametric trend and change-point assessment.",
"- Multi-scale analysis of hydroclimatic variability.",
"- Probabilistic identification of latent climatic regimes.",
"- Evaluation of temporal regime persistence.",
"- Copula-based compound extreme-event analysis.",
"- Information-theoretic assessment of directional interactions.",
"- Reproducible statistical workflows developed in R.",

"",

"## 10. Reproducibility and Data Availability",

"All graphical outputs and available numerical summaries are",
"provided in this repository.",

"The PNG figures are embedded directly in this README.",
"CSV files are linked and their numerical contents are",
"presented in the results section where readable.",

"All analyses were developed using the R statistical",
"computing environment and NASA POWER meteorological data.",

"",

"## 11. Researcher",

"**Ahmet Solmaz**",

"Geography | Climatology | Environmental Research",

"Research interests:",

"- Climate Variability and Change",
"- Atmospheric Drought",
"- Statistical Climatology",
"- Extreme Climate Events",
"- Hydroclimatic Variability",
"- Climatic Regime Analysis",
"- Environmental Geography",

"",

"**Data source:** NASA POWER",

"**Programming environment:** R",

"**Study period:** 1981–2025",

"**Study region:** Southeastern Türkiye",

"",

"*Research project prepared by Ahmet Solmaz.*",

"*Numerical findings presented in this README are preliminary analytical results and should be interpreted in conjunction with the corresponding statistical outputs, model diagnostics, and data limitations.*",

""
)

# ------------------------------------------------
# 10. BUILD COMPLETE README
# ------------------------------------------------

readme_content <- c(
  overview,
  figure_section,
  numerical_section,
  interpretation,
  limitations
)

writeLines(
  enc2utf8(readme_content),
  con = "README.md",
  useBytes = TRUE
)

# ------------------------------------------------
# 11. FINAL REPORT
# ------------------------------------------------

cat("\n============================================\n")
cat("README GENERATION COMPLETED\n")
cat("============================================\n")

cat("Total PNG figures:", length(figures), "\n")
cat("Total CSV files:", length(csv_files), "\n")
cat("Figure groups:", length(figure_groups), "\n")
cat("README file: README.md\n")

cat("\nPlease check the following:\n")
cat("1. All PNG files are in the repository root.\n")
cat("2. All CSV files are in the repository root.\n")
cat("3. The generated README.md is in the repository root.\n")
cat("4. Review the scientific interpretation before publication.\n")

cat("\nDONE!\n")
