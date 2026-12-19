# ==============================================================================
# STAGE 4: ATMOSPHERIC ARIDITY & VAPOR PRESSURE DEFICIT (VPD) ANALYSIS
#          9 Provinces, Southeastern Anatolia (1981-2025)
#          Output: English, serif, 300 DPI PNGs + CSV summaries in C:/R_tmp_plots
# ==============================================================================

pkgs <- c("tidyverse", "nasapower", "lubridate", "scales", "forcats")
miss <- pkgs[!sapply(pkgs, requireNamespace, quietly = TRUE)]
if (length(miss) > 0) install.packages(miss)

library(tidyverse)
library(nasapower)
library(lubridate)
library(scales)
library(forcats)

out_dir <- "C:/R_tmp_plots"
dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)

prov_meta <- tibble(
  province = c(
    "Gaziantep", "Sanliurfa", "Kilis", "Adiyaman",
    "Mardin", "Diyarbakir", "Siirt", "Batman", "Sirnak"
  ),
  lat = c(37.0662, 37.1591, 36.7184, 37.7648, 37.3212, 37.9144, 37.9333, 37.8812, 37.5164),
  lon = c(37.3833, 38.7969, 37.1212, 38.2786, 40.7245, 40.2306, 41.9500, 41.1351, 42.4611)
)

norm_prov <- function(x) {
  x_ascii <- iconv(as.character(x), from = "", to = "ASCII//TRANSLIT", sub = "")
  x_clean <- gsub("[^A-Za-z]", "", tolower(x_ascii))
  dplyr::case_when(
    grepl("gaziantep", x_clean)        ~ "Gaziantep",
    grepl("sanliurfa|urfa", x_clean)   ~ "Sanliurfa",
    grepl("kilis", x_clean)            ~ "Kilis",
    grepl("adiyaman", x_clean)         ~ "Adiyaman",
    grepl("mardin", x_clean)           ~ "Mardin",
    grepl("diyarbak", x_clean)         ~ "Diyarbakir",
    grepl("siirt", x_clean)            ~ "Siirt",
    grepl("batman", x_clean)           ~ "Batman",
    grepl("sirnak", x_clean)           ~ "Sirnak",
    TRUE ~ as.character(x)
  )
}

# 1. NASA POWER'dan 9 il icin aylik T2M, T2M_MAX, T2M_MIN, RH2M cek
vpd_raw <- map_dfr(seq_len(nrow(prov_meta)), function(i) {
  Sys.sleep(0.35)
  p  <- prov_meta$province[i]
  lt <- prov_meta$lat[i]
  ln <- prov_meta$lon[i]
  
  raw <- get_power(
    community    = "ag",
    lonlat       = c(ln, lt),
    pars         = c("T2M", "T2M_MAX", "T2M_MIN", "RH2M"),
    dates        = c("1981", "2025"),
    temporal_api = "monthly"
  ) |> as_tibble()
  
  raw |>
    filter(PARAMETER %in% c("T2M", "T2M_MAX", "T2M_MIN", "RH2M")) |>
    pivot_longer(JAN:DEC, names_to = "mon_abb", values_to = "val") |>
    mutate(
      province = p,
      month    = match(mon_abb, toupper(month.abb)),
      ym       = as.Date(sprintf("%04d-%02d-01", YEAR, month))
    ) |>
    select(province, ym, YEAR, month, PARAMETER, val) |>
    pivot_wider(names_from = PARAMETER, values_from = val) |>
    mutate(
      tmean = as.numeric(T2M),
      tmax  = as.numeric(T2M_MAX),
      tmin  = as.numeric(T2M_MIN),
      rh    = pmin(pmax(as.numeric(RH2M), 1), 100)
    ) |>
    select(province, ym, year = YEAR, month, tmean, tmax, tmin, rh)
}) |>
  arrange(province, ym)

# 2. VPD (kPa) hesabi (Magnus-Tetens: es from Tmean & es_max/es_min mean, ea = es * RH/100)
vpd_df <- vpd_raw |>
  mutate(
    es_mean = 0.6108 * exp((17.27 * tmean) / (tmean + 237.3)),
    es_max  = 0.6108 * exp((17.27 * tmax)  / (tmax  + 237.3)),
    es_min  = 0.6108 * exp((17.27 * tmin)  / (tmin  + 237.3)),
    es_leaf = 0.5 * (es_max + es_min),
    ea      = es_mean * (rh / 100),
    vpd_kpa = pmax(es_leaf - ea, 0),
    season  = factor(
      case_when(
        month %in% c(12, 1, 2) ~ "DJF",
        month %in% c(3, 4, 5)  ~ "MAM",
        month %in% c(6, 7, 8)  ~ "JJA",
        TRUE                   ~ "SON"
      ),
      levels = c("DJF", "MAM", "JJA", "SON")
    )
  ) |>
  group_by(province, month) |>
  mutate(
    vpd_clim_m = mean(vpd_kpa, na.rm = TRUE),
    vpd_sd_m   = sd(vpd_kpa, na.rm = TRUE),
    vpd_anom   = vpd_kpa - vpd_clim_m,
    vpd_z      = if_else(vpd_sd_m > 0, (vpd_kpa - vpd_clim_m) / vpd_sd_m, 0),
    p90_thr    = quantile(vpd_kpa, probs = 0.90, na.rm = TRUE)
  ) |>
  ungroup() |>
  group_by(province) |>
  arrange(ym, .by_group = TRUE) |>
  mutate(
    high_vpd = vpd_kpa > p90_thr,
    spell_id = cumsum(high_vpd & !lag(high_vpd, default = FALSE))
  ) |>
  ungroup() |>
  mutate(province = factor(province, levels = prov_meta$province))

