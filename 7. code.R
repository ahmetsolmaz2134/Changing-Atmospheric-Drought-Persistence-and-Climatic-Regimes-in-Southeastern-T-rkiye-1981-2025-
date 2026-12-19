library(tidyverse)
library(trend)
library(modifiedmk)
library(forcats)
library(scales)

out_dir <- "C:/R_tmp_plots"
dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)

stopifnot(exists("ann_panel"), nrow(ann_panel) > 0)
print(ann_panel |> count(province))

vars_to_test <- c("pre", "pet", "cwb", "spi_12", "spei_12", "vpd_kpa")
avail_vars   <- intersect(vars_to_test, names(ann_panel))
stopifnot(length(avail_vars) > 0)

trend_tbl <- map_dfr(avail_vars, function(v) {
  ann_panel |>
    mutate(province = as.character(province)) |>
    group_by(province) |>
    group_split() |>
    map_dfr(function(d) {
      x <- suppressWarnings(as.numeric(d[[v]]))
      x <- x[is.finite(x)]
      n <- length(x)
      if (n < 15) return(tibble())
      
      ac_obj <- acf(x, lag.max = 1, plot = FALSE)
      lag1_r <- as.numeric(ac_obj$acf[2])
      ci95   <- 1.96 / sqrt(n)
      has_ac <- is.finite(lag1_r) && (abs(lag1_r) > ci95)
      
      mk_res  <- trend::mk.test(x)
      sen_res <- trend::sens.slope(x)
      
      mmkh_z <- NA_real_
      mmkh_p <- NA_real_
      if (has_ac) {
        mm <- tryCatch(modifiedmk::mmkh(x), error = function(e) NULL)
        if (!is.null(mm)) {
          mmkh_z <- as.numeric(mm[1])
          mmkh_p <- as.numeric(mm[2])
        }
      }
      
      eff_p <- if (has_ac && is.finite(mmkh_p)) mmkh_p else as.numeric(mk_res$p.value)
      eff_z <- if (has_ac && is.finite(mmkh_z)) mmkh_z else as.numeric(mk_res$statistic)
      
      tibble(
        province     = d$province[1],
        variable     = v,
        n_years      = n,
        lag1_acf     = lag1_r,
        ac_corrected = has_ac,
        mk_tau       = as.numeric(mk_res$estimates["tau"]),
        mk_p         = as.numeric(mk_res$p.value),
        sen_slope_yr = as.numeric(sen_res$estimates),
        adj_z        = eff_z,
        adj_p        = eff_p,
        sig_05       = is.finite(eff_p) && (eff_p < 0.05),
        trend_dir    = case_when(
          !is.finite(eff_p) || eff_p >= 0.05 ~ "Non-significant",
          sen_slope_yr > 0                    ~ "Increasing (p < 0.05)",
          sen_slope_yr < 0                    ~ "Decreasing (p < 0.05)",
          TRUE                                ~ "Non-significant"
        )
      )
    })
})

if (nrow(trend_tbl) == 0) {
  stop("trend_tbl bos kaldi. ann_panel icindeki sonlu yil sayilarini kontrol et.")
}

prov_levels <- unique(as.character(ann_panel$province))
trend_tbl <- trend_tbl |>
  mutate(
    province = factor(province, levels = prov_levels),
    variable = factor(variable, levels = avail_vars)
  )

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

p_acf <- ggplot(
  trend_tbl |> mutate(lbl = paste0(sprintf("%.2f", lag1_acf), if_else(ac_corrected, "*", ""))),
  aes(x = variable, y = fct_rev(province), fill = lag1_acf)
) +
  geom_tile(color = "white", linewidth = 0.5) +
  geom_text(aes(label = lbl), size = 3.1, family = "serif") +
  scale_fill_gradient2(low = "#2166AC", mid = "#F7F7F7", high = "#B2182B", midpoint = 0, limits = c(-0.6, 0.9), oob = squish, name = "Lag-1 ACF") +
  labs(title = "Lag-1 Autocorrelation of Annual Hydroclimatic Series (1981-2025)", subtitle = "* indicates 95% CI exceedance (MMKH applied)", x = "Variable", y = NULL) +
  theme_pub + theme(panel.grid = element_blank(), legend.key.width = unit(1.6, "cm"))

p_mk <- ggplot(trend_tbl, aes(x = variable, y = fct_rev(province), fill = mk_tau)) +
  geom_tile(color = "white", linewidth = 0.5) +
  geom_text(aes(label = paste0(sprintf("%.2f", mk_tau), if_else(sig_05, "???", ""))), size = 3.1, family = "serif") +
  scale_fill_gradient2(low = "#8C510A", mid = "#F7F7F7", high = "#01665E", midpoint = 0, limits = c(-0.7, 0.7), oob = squish, name = "MK tau") +
  labs(title = "Mann-Kendall Trend Magnitude (tau) Across 9 Provinces (1981-2025)", subtitle = "??? denotes p < 0.05 after autocorrelation adjustment where required", x = "Variable", y = NULL) +
  theme_pub + theme(panel.grid = element_blank(), legend.key.width = unit(1.6, "cm"))

p_sen <- ggplot(trend_tbl, aes(x = sen_slope_yr, y = fct_rev(province), color = trend_dir)) +
  geom_vline(xintercept = 0, color = "grey35", linetype = "dashed", linewidth = 0.45) +
  geom_point(size = 2.8) +
  facet_wrap(~ variable, scales = "free_x", ncol = 3) +
  scale_color_manual(values = c("Increasing (p < 0.05)" = "#B2182B", "Decreasing (p < 0.05)" = "#2166AC", "Non-significant" = "grey55"), name = "Trend Status") +
  labs(title = "Theil-Sen Slope Estimates Across Southeastern Anatolia (1981-2025)", x = "Sen's Slope (units / year)", y = NULL) +
  theme_pub

p_comp_p <- ggplot(trend_tbl, aes(x = mk_p, y = adj_p, color = ac_corrected)) +
  geom_abline(intercept = 0, slope = 1, linetype = "dashed", color = "grey45") +
  geom_hline(yintercept = 0.05, linetype = "dotted", color = "#B2182B") +
  geom_vline(xintercept = 0.05, linetype = "dotted", color = "#2166AC") +
  geom_point(size = 2.4, alpha = 0.85) +
  facet_wrap(~ variable, ncol = 3) +
  scale_color_manual(values = c("FALSE" = "#4393C3", "TRUE" = "#D95F02"), labels = c("No AC Correction", "MMKH Adjusted"), name = "Adjustment") +
  labs(title = "Classic MK vs. Autocorrelation-Adjusted p-values", x = "Classic Mann-Kendall p-value", y = "Adjusted p-value (MMKH)") +
  theme_pub

files <- c(
  save_pub(p_acf,    "S5_01_Lag1_ACF_Heatmap.png",      11.5, 6.2),
  save_pub(p_mk,     "S5_02_MannKendall_Tau_Heatmap.png", 11.5, 6.2),
  save_pub(p_sen,    "S5_03_Sen_Slope_DotPlot.png",       12.5, 7.8),
  save_pub(p_comp_p, "S5_04_MK_vs_MMKH_Pvalues.png",      12.5, 7.8)
)

write_csv(trend_tbl, file.path(out_dir, "S5_Trend_Analysis_Summary.csv"))
print(files)
shell.exec(normalizePath(out_dir))