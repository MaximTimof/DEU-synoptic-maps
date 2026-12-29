library(httr)

ua <- "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/125.0.0.0 Safari/537.36"

now_utc <- as.POSIXct(format(Sys.time(), tz = "UTC"), tz = "UTC")
date_folder <- format(now_utc, "%Y-%m-%d")
date_prefix <- format(now_utc, "%Y%m%d")

file_path <- file.path("germany_maps", date_folder)
dir.create(file_path, recursive = TRUE, showWarnings = FALSE)

log_file <- file.path(file_path, "download_log.txt")
cat("Start:", format(now_utc, "%Y-%m-%d %H:%M:%S"), "\n", file = log_file, append = TRUE)

base_url <- paste0("https://", "opendata.", "dwd.de/weather/charts/analysis/")

resp <- tryCatch(GET(base_url, user_agent(ua), timeout(20)), error = function(e) NULL)
downloaded <- 0

if (!is.null(resp) && status_code(resp) == 200) {
  page_text <- content(resp, as = "text", encoding = "UTF-8")
  
  # Выбираем только свежие PNG-карты ручного синоптического анализа (ana_bwkman)
  matches <- gregexpr('Z__C_EDZW_LATEST_[^"]*ana_bwkman[^"]*\\.png', page_text)
  bwk_files <- unique(regmatches(page_text, matches)[[1]])
  
  for (fname in bwk_files) {
    # Убираем длинный служебный префикс для удобства и добавляем дату
    clean_name <- sub("^Z__C_EDZW_LATEST_tka01(%2C|,)", "", fname)
    dest <- file.path(file_path, paste0(date_prefix, "_", clean_name))
    
    if (file.exists(dest) && file.size(dest) > 0) next
    
    res <- tryCatch(
      GET(paste0(base_url, fname), user_agent(ua), write_disk(dest, overwrite = TRUE), timeout(25)),
      error = function(e) NULL
    )
    
    if (!is.null(res) && status_code(res) == 200 && file.size(dest) > 0) {
      downloaded <- downloaded + 1
      cat("Downloaded:", basename(dest), "\n", file = log_file, append = TRUE)
      Sys.sleep(0.8)
    } else {
      if (file.exists(dest)) unlink(dest)
      cat("Skipped / Error:", fname, "\n", file = log_file, append = TRUE)
    }
  }
} else {
  cat("Error fetching DWD directory index\n", file = log_file, append = TRUE)
}

cat("Total downloaded:", downloaded, "\n", file = log_file, append = TRUE)
print(paste("Скачано карт Германии:", downloaded))