# 3. Yuksek VPD olaylari: Siklik, Sure ve Siddet Ozeti
event_spells <- vpd_df |>
  filter(high_vpd) |>
  group_by(province, spell_id) |>
  summarise(
    start_ym = min(ym),
    end_ym   = max(ym),
    duration_months = n(),
    peak_vpd = max(vpd_kpa, na.rm = TRUE),
    cum_excess_kpa = sum(pmax(vpd_kpa - p90_thr, 0), na.rm = TRUE),
    .groups = "drop"
  )

vpd_summary <- vpd_df |>
  group_by(province) |>
  summarise(
    mean_vpd_kpa    = mean(vpd_kpa, na.rm = TRUE),
    p90_threshold   = first(p90_thr),
    high_vpd_months = sum(high_vpd, na.rm = TRUE),
    high_vpd_pct    = 100 * mean(high_vpd, na.rm = TRUE),
    .groups = "drop"
  ) |>
  left_join(
    event_spells |>
      group_by(province) |>
      summarise(
        n_events      = n(),
        mean_duration = mean(duration_months, na.rm = TRUE),
        max_duration  = max(duration_months, na.rm = TRUE),
        mean_peak_kpa = mean(peak_vpd, na.rm = TRUE),
        .groups = "drop"
      ),
    by = "province"
  ) |>
  mutate(across(c(n_events, mean_duration, max_duration, mean_peak_kpa), ~ replace_na(., 0)))

# 4. Kayit ve Akademik Tema
save_pub <- function(p, fname, w = 12, h = 8.2) {
  fpath <- file.path(out_dir, fname)
  if (requireNamespace("ragg", quietly = TRUE)) {
    ggsave(fpath, plot = p, width = w, height = h, dpi = 300, device = ragg::agg_png, bg = "white")
  } else {
    dev_use <- if (capabilities("cairo")) "cairo_png" else "png"
    ggsave(fpath, plot = p, width = w, height = h, dpi = 300, device = dev_use, bg = "white")
  }
  fpath
}

theme_pub <- theme_bw(base_size = 10.5, base_family = "serif") +
  theme(
    panel.grid.minor    = element_blank(),
    strip.background    = element_rect(fill = "#F0F2F5", color = "grey45"),
    strip.text          = element_text(face = "bold", size = 9.5),
    plot.title          = element_text(face = "bold", size = 12.5),
    plot.subtitle       = element_text(size = 9, color = "grey30"),
    plot.title.position = "plot",
    legend.position     = "bottom"
  )

# Fig S4_01: Monthly VPD Time Series & P90 Threshold
p_vpd_ts <- ggplot(vpd_df, aes(x = ym, y = vpd_kpa)) +
  geom_line(color = "#8C510A", linewidth = 0.35) +
  geom_line(aes(y = p90_thr), color = "#67001F", linetype = "dashed", linewidth = 0.45) +
  facet_wrap(~ province, ncol = 3) +
  labs(
    title = "Monthly Vapor Pressure Deficit (VPD) Trajectories (1981-2025)",
    subtitle = "Southeastern Anatolia (9 provinces); dashed line indicates province-specific 90th percentile (P90) threshold",
    x = "Year", y = "VPD (kPa)"
  ) +
  theme_pub

# Fig S4_02: Deseasonalized VPD Anomalies
p_vpd_anom <- ggplot(vpd_df, aes(x = ym, y = vpd_anom)) +
  geom_hline(yintercept = 0, color = "grey35", linewidth = 0.4) +
  geom_ribbon(aes(ymin = pmax(vpd_anom, 0), ymax = 0), fill = "#B2182B", alpha = 0.55) +
  geom_ribbon(aes(ymin = 0, ymax = pmin(vpd_anom, 0)), fill = "#2166AC", alpha = 0.40) +
  geom_line(color = "grey15", linewidth = 0.2) +
  facet_wrap(~ province, ncol = 3) +
  labs(
    title = "Deseasonalized Monthly VPD Anomalies Across Southeastern Anatolia (1981-2025)",
    subtitle = "Red indicates elevated atmospheric aridity above monthly climatology; blue indicates moist anomalies",
    x = "Year", y = "VPD Anomaly (kPa)"
  ) +
  theme_pub

# Fig S4_03: Annual Mean VPD Heatmap
ann_vpd <- vpd_df |>
  group_by(province, year) |>
  summarise(mean_vpd = mean(vpd_kpa, na.rm = TRUE), mean_anom = mean(vpd_anom, na.rm = TRUE), .groups = "drop")

