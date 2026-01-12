library(lavaan)
library(readxl)

data <- read_xlsx("mas_it_second_half.xlsx", col_names = TRUE)

cfa.model <- '
factor_1 =~ q1+q4+q5+q7+q8+q11+q12+q13+q14
factor_2 =~ q2+q3+q6+q9
factor_3 =~ q10+q15+q16+q17
factor_4 =~ q18+q19+q20+q21+q22+q23
'

cfa.est<-cfa(cfa.model, data = data)
capture.output(summary(cfa.est, fit = TRUE), file = "cfa_analysis/cfa_second_half_4_factors.txt")

names(data)
