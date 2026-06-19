
library(tidyquant)
library(tidyverse)
library(scales)
library(patchwork)
library(corrplot)   # 상관계수 히트맵

# 데이터 수집
tickers <- c("AAPL", "MSFT", "GOOGL", "SPY")

portfolio_raw <- tq_get(
  tickers,
  get  = "stock.prices",
  from = "2022-01-01",
  to   = "2024-12-31"
)

# 일일 수익률 계산
portfolio_returns <- portfolio_raw |>
  group_by(symbol) |>
  tq_transmute(
    select     = adjusted,
    mutate_fun = periodReturn,
    period     = "daily",
    col_rename = "daily_return"
  )

glimpse(portfolio_returns)
