# ==============================================================================
# STAGE 6: STRUCTURAL CHANGE ANALYSIS (PETTITT TEST & PRE/POST COMPARISON)
#          9 Provinces, Southeastern Anatolia (1981-2025)
#          Output: English, serif, 300 DPI PNGs + CSV tables in C:/R_tmp_plots
# ==============================================================================

pkgs <- c("tidyverse", "trend", "forcats", "scales")
miss <- pkgs[!sapply(pkgs, requireNamespace, quietly = TRUE)]
if (length(miss) > 0) install.packages(miss)

library(tidyverse)
library(trend)
library(forcats)
library(scales)

out_dir <- "C:/R_tmp_plots"
dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)

prov_order <- c(
  "Gaziantep", "Sanliurfa", "Kilis", "Adiyaman",
  "Mardin", "Diyarbakir", "Siirt", "Batman", "Sirnak"
)

# 1. ann_panel kontrolu (Asama 5'ten gelen yillik seri)
if (!exists("ann_panel") || nrow(ann_panel) == 0) {
  stop("ann_panel bellekte bulunamadi. Lutfen once Asama 5 betigini calistirip ann_panel olustur.")
}

vars_to_test <- intersect(c("pre", "pet", "cwb", "spi_12", "spei_12", "vpd_kpa"), names(ann_panel))
if (length(vars_to_test) == 0) stop("ann_panel icinde test edilecek degisken bulunamadi.")

# 2. Pettitt Testi & Pre/Post Donem Karsilastirmasi
pettitt_tbl <- map_dfr(vars_to_test, function(v) {
  ann_panel |>
    mutate(province = as.character(province)) |>
    group_by(province) |>
    group_split() |>
    map_dfr(function(d) {
      d <- d |> arrange(year)
      x <- suppressWarnings(as.numeric(d[[v]]))
      y <- d$year
      ok <- is.finite(x) & is.finite(y)
      x <- x[ok]
      y <- y[ok]
      n <- length(x)
      if (n < 15) return(tibble())
      
      pt <- trend::pettitt.test(x)
      k_idx <- as.integer(pt$estimate[1])
      if (is.na(k_idx) || k_idx < 3 || k_idx > (n - 3)) return(tibble())
      
      chg_yr <- y[k_idx]
      pre_x  <- x[1:k_idx]
      post_x <- x[(k_idx + 1):n]
      
      mean_pre  <- mean(pre_x, na.rm = TRUE)
      mean_post <- mean(post_x, na.rm = TRUE)
      med_pre   <- median(pre_x, na.rm = TRUE)
      med_post  <- median(post_x, na.rm = TRUE)
      sd_pre    <- sd(pre_x, na.rm = TRUE)
      sd_post   <- sd(post_x, na.rm = TRUE)
      diff_abs  <- mean_post - mean_pre
      diff_pct  <- if (abs(mean_pre) > 1e-6) 100 * diff_abs / abs(mean_pre) else NA_real_
      
      wx <- tryCatch(wilcox.test(post_x, pre_x, exact = FALSE), error = function(e) NULL)
      wx_p <- if (!is.null(wx)) as.numeric(wx$p.value) else NA_real_
      
      tibble(
        province     = d$province[1],
        variable     = v,
        n_years      = n,
        change_year  = chg_yr,
        pettitt_u    = as.numeric(pt$statistic),
        pettitt_p    = as.numeric(pt$p.value),
        sig_05       = as.numeric(pt$p.value) < 0.05,
        n_pre        = length(pre_x),
        n_post       = length(post_x),
        mean_pre     = mean_pre,
        mean_post    = mean_post,
        med_pre      = med_pre,
        med_post     = med_post,
        sd_pre       = sd_pre,
        sd_post      = sd_post,
        diff_abs     = diff_abs,
        diff_pct     = diff_pct,
        wilcox_p     = wx_p,
        shift_dir    = case_when(
          as.numeric(pt$p.value) >= 0.05 ~ "Non-significant",
          diff_abs > 0                   ~ "Upward shift (p < 0.05)",
          diff_abs < 0                   ~ "Downward shift (p < 0.05)",
          TRUE                           ~ "Non-significant"
        )
      )
    })
})

if (nrow(pettitt_tbl) == 0) stop("pettitt_tbl bos kaldi.")

pettitt_tbl <- pettitt_tbl |>
  mutate(
    province = factor(province, levels = prov_order),
    variable = factor(variable, levels = vars_to_test)
  )

# 3. Kayit ve Akademik Tema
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

var_labels <- c(
  pre     = "Precipitation (mm/yr)",
  pet     = "PET (mm/yr)",
  cwb     = "Water Balance (mm/yr)",
  spi_12  = "SPI-12",
  spei_12 = "SPEI-12",
  vpd_kpa = "VPD (kPa)"
)

# Fig S6_01: Pettitt Change-Point Year Heatmap
p_cp_heat <- ggplot(
  pettitt_tbl |> mutate(lbl = paste0(change_year, if_else(sig_05, "*", ""))),
  aes(x = variable, y = fct_rev(province), fill = change_year)
) +
  geom_tile(color = "white", linewidth = 0.5) +
  geom_text(aes(label = lbl), size = 3.2, family = "serif") +
  scale_fill_viridis_c(option = "plasma", direction = -1, name = "Change Year") +
  labs(
    title = "Pettitt Test Change-Point Years Across Southeastern Anatolia (1981-2025)",
    subtitle = "* denotes statistically significant regime shift (p < 0.05)",
    x = "Variable", y = NULL
  ) +
  theme_pub +
  theme(panel.grid = element_blank(), legend.key.width = unit(1.6, "cm"))

