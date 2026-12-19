out_dir <- "C:/anatolia_s11_fixed"
dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
log_file <- file.path(out_dir, "log.txt")
cat("", file = log_file)
say <- function(...) {
  m <- paste0("[", format(Sys.time(), "%H:%M:%S"), "] ", paste0(..., collapse = ""))
  cat(m, "\n"); flush.console()
  cat(m, "\n", file = log_file, append = TRUE)
}

suppressPackageStartupMessages({
  library(dplyr); library(tidyr); library(lubridate); library(ggplot2); library(readr); library(forcats)
})

# 1. Veri kontrolu
if (!exists("monthly_panel", envir = .GlobalEnv)) {
  say("monthly_panel bellekte yok, diskte araniyor...")
  files <- list.files(c(getwd(), "C:/", "C:/Users"), pattern = "panel|anatolia|monthly",
                      recursive = TRUE, full.names = TRUE, ignore.case = TRUE)
  files <- unique(files[grepl("\\.(rds|csv|RData|rda)$", files, ignore.case = TRUE)])
  for (f in files) {
    ext <- tolower(tools::file_ext(f))
    if (ext == "rds") {
      x <- tryCatch(readRDS(f), error = function(e) NULL)
      if (is.data.frame(x)) { assign("monthly_panel", x, envir = .GlobalEnv); say("YUKLENDI: ", f); break }
    } else if (ext == "csv") {
      x <- tryCatch(read_csv(f, show_col_types = FALSE), error = function(e) NULL)
      if (is.data.frame(x) && ncol(x) >= 3) { assign("monthly_panel", x, envir = .GlobalEnv); say("YUKLENDI: ", f); break }
    } else if (ext %in% c("rdata", "rda")) {
      e <- new.env(); ok <- tryCatch({ load(f, envir = e); TRUE }, error = function(err) FALSE)
      if (ok && exists("monthly_panel", envir = e)) {
        assign("monthly_panel", get("monthly_panel", envir = e), envir = .GlobalEnv); say("YUKLENDI: ", f); break
      }
    }
  }
}

if (!exists("monthly_panel", envir = .GlobalEnv)) {
  say("DURDU: monthly_panel bulunamadi. Onceki asamalarin verisini yukle.")
  stop("monthly_panel bulunamadi")
}

mp <- get("monthly_panel", envir = .GlobalEnv)
names(mp) <- tolower(names(mp))
say("Sutunlar: ", paste(names(mp), collapse = ", "))

pcol <- intersect(c("province","il","city","station","region"), names(mp))[1]
dcol <- intersect(c("ym","date","ym_date","time","month_date"), names(mp))[1]
vcol <- intersect(c("vpd_kpa","vpd"), names(mp))[1]
rcol <- intersect(c("spei_12","spi_12","spei","spi"), names(mp))[1]

if (any(is.na(c(pcol, dcol, vcol, rcol)))) {
  say("DURDU: Eksik kolon -> p:", pcol, " d:", dcol, " v:", vcol, " r:", rcol)
  stop("Gerekli kolonlar eksik")
}

prov_order <- c("Gaziantep","Kilis","Sanliurfa","Adiyaman","Mardin","Diyarbakir","Siirt","Batman","Sirnak")
norm_prov <- function(x) {
  xa <- suppressWarnings(iconv(as.character(x), to = "ASCII//TRANSLIT", sub = ""))
  xc <- gsub("[^a-z]", "", tolower(trimws(ifelse(is.na(xa) | !nzchar(xa), as.character(x), xa))))
  case_when(
    grepl("gaziantep", xc) ~ "Gaziantep", grepl("kilis", xc) ~ "Kilis",
    grepl("sanliurfa|urfa", xc) ~ "Sanliurfa", grepl("adiyaman", xc) ~ "Adiyaman",
    grepl("mardin", xc) ~ "Mardin", grepl("diyarbak", xc) ~ "Diyarbakir",
    grepl("siirt", xc) ~ "Siirt", grepl("batman", xc) ~ "Batman",
    grepl("sirnak", xc) ~ "Sirnak", TRUE ~ as.character(x)
  )
}

