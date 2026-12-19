out_dir <- "C:/anatolia_s8_s9"
dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
log_path <- file.path(out_dir, "run_log.txt")
cat("", file = log_path)
log_it <- function(...) {
  msg <- paste0("[", format(Sys.time(), "%H:%M:%S"), "] ", paste0(..., collapse = ""))
  cat(msg, "\n"); cat(msg, "\n", file = log_path, append = TRUE)
}

# 1. Veri nesnesini bul
panel_name <- if (exists("monthly_panel", envir = .GlobalEnv)) {
  "monthly_panel"
} else {
  dfs <- Filter(function(x) is.data.frame(get(x, envir = .GlobalEnv)), ls(.GlobalEnv))
  if (length(dfs) == 0) stop("Global ortamda hic data.frame yok! Onceki asamalarin verisini yukle.")
  dfs[1]
}
log_it("Kullanilan veri nesnesi: ", panel_name)
mp_raw <- get(panel_name, envir = .GlobalEnv)
log_it("Sutunlar: ", paste(names(mp_raw), collapse = ", "))

suppressPackageStartupMessages({
  library(dplyr); library(tidyr); library(lubridate)
  library(ggplot2); library(readr); library(forcats)
})

# 2. Tarih ve il kolonunu eslestir
nms_low <- tolower(names(mp_raw))
prov_col <- names(mp_raw)[match(TRUE, nms_low %in% c("province", "il", "city", "station", "region"))]
date_col <- names(mp_raw)[match(TRUE, nms_low %in% c("ym", "date", "ym_date", "time", "month_date"))]
stopifnot(!is.na(prov_col), !is.na(date_col))

norm_prov <- function(x) {
  x_chr <- as.character(x)
  x_asc <- suppressWarnings(iconv(x_chr, from = "", to = "ASCII//TRANSLIT", sub = ""))
  x_asc <- ifelse(is.na(x_asc) | !nzchar(x_asc), x_chr, x_asc)
  x_cl  <- gsub("[^a-z]", "", tolower(trimws(x_asc)))
  dplyr::case_when(
    grepl("gaziantep", x_cl)      ~ "Gaziantep",
    grepl("kilis", x_cl)          ~ "Kilis",
    grepl("sanliurfa|urfa", x_cl) ~ "Sanliurfa",
    grepl("adiyaman", x_cl)       ~ "Adiyaman",
    grepl("mardin", x_cl)         ~ "Mardin",
    grepl("diyarbak", x_cl)       ~ "Diyarbakir",
    grepl("siirt", x_cl)          ~ "Siirt",
    grepl("batman", x_cl)         ~ "Batman",
    grepl("sirnak", x_cl)         ~ "Sirnak",
    TRUE ~ x_chr
  )
}

prov_order <- c("Gaziantep","Kilis","Sanliurfa","Adiyaman","Mardin","Diyarbakir","Siirt","Batman","Sirnak")

mp <- mp_raw |>
  mutate(
    province = norm_prov(.data[[prov_col]]),
    ym       = floor_date(as.Date(.data[[date_col]]), "month"),
    mo       = month(ym)
  ) |>
  filter(province %in% prov_order) |>
  arrange(province, ym)

log_it("Filtrelenmis satir: ", nrow(mp), " | Iller: ", paste(unique(mp$province), collapse = ", "))
stopifnot(nrow(mp) > 0)

num_cols <- names(mp)[vapply(mp, is.numeric, logical(1))]
drought_col <- intersect(c("spei_12", "spi_12", "spei", "spi"), tolower(num_cols))
drought_col <- if (length(drought_col) > 0) num_cols[match(drought_col[1], tolower(num_cols))] else num_cols[1]
vpd_col     <- intersect(c("vpd_kpa", "vpd"), tolower(num_cols))
vpd_col     <- if (length(vpd_col) > 0) num_cols[match(vpd_col[1], tolower(num_cols))] else num_cols[min(2L, length(num_cols))]
pre_col_idx <- match("pre", tolower(num_cols))
pre_col     <- if (!is.na(pre_col_idx)) num_cols[pre_col_idx] else NULL
log_it("Drought: ", drought_col, " | VPD: ", vpd_col, " | Pre: ", ifelse(is.null(pre_col), "NONE", pre_col))