# Fig S6_02: Pre vs. Post Mean Shift Magnitude (Dot / Lollipop)
p_shift <- ggplot(pettitt_tbl, aes(x = diff_abs, y = fct_rev(province), color = shift_dir)) +
  geom_vline(xintercept = 0, color = "grey35", linetype = "dashed", linewidth = 0.45) +
  geom_segment(aes(x = 0, xend = diff_abs, y = fct_rev(province), yend = fct_rev(province)), linewidth = 0.5, alpha = 0.7) +
  geom_point(size = 2.8) +
  facet_wrap(~ variable, scales = "free_x", ncol = 3, labeller = labeller(variable = var_labels)) +
  scale_color_manual(
    values = c(
      "Upward shift (p < 0.05)"   = "#B2182B",
      "Downward shift (p < 0.05)" = "#2166AC",
      "Non-significant"           = "grey55"
    ),
    name = "Regime Shift"
  ) +
  labs(
    title = "Absolute Mean Shift Between Pre- and Post-Change Periods (Post - Pre)",
    subtitle = "Breakpoints identified via non-parametric Pettitt test (1981-2025)",
    x = "Mean Shift (Post - Pre)", y = NULL
  ) +
  theme_pub

# Helper: Time series with Pettitt breakline + Pre/Post regime means
plot_regime_ts <- function(var_name, y_lab, title_txt) {
  d_ts <- ann_panel |>
    mutate(province = factor(as.character(province), levels = prov_order)) |>
    select(province, year, val = all_of(var_name)) |>
    filter(is.finite(val))
  
  d_pt <- pettitt_tbl |> filter(variable == var_name)
  
  d_seg <- d_pt |>
    transmute(
      province,
      x_pre  = min(d_ts$year), xend_pre  = change_year, y_pre  = mean_pre,
      x_post = change_year + 1, xend_post = max(d_ts$year), y_post = mean_post
    )
  
  ggplot(d_ts, aes(x = year, y = val)) +
    geom_line(color = "grey30", linewidth = 0.45) +
    geom_point(color = "grey20", size = 1.1, alpha = 0.7) +
    geom_vline(data = d_pt, aes(xintercept = change_year, linetype = sig_05), color = "#B2182B", linewidth = 0.55) +
    geom_segment(data = d_seg, aes(x = x_pre, xend = xend_pre, y = y_pre, yend = y_pre), color = "#2166AC", linewidth = 0.85, inherit.aes = FALSE) +
    geom_segment(data = d_seg, aes(x = x_post, xend = xend_post, y = y_post, yend = y_post), color = "#D95F02", linewidth = 0.85, inherit.aes = FALSE) +
    geom_text(
      data = d_pt,
      aes(x = change_year, y = Inf, label = paste0(change_year, if_else(sig_05, "*", ""))),
      vjust = 1.4, hjust = -0.1, size = 2.8, color = "#B2182B", family = "serif", inherit.aes = FALSE
    ) +
    scale_linetype_manual(values = c("FALSE" = "dotted", "TRUE" = "dashed"), labels = c("p >= 0.05", "p < 0.05"), name = "Pettitt Significance") +
    facet_wrap(~ province, ncol = 3, scales = "free_y") +
    labs(
      title = title_txt,
      subtitle = "Blue: pre-change regime mean | Orange: post-change regime mean | Red line: Pettitt change year",
      x = "Year", y = y_lab
    ) +
    theme_pub
}

s6_files <- c(
  save_pub(p_cp_heat, "S6_01_Pettitt_ChangePoint_Heatmap.png", 11.5, 6.2),
  save_pub(p_shift,   "S6_02_Pre_vs_Post_Mean_Shift.png",      12.5, 7.8)
)

if ("spei_12" %in% vars_to_test) {
  p_spei_reg <- plot_regime_ts("spei_12", "Annual Mean SPEI-12", "Structural Change in Annual Mean SPEI-12 (Pettitt Test, 1981-2025)")
  s6_files <- c(s6_files, save_pub(p_spei_reg, "S6_03_SPEI12_Regime_Shifts.png", 12, 8.2))
}
if ("vpd_kpa" %in% vars_to_test) {
  p_vpd_reg <- plot_regime_ts("vpd_kpa", "Annual Mean VPD (kPa)", "Structural Change in Annual Mean VPD (Pettitt Test, 1981-2025)")
  s6_files <- c(s6_files, save_pub(p_vpd_reg, "S6_04_VPD_Regime_Shifts.png", 12, 8.2))
}
if ("cwb" %in% vars_to_test) {
  p_cwb_reg <- plot_regime_ts("cwb", "Climatic Water Balance (mm/yr)", "Structural Change in Annual Climatic Water Balance (Pettitt Test, 1981-2025)")
  s6_files <- c(s6_files, save_pub(p_cwb_reg, "S6_05_CWB_Regime_Shifts.png", 12, 8.2))
}

write_csv(pettitt_tbl, file.path(out_dir, "S6_Pettitt_Regime_Shift_Summary.csv"))
print(pettitt_tbl |> select(province, variable, change_year, pettitt_p, mean_pre, mean_post, diff_abs, wilcox_p, shift_dir))
print(s6_files)
shell.exec(normalizePath(out_dir))