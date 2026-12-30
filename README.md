# dotprices

Compare the same road work item across states in R. The December 21, 2026 snapshot contains 472 state and pay item combinations in 21 states. Each row gives the median and middle half of winning bid unit prices in US dollars.

Build from the repository root with `R CMD INSTALL .`. Then run the example to see why the unit matters for aggregate base in Texas.

```r
library(dotprices)
subset(dot_prices, state == "TX" & item_name == "Aggregate Base",
       select = c(unit, p25_usd, median_usd, p75_usd))
?dot_prices
```

[VelocityBids](https://www.velocitybids.ai/unit-prices) published the [source CSV and methodology](https://github.com/deep-velocity/public-bid-benchmarks/tree/e457263) in release 2026-12-21-r2 under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). This package converts the CSV to an R data frame without changing the observations.
