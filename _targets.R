library(targets)
source("R/fetch_data.R")

list(
  # Uncomment and update URL when your Figshare dataset is ready:
  # tar_target(
  #   name = raw_fasta_file,
  #   command = fetch_figshare_file(
  #     url = "https://figshare.com",
  #     dest_filename = "sequences.fasta"
  #   ),
  #   format = "file"
  # ),
  tar_target(
    name = summary_stats,
    command = {
      data.frame(
        metric = c("Total Reads", "GC Content (%)", "Contigs > 1kb"),
        value = c(1250000, 48.2, 342)
      )
    }
  )
)