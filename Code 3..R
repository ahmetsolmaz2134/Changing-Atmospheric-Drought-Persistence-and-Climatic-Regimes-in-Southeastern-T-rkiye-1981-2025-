library(tidyverse)
library(lubridate)

# =========================================================================
# ASAMA 1 ??? VERI KONTROL VE DOGRULAMA BETIGI
# =========================================================================
expected_provinces <- c(
  "Adiyaman", "Batman", "Diyarbakir", "Gaziantep", "Kilis",
  "Mardin", "Sanliurfa", "Siirt", "Sirnak"
)
vars_core <- c("T2M", "T2M_MAX", "T2M_MIN", "PRECTOTCORR", "RH2M", "WS2M")

raw_path <- "data/raw/se_anatolia_power_raw_daily_1981_2025.rds"
qc_path  <- "data/processed/se_anatolia_daily_qc_1981_2025.rds"
mon_path <- "data/processed/se_anatolia_monthly_1981_2025.rds"
xlsx_path <- "outputs/tables/stage1_qc_and_descriptive_stats.xlsx"

# 1. Dosya varligi ve boyut
file_report <- tibble(
  file = c(raw_path, qc_path, mon_path, xlsx_path)
) |>
  mutate(
    exists  = file.exists(file),
    size_mb = ifelse(exists, round(file.size(file) / 1024^2, 2), NA_real_)
  )
cat("\n=== 1. DOSYA KONTROLU ===\n")
print(file_report)

stopifnot(all(file_report$exists))

raw_daily <- readRDS(raw_path)
daily_qc  <- readRDS(qc_path)
monthly   <- readRDS(mon_path)

# 2. Il kapsamasi ve tarih araligi
cat("\n=== 2. IL VE TARIH KAPSAMA ===\n")
cov_report <- raw_daily |>
  group_by(province) |>
  summarise(
    n_rows     = n(),
    min_date   = min(date, na.rm = TRUE),
    max_date   = max(date, na.rm = TRUE),
    dup_dates  = sum(duplicated(date)),
    .groups    = "drop"
  )
print(cov_report)

missing_provs <- setdiff(expected_provinces, unique(raw_daily$province))
if (length(missing_provs) > 0) {
  warning("Eksik iller: ", paste(missing_provs, collapse = ", "))
}

# 3. Eksik deger (-999 / NA) oranlari
cat("\n=== 3. EKSIK DEGER OZETI (EN YUKSEK 15) ===\n")
na_report <- daily_qc |>
  pivot_longer(cols = all_of(vars_core), names_to = "var", values_to = "val") |>
  group_by(province, var) |>
  summarise(
    n_na   = sum(is.na(val)),
    pct_na = round(100 * n_na / n(), 4),
    .groups = "drop"
  ) |>
  arrange(desc(pct_na), province, var)
print(head(na_report, 15))

# 4. Fiziksel tutarlilik ve bayrak sayilari
cat("\n=== 4. FIZIKSEL TUTARLILIK BAYRAKLARI ===\n")
flag_cols <- intersect(
  c("flag_t_order", "flag_tmean_rng", "flag_prec_neg", "flag_rh_rng", "flag_ws_neg"),
  names(daily_qc)
)
if (length(flag_cols) > 0) {
  flag_report <- daily_qc |>
    group_by(province) |>
    summarise(across(all_of(flag_cols), ~ sum(.x, na.rm = TRUE)), .groups = "drop")
  print(flag_report)
}

# 5. Aylik seri tamligi ve yillik gradyan (1981-2025)
cat("\n=== 5. AYLIK TAMAMLIK VE YILLIK GRADYAN ===\n")
grad_report <- monthly |>
  group_by(province) |>
  summarise(
    n_months       = n(),
    na_prec_months = sum(is.na(prec_sum_mm)),
    mean_t2m_c     = round(mean(t2m_mean_c, na.rm = TRUE), 2),
    mean_rh_pct    = round(mean(rh2m_mean_pct, na.rm = TRUE), 1),
    mean_ws_ms     = round(mean(ws2m_mean_ms, na.rm = TRUE), 2),
    annual_pre_mm  = round(mean(prec_sum_mm, na.rm = TRUE) * 12, 1),
    .groups        = "drop"
  ) |>
  arrange(annual_pre_mm)
print(grad_report)

# 6. Otomatik gecme/kalma ozeti
pass_cal <- all(cov_report$min_date == as.Date("1981-01-01")) &&
  all(cov_report$max_date == as.Date("2025-12-31")) &&
  all(cov_report$dup_dates == 0) &&
  length(missing_provs) == 0
pass_mon <- all(grad_report$n_months == 540)

cat("\n=== SONUC ===\n")
cat("9 il + 1981-2025 takvim tamligi: ", ifelse(pass_cal, "TAMAM", "KONTROL GEREKIR"), "\n")
cat("Aylik seri (540 ay/il) tamligi:   ", ifelse(pass_mon, "TAMAM", "KONTROL GEREKIR"), "\n")