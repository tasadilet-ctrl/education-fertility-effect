# Effect of Education on Fertility

Econometrics group project (Group 8) investigating how women's educational attainment affects completed fertility in the U.S., using 1990 IPUMS USA census microdata.

**Abstract:** Multiple regression analysis shows a moderately negative relationship between education and fertility — women with higher education have fewer children, while those with lower education have more. An extensive set of controls (income, age, marital status, employment, disability, race, urban/rural residence, family size) was included to mitigate omitted variable bias. The preferred model, incorporating all controls, finds the effect of education on fertility to be real but small — suggesting pro-natalist policy should focus on broader issues like work-family balance rather than education alone.

## Contents

- [`Group8-2.pdf`](Group8-2.pdf) — the full write-up: literature review, methodology, results, and discussion
- [`00003dofile.do`](00003dofile.do) — Stata do-file: data cleaning, dummy/interaction variable construction, OLS regressions with robust SEs, heteroskedasticity diagnostics (Breusch-Pagan, White test), a Chow test, and a linear probability model robustness check

## Data

Built on an IPUMS USA extract (1990 census, `usa_00003.dta`) plus a cleaned derivative (`usa_cleaned.dta`). Neither is included in this repo — IPUMS microdata redistribution isn't permitted under its terms of use. To reproduce, pull a comparable extract from [IPUMS USA](https://usa.ipums.org/usa/) (variables used: `chborn`, `educd`, `empstat`, `disabwrk`, `ftotinc`, `age`, `sex`, `marst`, `race`, `urban`) and run `00003dofile.do` against it.
