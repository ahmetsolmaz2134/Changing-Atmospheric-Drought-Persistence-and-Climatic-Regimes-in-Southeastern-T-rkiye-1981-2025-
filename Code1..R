library(tidyverse)
library(lubridate)
library(nasapower)
library(openxlsx)

# -------------------------------------------------------------------------
# 1. Dokuz ilin NASA POWER verilerini indirme (1981-2025, gunluk)
# -------------------------------------------------------------------------
provinces_tbl <- tribble(
  ~province,    ~lat,    ~lon,
  "Adiyaman",   37.7648, 38.2786,
  "Batman",     37.8812, 41.1351,
  "Diyarbakir", 37.9144, 40.2306,
  "Gaziantep",  37.0662, 37.3833,
  "Kilis",      36.7184, 37.1212,
  "Mardin",     37.3212, 40.7245,
  "Sanliurfa",  37.1591, 38.7969,
  "Siirt",      37.9333, 41.9500,
  "Sirnak",     37.5164, 42.4611
)

vars_core <- c("T2M", "T2M_MAX", "T2M_MIN", "PRECTOTCORR", "RH2M", "WS2M")
date_start <- "1981-01-01"
date_end   <- "2025-12-31"

fetch_power_province <- function(prov, lat, lon) {
  message("Indiriliyor: ", prov)
  res <- get_power(
    community = "AG",
    lonlat = c(lon, lat),
    pars = vars_core,
    dates = c(date_start, date_end),
    temporal_api = "DAILY"
  )
  as_tibble(res) |>
    mutate(
      province = prov,
      lat_grid = lat,
      lon_grid = lon,
      date = as.Date(YYYYMMDD)
    ) |>
    select(province, lat_grid, lon_grid, date, all_of(vars_core))
}

dir.create("data/raw", recursive = TRUE, showWarnings = FALSE)
dir.create("data/processed", recursive = TRUE, showWarnings = FALSE)
dir.create("outputs/tables", recursive = TRUE, showWarnings = FALSE)

raw_daily <- pmap_dfr(
  list(provinces_tbl$province, provinces_tbl$lat, provinces_tbl$lon),
  fetch_power_province
)

saveRDS(raw_daily, "data/raw/se_anatolia_power_raw_daily_1981_2025.rds")

# -------------------------------------------------------------------------
# 2. Gunluk verileri kontrol etme ve eksik verileri inceleme
# -------------------------------------------------------------------------
expected_dates <- tibble(date = seq.Date(as.Date(date_start), as.Date(date_end), by = "day"))

daily_qc <- provinces_tbl |>
  select(province) |>
  crossing(expected_dates) |>
  left_join(raw_daily, by = c("province", "date")) |>
  mutate(
    across(all_of(vars_core), ~ ifelse(.x <= -900, NA_real_, .x))
  )

missing_summary_daily <- daily_qc |>
  pivot_longer(cols = all_of(vars_core), names_to = "variable", values_to = "value") |>
  group_by(province, variable) |>
  summarise(
    n_expected = n(),
    n_na = sum(is.na(value)),
    pct_na = round(100 * n_na / n_expected, 4),
    first_na = if (any(is.na(value))) min(date[is.na(value)]) else as.Date(NA),
    last_na  = if (any(is.na(value))) max(date[is.na(value)]) else as.Date(NA),
    .groups = "drop"
  )

print(missing_summary_daily, n = 60)

# -------------------------------------------------------------------------
# 4. Degiskenlerin birim ve tutarlilik kontrolleri (gunluk duzeyde)
# -------------------------------------------------------------------------
consistency_flags <- daily_qc |>
  mutate(
    flag_t_order   = !is.na(T2M_MIN) & !is.na(T2M_MAX) & (T2M_MIN > T2M_MAX),
    flag_tmean_rng = !is.na(T2M) & !is.na(T2M_MIN) & !is.na(T2M_MAX) &
      (T2M < T2M_MIN - 0.5 | T2M > T2M_MAX + 0.5),
    flag_prec_neg  = !is.na(PRECTOTCORR) & (PRECTOTCORR < 0),
    flag_rh_rng    = !is.na(RH2M) & (RH2M < 0 | RH2M > 100),
    flag_ws_neg    = !is.na(WS2M) & (WS2M < 0)
  )

consistency_report <- consistency_flags |>
  group_by(province) |>
  summarise(
    n_t_order_err   = sum(flag_t_order),
    n_tmean_rng_err = sum(flag_tmean_rng),
    n_prec_neg_err  = sum(flag_prec_neg),
    n_rh_rng_err    = sum(flag_rh_rng),
    n_ws_neg_err    = sum(flag_ws_neg),
    .groups = "drop"
  )

print(consistency_report)