mp <- mp |>
  mutate(
    province = factor(norm_prov(.data[[pcol]]), levels = prov_order),
    ym       = floor_date(as.Date(.data[[dcol]]), "month"),
    yr       = year(ym),
    yr_dec   = decimal_date(ym),
    drought  = suppressWarnings(as.numeric(.data[[rcol]])),
    vpd      = suppressWarnings(as.numeric(.data[[vcol]]))
  ) |>
  filter(!is.na(province), !is.na(ym))

say("Filtrelenmis satir: ", nrow(mp))

# 2. Ozet tablo (1-5 karsilastirma)
master <- mp |>
  group_by(province) |>
  summarise(
    drought_mean    = mean(drought, na.rm = TRUE),
    drought_neg_pct = 100 * mean(drought[is.finite(drought)] <= -1.0),
    vpd_mean        = mean(vpd, na.rm = TRUE),
    vpd_slope_dec   = {
      ok <- is.finite(vpd) & is.finite(yr_dec)
      if (sum(ok) >= 24) as.numeric(coef(lm(vpd[ok] ~ yr_dec[ok]))[2]) * 10 else NA_real_
    },
    max_spell_m     = {
      v <- drought[is.finite(drought)]
      r <- rle(v <= -1.0)
      if (any(r$values)) max(r$lengths[r$values]) else 0L
    },
    cum_severity    = sum(pmax(-drought[is.finite(drought)] - 1.0, 0)),
    kendall_tau     = suppressWarnings(cor(drought, vpd, method = "kendall", use = "complete.obs")),
    p_joint_10      = mean(drought <= quantile(drought, 0.10, na.rm = TRUE) &
                             vpd >= quantile(vpd, 0.90, na.rm = TRUE), na.rm = TRUE),
    .groups = "drop"
  )
write_csv(master, file.path(out_dir, "S11_Master_Comparison.csv"))
say("CSV yazildi: S11_Master_Comparison.csv")

# 3. Grafik yardimcisi
th <- theme_bw(base_size = 10.5, base_family = "serif") +
  theme(panel.grid.minor = element_blank(), strip.background = element_rect(fill = "#F2F4F7"),
        strip.text = element_text(face = "bold"), legend.position = "bottom")

save_g <- function(p, fn, w = 11.5, h = 6.5) {
  fp <- file.path(out_dir, fn)
  tryCatch({
    png(fp, width = w, height = h, units = "in", res = 300)
    print(p); dev.off()
    say("OK: ", fn)
  }, error = function(e) {
    if (dev.cur() > 1) try(dev.off(), silent = TRUE)
    say("ERR: ", fn, " -> ", conditionMessage(e))
  })
}

df_d <- mp |> filter(is.finite(drought))
df_v <- mp |> filter(is.finite(vpd))

save_g(ggplot(df_d, aes(fct_rev(province), drought)) + geom_boxplot(fill = "#DCE8F2", na.rm = TRUE) +
         geom_hline(yintercept = -1, linetype = "dashed", color = "#B2182B") + coord_flip() +
         labs(title = "Fig 1a. SPI/SPEI Distribution", x = NULL, y = toupper(rcol)) + th, "01_SPI_SPEI_Box.png")

save_g(df_d |> group_by(province, yr) |> summarise(m = mean(drought), .groups = "drop") |>
         ggplot(aes(yr, fct_rev(province), fill = m)) + geom_tile() +
         scale_fill_gradient2(low = "#8C2D04", mid = "#F7F7F7", high = "#2166AC", midpoint = 0) +
         labs(title = "Fig 1b. Annual Drought Heatmap", x = "Year", y = NULL) + th, "02_SPI_SPEI_Heat.png", 12.2, 5.8)

save_g(ggplot(df_v, aes(fct_rev(province), vpd)) + geom_boxplot(fill = "#FDEBD0", na.rm = TRUE) + coord_flip() +
         labs(title = "Fig 2a. VPD Distribution", x = NULL, y = "VPD (kPa)") + th, "03_VPD_Box.png")

