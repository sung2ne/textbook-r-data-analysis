library(magrittr)   # 또는 library(dplyr)

c(-4, 9, 16, -1, 25) %>%
  abs() %>%
  sqrt() %>%
  mean() %>%
  round(2)
# 3.42
