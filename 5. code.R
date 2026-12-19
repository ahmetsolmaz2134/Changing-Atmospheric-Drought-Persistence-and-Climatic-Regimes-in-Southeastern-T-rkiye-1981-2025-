library(tidyverse)
library(scales)
library(forcats)

out_dir <- "C:/R_tmp_plots"
dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)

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
    panel.grid.minor = element_blank(),
    strip.background = element_rect(fill = "#F0F2F5", color = "grey45"),
    strip.text = element_text(face = "bold", size = 9.5),
    plot.title = element_text(face = "bold", size = 12.5),
    plot.subtitle = element_text(size = 9, color = "grey30"),
    plot.title.position = "plot",
    legend.position = "bottom"
  )

ann_wb <- spei_df |>
  group_by(province, year) |>
  summarise(
    ann_pre = sum(pre, na.rm = TRUE),
    ann_pet = sum(pet, na.rm = TRUE),
    ann_cwb = sum(cwb, na.rm = TRUE),
    .groups = "drop"
  )

mk_idx <- function(col, lbl, ttl) {
  d <- spei_df |> filter(is.finite(.data[[col]]))
  ggplot(d, aes(x = ym, y = .data[[col]])) +
    geom_hline(yintercept = 0,    color = "grey35",  linetype = "solid",   linewidth = 0.4) +
    geom_hline(yintercept = -1.0, color = "#D95F02", linetype = "dashed",  linewidth = 0.4) +
    geom_hline(yintercept = -1.5, color = "#B2182B", linetype = "dotted",  linewidth = 0.4) +
    geom_hline(yintercept = -2.0, color = "#67001F", linetype = "dotdash", linewidth = 0.4) +
    geom_ribbon(aes(ymin = pmin(.data[[col]], 0), ymax = 0), fill = "#B2182B", alpha = 0.50) +
    geom_ribbon(aes(ymin = 0, ymax = pmax(.data[[col]], 0)), fill = "#2166AC", alpha = 0.40) +
    geom_line(color = "grey15", linewidth = 0.22) +
    facet_wrap(~ province, ncol = 3) +
    labs(
      title = ttl,
      subtitle = "Southeastern Anatolia (1981-2025) | Thresholds: -1.0, -1.5, -2.0",
      x = "Year", y = lbl
    ) +
    theme_pub
}

p1 <- ggplot(ann_wb, aes(x = year)) +
  geom_line(aes(y = ann_pet, color = "PET (Hargreaves-Samani)"), linewidth = 0.55) +
  geom_line(aes(y = ann_pre, color = "Precipitation (P)"), linewidth = 0.55) +
  facet_wrap(~ province, ncol = 3) +
  scale_color_manual(values = c("PET (Hargreaves-Samani)" = "#B2182B", "Precipitation (P)" = "#2166AC"), name = NULL) +
  labs(title = "Annual Precipitation and Hargreaves-Samani PET (1981-2025)", x = "Year", y = "mm / year") +
  theme_pub

p2 <- ggplot(ann_wb, aes(x = year, y = ann_cwb)) +
  geom_hline(yintercept = 0, color = "grey30", linewidth = 0.45) +
  geom_col(aes(fill = ann_cwb >= 0), width = 0.85, alpha = 0.85) +
  scale_fill_manual(values = c("FALSE" = "#B2182B", "TRUE" = "#2166AC"), labels = c("Deficit (P < PET)", "Surplus (P >= PET)"), name = "Water Balance") +
  facet_wrap(~ province, ncol = 3) +
  labs(title = "Annual Climatic Water Balance (D = P - PET, 1981-2025)", x = "Year", y = "mm / year") +
  theme_pub

p3 <- mk_idx("spei_03", "SPEI-3",  "Short-Term Drought Trajectories (SPEI-3, 1981-2025)")
p4 <- mk_idx("spei_06", "SPEI-6",  "Medium-Term Drought Trajectories (SPEI-6, 1981-2025)")
p5 <- mk_idx("spei_12", "SPEI-12", "Long-Term Drought Trajectories (SPEI-12, 1981-2025)")

comp_long <- spei_df |>
  select(province, ym, spi_12, spei_12) |>
  filter(is.finite(spi_12), is.finite(spei_12)) |>
  pivot_longer(c(spi_12, spei_12), names_to = "idx", values_to = "val") |>
  mutate(idx = recode(idx, spi_12 = "SPI-12", spei_12 = "SPEI-12"))

p6 <- ggplot(comp_long, aes(x = ym, y = val, color = idx)) +
  geom_hline(yintercept = 0,  color = "grey40", linetype = "solid",  linewidth = 0.35) +
  geom_hline(yintercept = -1, color = "grey50", linetype = "dashed", linewidth = 0.35) +
  geom_line(linewidth = 0.35, alpha = 0.85) +
  scale_color_manual(values = c("SPI-12" = "#2166AC", "SPEI-12" = "#B2182B"), name = "Index") +
  facet_wrap(~ province, ncol = 3) +
  labs(title = "SPI-12 vs. SPEI-12 Trajectories (1981-2025)", x = "Year", y = "Standardized Value") +
  theme_pub

corr_tbl <- bind_rows(
  spei_df |> group_by(province) |> summarise(scale = "3-month",  r = cor(spi_03, spei_03, use = "complete.obs"), rmse = sqrt(mean((spei_03 - spi_03)^2, na.rm = TRUE)), .groups = "drop"),
  spei_df |> group_by(province) |> summarise(scale = "6-month",  r = cor(spi_06, spei_06, use = "complete.obs"), rmse = sqrt(mean((spei_06 - spi_06)^2, na.rm = TRUE)), .groups = "drop"),
  spei_df |> group_by(province) |> summarise(scale = "12-month", r = cor(spi_12, spei_12, use = "complete.obs"), rmse = sqrt(mean((spei_12 - spi_12)^2, na.rm = TRUE)), .groups = "drop")
) |>
  mutate(scale = factor(scale, levels = c("3-month", "6-month", "12-month")))

p7 <- ggplot(corr_tbl, aes(x = scale, y = fct_rev(province), fill = r)) +
  geom_tile(color = "white", linewidth = 0.5) +
  geom_text(aes(label = sprintf("r = %.3f", r)), size = 3.3, family = "serif") +
  scale_fill_gradient(low = "#FDE0DD", high = "#01665E", limits = c(0.5, 1.0), oob = squish, name = "Pearson r") +
  labs(title = "Correlation Between SPI and SPEI Across Timescales (1981-2025)", x = "Timescale", y = NULL) +
  theme_pub +
  theme(panel.grid = element_blank())

files <- c(
  save_pub(p1, "S3_01_PET_vs_Precipitation.png", 12, 8.2),
  save_pub(p2, "S3_02_Climatic_Water_Balance.png", 12, 8.2),
  save_pub(p3, "S3_03_SPEI3_9provinces.png", 12, 8.2),
  save_pub(p4, "S3_04_SPEI6_9provinces.png", 12, 8.2),
  save_pub(p5, "S3_05_SPEI12_9provinces.png", 12, 8.2),
  save_pub(p6, "S3_06_SPI12_vs_SPEI12.png", 12, 8.2),
  save_pub(p7, "S3_07_SPI_SPEI_Correlation.png", 9.5, 6.2)
)

write_csv(corr_tbl, file.path(out_dir, "S3_SPI_vs_SPEI_Summary.csv"))
print(corr_tbl)
print(files)
shell.exec(normalizePath(out_dir))