# Fiziksel olarak imkansiz negatif yagis/ruzgar varsa NA yerine sinir kontrolu icin sakla
daily_clean <- consistency_flags |>
  mutate(
    PRECTOTCORR = ifelse(flag_prec_neg, NA_real_, PRECTOTCORR),
    WS2M        = ifelse(flag_ws_neg, NA_real_, WS2M),
    year  = year(date),
    month = month(date),
    ym    = floor_date(date, "month")
  )

saveRDS(daily_clean, "data/processed/se_anatolia_daily_qc_1981_2025.rds")

# -------------------------------------------------------------------------
# 3. Gunluk verileri aylik verilere donusturme
# -------------------------------------------------------------------------
monthly_df <- daily_clean |>
  group_by(province, year, month, ym) |>
  summarise(
    n_days_obs   = sum(!is.na(T2M)),
    n_days_month = n(),
    t2m_mean_c   = mean(T2M, na.rm = TRUE),
    tmax_mean_c  = mean(T2M_MAX, na.rm = TRUE),
    tmin_mean_c  = mean(T2M_MIN, na.rm = TRUE),
    tmax_abs_c   = max(T2M_MAX, na.rm = TRUE),
    tmin_abs_c   = min(T2M_MIN, na.rm = TRUE),
    prec_sum_mm  = ifelse(sum(!is.na(PRECTOTCORR)) == 0, NA_real_, sum(PRECTOTCORR, na.rm = TRUE)),
    rh2m_mean_pct = mean(RH2M, na.rm = TRUE),
    ws2m_mean_ms  = mean(WS2M, na.rm = TRUE),
    .groups = "drop"
  ) |>
  mutate(
    # Ay icinde eksik gun varsa toplami NA'ya cek (istege bagli kati kural)
    prec_sum_mm = ifelse(n_days_obs < n_days_month, NA_real_, prec_sum_mm)
  )

saveRDS(monthly_df, "data/processed/se_anatolia_monthly_1981_2025.rds")

# -------------------------------------------------------------------------
# 5. Tanimlayici istatistikleri hesaplama (il bazli gunluk ve aylik)
# -------------------------------------------------------------------------
desc_daily <- daily_clean |>
  pivot_longer(cols = all_of(vars_core), names_to = "variable", values_to = "value") |>
  group_by(province, variable) |>
  summarise(
    n_valid = sum(!is.na(value)),
    mean    = mean(value, na.rm = TRUE),
    sd      = sd(value, na.rm = TRUE),
    median  = median(value, na.rm = TRUE),
    iqr     = IQR(value, na.rm = TRUE),
    min     = min(value, na.rm = TRUE),
    p05     = quantile(value, 0.05, na.rm = TRUE),
    p95     = quantile(value, 0.95, na.rm = TRUE),
    max     = max(value, na.rm = TRUE),
    .groups = "drop"
  )

monthly_vars <- c(
  "t2m_mean_c", "tmax_mean_c", "tmin_mean_c",
  "prec_sum_mm", "rh2m_mean_pct", "ws2m_mean_ms"
)

desc_monthly <- monthly_df |>
  pivot_longer(cols = all_of(monthly_vars), names_to = "variable", values_to = "value") |>
  group_by(province, variable) |>
  summarise(
    n_valid = sum(!is.na(value)),
    mean    = mean(value, na.rm = TRUE),
    sd      = sd(value, na.rm = TRUE),
    median  = median(value, na.rm = TRUE),
    iqr     = IQR(value, na.rm = TRUE),
    min     = min(value, na.rm = TRUE),
    p05     = quantile(value, 0.05, na.rm = TRUE),
    p95     = quantile(value, 0.95, na.rm = TRUE),
    max     = max(value, na.rm = TRUE),
    .groups = "drop"
  )

write_csv(missing_summary_daily, "outputs/tables/stage1_daily_missing_summary.csv")
write_csv(consistency_report,    "outputs/tables/stage1_consistency_report.csv")
write_csv(desc_daily,            "outputs/tables/stage1_desc_daily_by_province.csv")
write_csv(desc_monthly,          "outputs/tables/stage1_desc_monthly_by_province.csv")

wb <- createWorkbook()
addWorksheet(wb, "missing_daily");       writeData(wb, "missing_daily", missing_summary_daily)
addWorksheet(wb, "consistency_report");  writeData(wb, "consistency_report", consistency_report)
addWorksheet(wb, "desc_daily");          writeData(wb, "desc_daily", desc_daily)
addWorksheet(wb, "desc_monthly");        writeData(wb, "desc_monthly", desc_monthly)
saveWorkbook(wb, "outputs/tables/stage1_qc_and_descriptive_stats.xlsx", overwrite = TRUE)