p_vpd_heat <- ggplot(ann_vpd, aes(x = year, y = fct_rev(province), fill = mean_anom)) +
  geom_tile(color = "white", linewidth = 0.2) +
  scale_fill_gradient2(low = "#2166AC", mid = "#F7F7F7", high = "#B2182B", midpoint = 0, name = "Mean VPD Anomaly (kPa)") +
  scale_x_continuous(breaks = seq(1985, 2025, 5), expand = c(0, 0)) +
  labs(
    title = "Annual Mean VPD Anomaly Heatmap (1981-2025)",
    subtitle = "Warming-induced atmospheric dryness intensification across the 9 provinces",
    x = "Year", y = NULL
  ) +
  theme_pub +
  theme(panel.grid = element_blank(), legend.key.width = unit(1.8, "cm"))

# Fig S4_04: High-VPD Event Frequency & Duration Metrics
metrics_vpd_long <- vpd_summary |>
  select(province, high_vpd_pct, n_events, mean_duration, max_duration) |>
  pivot_longer(-province, names_to = "metric", values_to = "value") |>
  mutate(
    metric = recode(metric,
                    high_vpd_pct  = "A. High-VPD Frequency (% of months > P90)",
                    n_events      = "B. Number of High-VPD Spells",
                    mean_duration = "C. Mean Spell Duration (months)",
                    max_duration  = "D. Maximum Spell Duration (months)"
    )
  )

p_vpd_metrics <- ggplot(metrics_vpd_long, aes(x = province, y = value, fill = province)) +
  geom_col(show.legend = FALSE, width = 0.68, fill = "#8C510A", alpha = 0.88) +
  facet_wrap(~ metric, ncol = 2, scales = "free_y") +
  labs(
    title = "High-VPD Event Frequency and Duration Characteristics (1981-2025)",
    subtitle = "Spells defined as consecutive months exceeding province-specific P90 VPD threshold",
    x = NULL, y = NULL
  ) +
  theme_pub +
  theme(axis.text.x = element_text(angle = 28, hjust = 1))

# Fig S4_05: Seasonal VPD Regime (Box/Distribution across DJF, MAM, JJA, SON)
p_vpd_season <- ggplot(vpd_df, aes(x = season, y = vpd_kpa, fill = season)) +
  geom_boxplot(outlier.size = 0.6, outlier.alpha = 0.45, linewidth = 0.35) +
  facet_wrap(~ province, ncol = 3) +
  scale_fill_manual(values = c("DJF" = "#4393C3", "MAM" = "#74C476", "JJA" = "#D73027", "SON" = "#FDAE61"), guide = "none") +
  labs(
    title = "Seasonal Distribution of Vapor Pressure Deficit (1981-2025)",
    subtitle = "DJF: Winter, MAM: Spring, JJA: Summer, SON: Autumn",
    x = "Season", y = "VPD (kPa)"
  ) +
  theme_pub

# Fig S4_06: Monthly Climatological Cycle with Interannual Spread
clim_cycle <- vpd_df |>
  group_by(province, month) |>
  summarise(
    q25 = quantile(vpd_kpa, 0.25, na.rm = TRUE),
    med = median(vpd_kpa, na.rm = TRUE),
    q75 = quantile(vpd_kpa, 0.75, na.rm = TRUE),
    .groups = "drop"
  )

p_vpd_cycle <- ggplot(clim_cycle, aes(x = month)) +
  geom_ribbon(aes(ymin = q25, ymax = q75), fill = "#D95F02", alpha = 0.28) +
  geom_line(aes(y = med), color = "#7F2704", linewidth = 0.85) +
  facet_wrap(~ province, ncol = 3) +
  scale_x_continuous(breaks = 1:12, labels = month.abb) +
  labs(
    title = "Annual Climatological Cycle of VPD (Median and IQR, 1981-2025)",
    subtitle = "Shaded band represents 25th-75th percentile interannual variability",
    x = "Month", y = "VPD (kPa)"
  ) +
  theme_pub +
  theme(axis.text.x = element_text(size = 7.5))

s4_files <- c(
  save_pub(p_vpd_ts,      "S4_01_Monthly_VPD_Trajectories.png",   12,   8.2),
  save_pub(p_vpd_anom,    "S4_02_VPD_Anomalies_Deseasonalized.png", 12,   8.2),
  save_pub(p_vpd_heat,    "S4_03_Annual_VPD_Anomaly_Heatmap.png", 11.5, 5.5),
  save_pub(p_vpd_metrics, "S4_04_High_VPD_Frequency_Duration.png",  11.5, 7.8),
  save_pub(p_vpd_season,  "S4_05_Seasonal_VPD_Distribution.png",    12,   8.2),
  save_pub(p_vpd_cycle,   "S4_06_Monthly_VPD_Climatology_IQR.png",  12,   8.2)
)

write_csv(vpd_summary, file.path(out_dir, "S4_VPD_Summary_9provinces.csv"))
write_csv(event_spells, file.path(out_dir, "S4_High_VPD_Spells.csv"))

print(vpd_summary)
print(s4_files)
shell.exec(normalizePath(out_dir))