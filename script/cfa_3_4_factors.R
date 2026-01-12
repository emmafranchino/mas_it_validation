library(lavaan)
library(readxl)

path_analysis_mas <- "/Users/emma/projects/analysis_mas"

data <- read.csv("/Users/emma/projects/analysis_mas/out/splitted_df/mas_it_second_half.csv")

cfa_model_3_factors <- "
factor_1 =~ q1+q4+q5+q7+q8+q11+q12+q13+q14+q15+q16+q17
factor_2 =~ q2+q3+q6+q9+q10
factor_4 =~ q18+q19+q20+q21+q22+q23
"

cfa_3_factors <- cfa(cfa_model_3_factors, data = data)
capture.output(summary(cfa_3_factors, fit = TRUE), file = paste0(path_analysis_mas, "/cfa_analysis/cfa_second_half_3_factors.txt"))

cfa_model_4_factors <- '
factor_1 =~ q1+q4+q5+q7+q8+q11+q12+q13+q14
factor_2 =~ q2+q3+q6+q9
factor_3 =~ q10+q15+q16+q17
factor_4 =~ q18+q19+q20+q21+q22+q23
'

cfa_4_factors <- cfa(cfa_model_4_factors, data = data)
capture.output(summary(cfa_4_factors, fit = TRUE), file = paste0(path_analysis_mas, "/cfa_analysis/cfa_second_half_4_factors.txt"))

names(data)