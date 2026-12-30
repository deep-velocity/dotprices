\name{dot_prices}
\alias{dot_prices}
\docType{data}
\title{State DOT Winning Bid Unit Prices}
\description{Published quartiles for state transportation department pay items.
Each row covers one state, item and unit in the December 21, 2026 snapshot.}
\usage{dot_prices}
\format{A data frame with 472 rows and 15 columns.
\describe{
  \item{state}{Two-letter state abbreviation.}
  \item{category}{Item family.}
  \item{item_name}{Pay item label.}
  \item{item_slug}{Identifier for the item and unit.}
  \item{unit}{Unit code from the release.}
  \item{p25_usd, median_usd, p75_usd}{Lower quartile, median and upper quartile in US dollars per unit.}
  \item{national_median_usd}{National reference median in dollars per unit.}
  \item{states_reporting}{Reporting states before state publication thresholds.}
  \item{line_count_band}{Range of underlying priced lines.}
  \item{period_months}{Length of the rolling window in months.}
  \item{latest_letting_month}{First day of the latest letting month, as a character string.}
  \item{trade_slug}{Trade identifier.}
  \item{velocitybids_unit_prices_url}{State benchmark page.}
}}
\details{The 21 states cover 74 pay items. State cells require 30 priced lines,
10 lettings and five bidders where names are published. Compare like units.
Missing combinations have no published value.}
\source{VelocityBids, US State and Local Public Bid Benchmarks, 2026-12-21-r2,
\url{https://github.com/deep-velocity/public-bid-benchmarks/tree/e457263}.}
\examples{
data(dot_prices)
subset(dot_prices, state == "TX" & item_name == "Aggregate Base",
       select = c(unit, p25_usd, median_usd, p75_usd))
}
\keyword{datasets}
