
library(tidyquant)
library(tidyverse)
library(TTR)   # SMA(), EMA(), RSI(), MACD() 제공

# 애플 데이터 수집
aapl <- tq_get(
  "AAPL",
  get  = "stock.prices",
  from = "2023-01-01",
  to   = "2024-12-31"
)

# SMA 계산: 20일 단기, 60일 중기, 120일 장기
aapl_sma <- aapl |>
  arrange(date) |>
  mutate(
    sma_20  = SMA(adjusted, n = 20),
    sma_60  = SMA(adjusted, n = 60),
    sma_120 = SMA(adjusted, n = 120)
  )

head(aapl_sma |> select(date, adjusted, sma_20, sma_60, sma_120), 25)
