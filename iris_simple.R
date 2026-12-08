
# ============================================================
# PROJECT: IRIS FLOWER DATA ANALYSIS
# LANGUAGE: R
# DATASET: Built-in Iris Dataset
# ============================================================


# ------------------------------------------------------------
# 1. LOAD DATASET
# ------------------------------------------------------------

data(iris)

cat("\n========== IRIS DATASET ==========\n")

# Display first six records
print(head(iris))

# Dataset structure
str(iris)

# Summary statistics
print(summary(iris))


# ------------------------------------------------------------
# 2. DATA EXPLORATION
# ------------------------------------------------------------

cat("\n========== DATA EXPLORATION ==========\n")

# Number of observations and variables
cat("Number of rows and columns:\n")
print(dim(iris))

# Variable names
cat("\nColumn names:\n")
print(names(iris))

# Check missing values
cat("\nMissing values:\n")
print(colSums(is.na(iris)))

# Count flowers by species
cat("\nSpecies frequency:\n")
print(table(iris$Species))


# ------------------------------------------------------------
# 3. DESCRIPTIVE STATISTICS
# ------------------------------------------------------------

cat("\n========== AVERAGE MEASUREMENTS ==========\n")

average_measurements <- aggregate(
  . ~ Species,
  data = iris,
  FUN = mean
)

print(average_measurements)


# ------------------------------------------------------------
# 4. VISUALISATION 1: HISTOGRAM
# DISTRIBUTION OF SEPAL LENGTH
# ------------------------------------------------------------

hist(
  iris$Sepal.Length,
  main = "Distribution of Sepal Length",
  xlab = "Sepal Length (cm)",
  ylab = "Frequency",
  col = "skyblue",
  border = "black",
  breaks = 15
)


# ------------------------------------------------------------
# 5. VISUALISATION 2: BOXPLOT
# PETAL LENGTH BY SPECIES
# ------------------------------------------------------------

boxplot(
  Petal.Length ~ Species,
  data = iris,
  main = "Petal Length by Iris Species",
  xlab = "Iris Species",
  ylab = "Petal Length (cm)",
  col = c("lightblue", "lightgreen", "pink")
)


# ------------------------------------------------------------
# 6. VISUALISATION 3: SCATTERPLOT
# PETAL LENGTH VS PETAL WIDTH
# ------------------------------------------------------------

plot(
  iris$Petal.Length,
  iris$Petal.Width,
  main = "Petal Length vs Petal Width",
  xlab = "Petal Length (cm)",
  ylab = "Petal Width (cm)",
  col = as.numeric(iris$Species),
  pch = 19
)

legend(
  "topleft",
  legend = levels(iris$Species),
  col = 1:3,
  pch = 19,
  title = "Species"
)


# ------------------------------------------------------------
# 7. VISUALISATION 4: BAR CHART
# NUMBER OF FLOWERS PER SPECIES
# ------------------------------------------------------------

species_count <- table(iris$Species)

barplot(
  species_count,
  main = "Number of Flowers by Species",
  xlab = "Species",
  ylab = "Number of Flowers",
  col = c("lightblue", "lightgreen", "pink")
)


# ------------------------------------------------------------
# 8. CORRELATION ANALYSIS
# ------------------------------------------------------------

cat("\n========== CORRELATION ANALYSIS ==========\n")

correlation <- cor(
  iris$Petal.Length,
  iris$Petal.Width
)

cat(
  "Correlation between petal length and width:",
  round(correlation, 3),
  "\n"
)


# ------------------------------------------------------------
# 9. IDENTIFY SPECIES WITH LONGEST PETALS
# ------------------------------------------------------------

cat("\n========== SPECIES COMPARISON ==========\n")

species_average <- aggregate(
  Petal.Length ~ Species,
  data = iris,
  FUN = mean
)

print(species_average)

longest_petal <- species_average[
  which.max(species_average$Petal.Length),
]

cat(
  "\nSpecies with the longest average petals:",
  as.character(longest_petal$Species),
  "\n"
)


# ------------------------------------------------------------
# 10. FINAL CONCLUSION
# ------------------------------------------------------------

cat("\n========== PROJECT CONCLUSION ==========\n")

cat("1. The Iris dataset contains 150 observations.\n")

cat("2. It contains three flower species:\n")
print(levels(iris$Species))

cat("3. The analysis explored sepal and petal measurements.\n")

cat("4. Four visualisations were created.\n")

cat("5. Petal length and petal width have a strong positive relationship.\n")

cat("6. The analysis identified the species with the longest average petals.\n")

cat("\n========== END OF PROJECT ==========\n")


# ------------------------------------------------------------
# 11. SAVE DATA ANALYSIS RESULTS
# ------------------------------------------------------------

write.csv(
  average_measurements,
  "iris_average_measurements.csv",
  row.names = FALSE
)

cat("\nAverage measurements saved to CSV successfully!\n")