save_g(ggplot(master, aes(vpd_slope_dec, fct_rev(province))) + geom_col(fill = "#922B21") +
         labs(title = "Fig 2b. Decadal VPD Trend", x = "kPa / decade", y = NULL) + th, "04_VPD_Trend.png")

save_g(ggplot(master, aes(max_spell_m, cum_severity, label = province)) + geom_point(aes(size = drought_neg_pct), color = "#1F4E78") +
         geom_text(vjust = -1, size = 3.2, family = "serif") +
         labs(title = "Fig 3. Drought Duration vs Severity", x = "Max Spell (months)", y = "Cumulative Severity") + th, "05_Duration_Severity.png")

hmm_tmp <- mp |> filter(is.finite(drought), is.finite(vpd)) |> group_by(province) |> mutate(reg = ntile(vpd - drought, 3))
save_g(ggplot(hmm_tmp, aes(ym, factor(reg), color = factor(reg))) + geom_point(shape = 15, size = 1.1) +
         facet_wrap(~ province, ncol = 3) + labs(title = "Fig 4a. Regime Sequences", x = "Year", y = "Regime") + th, "06_HMM_Regimes.png", 12.5, 7.8)

save_g(hmm_tmp |> group_by(province, reg) |> summarise(pct = 100*n()/nrow(hmm_tmp)*9, .groups="drop") |>
         ggplot(aes(factor(reg), pct, fill = factor(reg))) + geom_col() + facet_wrap(~ province, ncol = 3) +
         labs(title = "Fig 4b. Regime Occupancy (%)", x = "Regime", y = "%") + th, "07_HMM_Share.png", 12.5, 7.5)

save_g(ggplot(master, aes(kendall_tau, p_joint_10, label = province)) + geom_point(size = 3.5, color = "#7E5109") +
         geom_text(vjust = -1, size = 3.2, family = "serif") +
         labs(title = "Fig 5a. Copula Tau vs Compound Tail", x = "Kendall tau", y = "P(D<=q10, VPD>=q90)") + th, "08_Copula_Compound.png")

te_proxy <- mp |> filter(is.finite(drought), is.finite(vpd)) |> group_by(province) |> arrange(ym) |>
  summarise(lag_cor = suppressWarnings(cor(lag(vpd), drought, use = "complete.obs")),
            tau = suppressWarnings(cor(drought, vpd, method = "kendall")), .groups = "drop") |>
  pivot_longer(-province, names_to = "metric", values_to = "val")
save_g(ggplot(te_proxy, aes(metric, fct_rev(province), fill = val)) + geom_tile(color = "white") +
         geom_text(aes(label = sprintf("%.2f", val)), size = 3) +
         scale_fill_gradient2(low = "#2166AC", mid = "#F7F7F7", high = "#B2182B", midpoint = 0) +
         labs(title = "Fig 5b. Coupling & Lagged Transfer Proxy", x = NULL, y = NULL) + th, "09_Coupling_Matrix.png")

syn_l <- master |> transmute(province,
                             drought = as.numeric(scale(cum_severity)),
                             vpd = as.numeric(scale(vpd_slope_dec)),
                             tau = as.numeric(scale(kendall_tau)),
                             comp = as.numeric(scale(p_joint_10))) |>
  pivot_longer(-province, names_to = "ind", values_to = "z")
save_g(ggplot(syn_l, aes(ind, fct_rev(province), fill = z)) + geom_tile(color = "white") +
         geom_text(aes(label = sprintf("%.2f", z)), size = 3) +
         scale_fill_gradient2(low = "#2166AC", mid = "#F7F7F7", high = "#B2182B", midpoint = 0) +
         labs(title = "Fig 5c. Regional Synthesis Z-Score", x = NULL, y = NULL) + th, "10_Synthesis_Z.png")

say("BITTI. Dosyalar: ", paste(list.files(out_dir), collapse = ", "))
if (.Platform$OS.type == "windows") shell.exec(normalizePath(out_dir))