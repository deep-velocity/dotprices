library(dotprices)
data(dot_prices)
d <- dot_prices
stopifnot(nrow(d) == 472L, ncol(d) == 15L, length(unique(d$state)) == 21L,
          length(unique(d$item_slug)) == 74L,
          all(d$p25_usd <= d$median_usd & d$median_usd <= d$p75_usd),
          !anyDuplicated(d[c("state","item_slug","unit")]))
