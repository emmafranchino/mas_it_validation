library(EGAnet)
library(readxl)

install.packages('devtools')
# devtools::install_github("hfgolino/EGAnet", ref = "2.1.1")

data <- read.csv("mas_it.csv", col_names=TRUE)

half_data <- read.csv("mas_it_first_half.csv")

wmt <- half_data
ega.wmt <- EGA(
  data = wmt, model = "glasso",
  plot.EGA = FALSE # no plot for CRAN checks
)

png("ega_analysis/test_metà.jpg")
boot.wmt <- bootEGA(
  data = wmt, iter = 500,
  type = "parametric", ncores = 2
)
# Standard item stability
wmt.is <- dimensionStability(boot.wmt)
dev.off()

# Compute entropy indices for empirical EGA
tefi(ega.wmt)

png("ega_analysis/first_half_stability.jpg")
boot.1 <- bootEGA(half_data, algorithm = "walktrap", model = "tmfg",  uni.method = "expand")
boot.1$stability$dimensionStability
dev.off()

## Fit comparison
tefi.compare(boot.1, base = boot.1$EGA$wc, comparison = sample(boot.1$EGA$wc))

# User-defined structure (with ⁠ EGA ⁠ object)
# tefi(ega.wmt, structure = c(rep(1, 5), rep(2, 5), rep(3, 8))

data_uva <- UVA(half_data) # redundancy analysis
print(data_uva)

# png("ega_analysis/stability_MAS_network.jpg")
png("ega_analysis/first_half_network.jpg")
data_boot <- bootEGA(half_data, seed = 1, corr = 'cor_auto', typicalStructure = TRUE, plot.typicalStructure = TRUE, legend.names = c("I", "II", "III", "IV"), iter = 500)
dev.off()

png("ega_analysis/test.jpg")
dimensionStability(data_boot)
dev.off()
