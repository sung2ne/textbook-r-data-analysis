
library(tidyquant)
library(tidyverse)
library(lubridate)
library(scales)

# 데이터 수집 (Ch 01에서 이어짐)
stocks_tbl <- tq_get(
  c("AAPL", "MSFT", "GOOGL"),
  get  = "stock.prices",
  from = "2022-01-01",
  to   = "2024-12-31"
)

# 방법 1: 직접 계산 (dplyr)
aapl_ret <- stocks_tbl |>
  filter(symbol == "AAPL") |>
  arrange(date) |>
  mutate(
    daily_return = (adjusted - lag(adjusted)) / lag(adjusted)
  ) |>
  drop_na(daily_return)

head(aapl_ret |> select(date, adjusted, daily_return))
