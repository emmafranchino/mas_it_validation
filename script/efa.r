library(foreign)
library(psych)
library(lattice)
library(ltm)
library(readxl)

citation("pkgname")
install

df_fit <- read_xlsx('mas_it_first_half.xlsx', col_names = TRUE)


# Since the data is not normally distributed, then we usse Principal Factor Analysis (PAF)

mardia(df_fit)
KMO(df_fit)    # MSA says that the correlation matrix is "Marvelous" (0.92). So it is worthwile to analyse a correlation matrix or not.

cortest.bartlett(df_fit)   #p-value < 0.05, items are correlated.

## NUMBER OF FACTOR

#1)
scree = scree(df_fit)
print(scree)     # The number of factors is 1 according to this df_fit (n=260). The second item eigen value = 0.77 (< 1).

#2)
parallel = fa.parallel(df_fit, fm="pa", fa="fa")
print(parallel)     #With this method, the number of factor is 2. Plot against randomly generated data.

#3)
vss(df_fit)   # non facciamolo

###### Run EFA -> PAF with oblimin

fa = fa(df_fit, nfactors = 4, fm="pa", rotate="oblimin"), file = 'efa_analysis/efa_results.txt'
print(fa, cut=0.3, digits = 3)        #Q47_5, Q47_1, Q_47_8 -> double factor loading, complexity almost 2                                                               -> remove
#correlations (PA1 <-> PA2) 0.774 < 0.85 = factors are distinguished from each other

fit <- factanal(df_fit, factors=2, rotation="promax")
fit

  alpha_PA1_EFA0 <- cronbach.alpha(subset(df_fit, select = c(Q47_1,Q47_2,Q47_3,Q47_4)))
  alpha_PA2_EFA0 <- cronbach.alpha(subset(df_fit, select = c(Q47_5,Q47_6,Q47_7,Q47_8)))

  print(alpha_PA1_EFA0)
  print(alpha_PA2_EFA0)