deseason_std <- function(x, mo) {
  x <- suppressWarnings(as.numeric(x))
  mm <- tapply(x, mo, function(v) mean(v, na.rm = TRUE))
  anom <- x - as.numeric(mm[as.character(mo)])
  s <- sd(anom, na.rm = TRUE)
  if (!is.finite(s) || s == 0) return(rep(0, length(x)))
  as.numeric((anom - mean(anom, na.rm = TRUE)) / s)
}

mp_std <- mp |>
  group_by(province) |>
  mutate(
    z_vpd     = deseason_std(.data[[vpd_col]], mo),
    z_drought = deseason_std(.data[[drought_col]], mo),
    z_pre     = if (!is.null(pre_col)) deseason_std(.data[[pre_col]], mo) else 0
  ) |>
  ungroup()

# 3. Asama 8: HMM (2, 3, 4 durum)
has_depmix <- requireNamespace("depmixS4", quietly = TRUE)
if (has_depmix) suppressPackageStartupMessages(library(depmixS4))
log_it("depmixS4 aktif: ", has_depmix)

hmm_ic_list <- list(); hmm_seq_list <- list(); hmm_dur_list <- list()
for (p in unique(mp_std$province)) {
  df_p <- mp_std |> filter(province == p) |> arrange(ym)
  if (nrow(df_p) < 36) next
  mat_z <- as.matrix(df_p[, c("z_pre", "z_vpd", "z_drought")])
  for (j in 1:3) {
    v <- mat_z[, j]; ok <- which(is.finite(v))
    mat_z[, j] <- if (length(ok) > 1) approx(ok, v[ok], xout = seq_along(v), rule = 2)$y else 0
  }
  df_fit <- data.frame(z_pre = mat_z[,1], z_vpd = mat_z[,2], z_drought = mat_z[,3])
  mods <- list()
  for (k in c(2L, 3L, 4L)) {
    ok_fit <- FALSE
    if (has_depmix) {
      set.seed(100 + k)
      m <- tryCatch(depmixS4::depmix(list(z_pre ~ 1, z_vpd ~ 1, z_drought ~ 1), data = df_fit, nstates = k, family = list(gaussian(), gaussian(), gaussian())), error = function(e) NULL)
      fm <- if (!is.null(m)) tryCatch(depmixS4::fit(m, verbose = FALSE, emcontrol = em.control(maxit = 200)), error = function(e) NULL) else NULL
      if (!is.null(fm)) {
        ll <- as.numeric(logLik(fm)); npar <- length(depmixS4::getpars(fm))
        aic_v <- -2 * ll + 2 * npar; bic_v <- -2 * ll + log(nrow(df_fit)) * npar
        st <- as.integer(depmixS4::posterior(fm)$state)
        hmm_ic_list[[length(hmm_ic_list) + 1L]] <- tibble(province = p, n_states = k, AIC = aic_v, BIC = bic_v, src = "depmixS4")
        mods[[as.character(k)]] <- list(k = k, bic = bic_v, st = st)
        ok_fit <- TRUE
      }
    }
    if (!ok_fit) {
      set.seed(100 + k)
      km <- kmeans(mat_z, centers = k, nstart = 20)
      ll_p <- -0.5 * nrow(mat_z) * log(max(km$tot.withinss / max(km$totss, 1e-6), 1e-6))
      npar <- k * 6 + k * (k - 1)
      bic_v <- -2 * ll_p + log(nrow(mat_z)) * npar
      hmm_ic_list[[length(hmm_ic_list) + 1L]] <- tibble(province = p, n_states = k, AIC = -2*ll_p + 2*npar, BIC = bic_v, src = "kmeans")
      mods[[as.character(k)]] <- list(k = k, bic = bic_v, st = as.integer(km$cluster))
    }
  }
  best <- mods[[names(which.min(vapply(mods, function(x) x$bic, numeric(1))))]]
  st <- best$st; k_b <- best$k
  P_emp <- matrix(0, k_b, k_b)
  for (t in seq_len(length(st) - 1L)) P_emp[st[t], st[t + 1L]] <- P_emp[st[t], st[t + 1L]] + 1
  rs <- rowSums(P_emp); for (i in 1:k_b) if (rs[i] > 0) P_emp[i, ] <- P_emp[i, ] / rs[i] else P_emp[i, i] <- 1
  hmm_seq_list[[length(hmm_seq_list) + 1L]] <- tibble(province = p, ym = df_p$ym, regime = st, best_k = k_b)
  hmm_dur_list[[length(hmm_dur_list) + 1L]] <- tibble(
    province = p, regime = 1:k_b,
    expected_duration_months = 1 / pmax(1 - diag(P_emp), 1e-4),
    freq_pct = 100 * as.numeric(table(factor(st, levels = 1:k_b))) / length(st)
  )
}
hmm_ic_tbl  <- bind_rows(hmm_ic_list)  |> mutate(province = factor(province, levels = prov_order))
hmm_seq_tbl <- bind_rows(hmm_seq_list) |> mutate(province = factor(province, levels = prov_order))
hmm_dur_tbl <- bind_rows(hmm_dur_list) |> mutate(province = factor(province, levels = prov_order))
write_csv(hmm_ic_tbl,  file.path(out_dir, "S8_HMM_AIC_BIC.csv"))
write_csv(hmm_dur_tbl, file.path(out_dir, "S8_HMM_Expected_Durations.csv"))

