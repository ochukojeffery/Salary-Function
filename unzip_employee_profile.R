# unzip_employee_profile.R
# Unzips "Employee Profile.zip" (created by the Python notebook) and displays the data.

zip_file    <- "Employee Profile.zip"   # must be in the working directory
output_dir  <- "Employee Profile Extracted"

# --- Error handling: check the zip exists ---
if (!file.exists(zip_file)) {
  stop(paste0("'", zip_file, "' not found in: ", getwd(),
              "\nRun the Python notebook first, or setwd() to the folder containing the zip."))
}

# --- Unzip safely ---
files <- tryCatch(
  unzip(zip_file, exdir = output_dir),
  error   = function(e) stop("Could not unzip the file: ", conditionMessage(e)),
  warning = function(w) stop("Problem while unzipping: ", conditionMessage(w))
)

# --- Find the CSV(s) inside ---
csv_files <- files[grepl("\\.csv$", files, ignore.case = TRUE)]
if (length(csv_files) == 0) stop("No CSV file found inside the zip.")
cat("Extracted file(s):\n", paste0(" - ", csv_files, collapse = "\n"), "\n\n")

# --- Read and display ---
employee <- tryCatch(
  read.csv(csv_files[1], stringsAsFactors = FALSE),
  error = function(e) stop("Could not read the CSV: ", conditionMessage(e))
)

if (nrow(employee) == 0) stop("The CSV contains no records.")

cat("Employee details:\n")
print(employee)

cat("\nStructure:\n")
str(employee)
