# Load the built-in airquality dataset
data(airquality)
# Define the output file path
output_file <- "airquality_data.csv"
# Use write.csv to export the data frame.
# Setting 'row.names = FALSE' prevents R from writing the data frame's
# internal row numbers into the first column of the CSV.
write.csv(data, output_file, row.names = FALSE)