# 4. Asama 9: Copula
has_vine <- requireNamespace("VineCopula", quietly = TRUE)
if (has_vine) suppressPackageStartupMessages(library(VineCopula))
log_it("VineCopula aktif: ", has_vine)

emp_u <- function(x) { r <- rank(x, na.last = "keep", ties.method = "average"); pmin(pmax(r / (sum(!is.na(x)) + 1), 1e-4), 1 - 1e-4) }
cop_fam_list <- list(); cop_prob_list <- list(); cop_uv_list <- list()

for (p in unique(mp$province)) {
  df_p <- mp |> filter(province == p) |> arrange(ym)
  ok <- is.finite(df_p[[drought_col]]) & is.finite(df_p[[vpd_col]])
  if (sum(ok) < 36) next
  d_v <- df_p[[drought_col]][ok]; v_v <- df_p[[vpd_col]][ok]
  u_d <- emp_u(d_v); u_p <- emp_u(v_v)
  tau_k <- suppressWarnings(cor(d_v, v_v, method = "kendall"))
  rho_s <- suppressWarnings(cor(d_v, v_v, method = "spearman"))
  fam_id <- 1L; fam_name <- "Gaussian"; par1 <- rho_s; par2 <- 0
  if (has_vine) {
    sel <- tryCatch(VineCopula::BiCopSelect(u_d, u_p, familyset = c(1,2,3,4,5,6,13,14,16), selectioncrit = "BIC"), error = function(e) NULL)
    if (!is.null(sel)) { fam_id <- as.integer(sel$family); fam_name <- as.character(sel$familyname); par1 <- as.numeric(sel$par); par2 <- as.numeric(sel$par2) }
  }
  cop_fam_list[[length(cop_fam_list) + 1L]] <- tibble(province = p, kendall_tau = tau_k, spearman_rho = rho_s, family_name = fam_name, par1 = par1)
  for (a in c(0.10, 0.05, 0.02)) {
    c_uv <- if (has_vine && fam_id != 0) as.numeric(VineCopula::BiCopCDF(a, 1 - a, family = fam_id, par = par1, par2 = par2)) else pnorm((qnorm(1-a) - max(min(par1,0.95),-0.95)*qnorm(a))/sqrt(max(1-par1^2,1e-6)))*a
    pj <- max(min(a - c_uv, a), 0)
    cop_prob_list[[length(cop_prob_list) + 1L]] <- tibble(province = p, tail_alpha = a, p_joint = pj, enh = pj / (a^2))
  }
  cop_uv_list[[length(cop_uv_list) + 1L]] <- tibble(province = p, u_drought = u_d, v_vpd = u_p, compound = (u_d <= 0.10) & (u_p >= 0.90))
}
cop_fam_df  <- bind_rows(cop_fam_list)  |> mutate(province = factor(province, levels = prov_order))
cop_prob_df <- bind_rows(cop_prob_list) |> mutate(province = factor(province, levels = prov_order))
cop_uv_df   <- bind_rows(cop_uv_list)   |> mutate(province = factor(province, levels = prov_order))
write_csv(cop_fam_df,  file.path(out_dir, "S9_Copula_Families.csv"))
write_csv(cop_prob_df, file.path(out_dir, "S9_Compound_Probabilities.csv"))

