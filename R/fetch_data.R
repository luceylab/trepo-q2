fetch_figshare_file <- function(url, dest_filename) {
  dir.create("data", showWarnings = FALSE, recursive = TRUE)
  dest_path <- file.path("data", dest_filename)
  
  if (!file.exists(dest_path)) {
    message("Downloading ", dest_filename, " from Figshare...")
    download.file(url = url, destfile = dest_path, mode = "wb")
  }
  return(dest_path)
}