# 5. Grafik yazici (her biri ayri tryCatch icinde)
save_p <- function(obj, fname, w = 12.5, h = 8.2) {
  fpath <- file.path(out_dir, fname)
  tryCatch({
    grDevices::png(fpath, width = w, height = h, units = "in", res = 300)
    print(obj)
    grDevices::dev.off()
    log_it("SAVED ", fname, " (", round(file.info(fpath)$size / 1024, 1), " KB)")
  }, error = function(e) {
    if (grDevices::dev.cur() > 1) try(grDevices::dev.off(), silent = TRUE)
    log_it("ERR ", fname, ": ", e$message)
  })
}

th_ac <- theme_bw(base_size = 10.5, base_family = "serif") + theme(legend.position = "bottom", strip.background = element_rect(fill = "#F2F4F7"))

save_p(
  pivot_longer(hmm_ic_tbl, c(AIC, BIC), names_to = "crit", values_to = "val") |>
    ggplot(aes(factor(n_states), val, color = crit, group = crit)) +
    geom_line(linewidth = 0.8) + geom_point(size = 2.2) + facet_wrap(~ province, ncol = 3, scales = "free_y") +
    labs(title = "Stage 8: HMM Model Selection (AIC / BIC)", x = "States", y = "Criterion") + th_ac,
  "S8_01_HMM_AIC_BIC.png"
)
save_p(
  ggplot(hmm_seq_tbl, aes(ym, factor(regime), color = factor(regime))) +
    geom_point(shape = 15, size = 1.3) + facet_wrap(~ province, ncol = 3) +
    labs(title = "Stage 8: Latent Climatic Regimes (1981-2025)", x = "Year", y = "Regime") + th_ac,
  "S8_02_HMM_Regimes.png"
)
save_p(
  ggplot(hmm_dur_tbl, aes(factor(regime), expected_duration_months, fill = freq_pct)) +
    geom_col(color = "grey25") + facet_wrap(~ province, ncol = 3, scales = "free_y") +
    labs(title = "Stage 8: Expected Regime Durations (months)", x = "Regime", y = "Months") + th_ac,
  "S8_03_HMM_Durations.png"
)
save_p(
  ggplot(cop_fam_df, aes(kendall_tau, fct_rev(province), color = family_name)) +
    geom_vline(xintercept = 0, linetype = "dashed") + geom_point(size = 3) +
    labs(title = "Stage 9: Copula Dependence (Kendall tau)", x = "Kendall tau", y = NULL) + th_ac,
  "S9_01_Copula_Dependence.png", 11.5, 6.4
)
save_p(
  ggplot(cop_prob_df, aes(factor(tail_alpha), fct_rev(province), fill = p_joint)) +
    geom_tile(color = "white") + geom_text(aes(label = sprintf("%.3f\n(%.1fx)", p_joint, enh)), size = 2.8) +
    scale_fill_viridis_c(option = "inferno", direction = -1) +
    labs(title = "Stage 9: Compound Drought & High-VPD Probability", x = "Tail alpha", y = NULL) + th_ac,
  "S9_02_Compound_Heatmap.png", 11.2, 6.5
)
save_p(
  ggplot(cop_uv_df, aes(u_drought, v_vpd, color = compound)) +
    geom_point(alpha = 0.55, size = 1) + facet_wrap(~ province, ncol = 3) +
    labs(title = "Stage 9: Copula Pseudo-Observations", x = "u (Drought)", y = "v (VPD)") + th_ac,
  "S9_03_Copula_Scatter.png", 12.8, 8.4
)

print(list.files(out_dir, full.names = TRUE))
if (.Platform$OS.type == "windows") shell.exec(normalizePath(out_dir))