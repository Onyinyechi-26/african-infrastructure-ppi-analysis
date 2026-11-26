# Private Participation in African Infrastructure

### Where capital flows — and where infrastructure needs remain

This project examines the evolution, geographic distribution and development-finance structure of infrastructure investment with private participation across Africa between 2000 and 2024.

Using project-level data from the **World Bank Private Participation in Infrastructure (PPI) Database** and country-level indicators from the **World Development Indicators (WDI)**, the analysis asks whether the expansion of private participation has translated into broader access to infrastructure capital across African economies — and whether investment is reaching markets with the largest infrastructure-access deficits.

The analysis finds that African PPI has expanded and shifted decisively toward renewable energy, while the geographic distribution of capital remains considerably more concentrated than project activity. Development-finance institutions participate disproportionately in lower-income and IDA markets, yet countries with the largest electricity and digital access deficits generally attract less PPI per capita.

> **Central finding:** Infrastructure need and historical PPI intensity are negatively associated across African economies. The Core Infrastructure Access Gap has a Spearman correlation of **−0.739** with cumulative PPI commitments per capita, and **19 of 50 economies** with complete access data combine above-median infrastructure need with below-median PPI intensity.

---

## Project Outputs

| Deliverable | Description |
|---|---|
| 📓 **[Full Python Analysis](Notebook/01_african_ppi_analysis.ipynb)** | End-to-end analysis covering data validation, PPI trends, renewable-energy transition, geographic concentration, development-finance participation, logistic regression, infrastructure-access gaps and robustness checks. |
| 📄 **[Policy Brief — PDF](Policy_Brief/African_Infrastructure_PPI_Policy_Brief.pdf)** | Five-page decision-oriented synthesis of the main findings and development-finance implications. |
| 📝 **[Policy Brief — DOCX](Policy_Brief/African_Infrastructure_PPI_Policy_Brief.docx)** | Editable version of the policy brief. |
| 🗃️ **[SQL Analysis](SQL/01_african_ppi_analysis.sql)** | Seven validated analytical queries using CTEs, joins, conditional aggregation and window functions. |
| 💾 **[SQLite Database](SQL/africa_ppi.db)** | Relational database containing the analysis-ready PPI and WDI tables used in the SQL analysis. |
| 📊 **[Processed Data](Data/Processed/)** | Five analysis-ready datasets covering investment records, projects, country-project exposures, WDI indicators and country-level infrastructure-need measures. |
| 📈 **[Figures](Output/figures/)** | Publication-ready figures used across the notebook and policy brief. |

---

## Research Questions

The project addresses four questions:

1. **How has private participation in African infrastructure evolved since 2000?**
2. **How geographically concentrated are projects and investment commitments?**
3. **Where do multilateral and bilateral development-finance institutions participate within the PPI market?**
4. **Is private participation aligned with the countries facing the largest infrastructure-access deficits?**

---

## Headline Findings

- **African PPI has become increasingly energy-led.** Energy accounts for **61.0%** of projects reaching financial close during 2000–2024 and **69.3%** during 2020–2024.

- **The energy project pipeline shifted sharply toward renewables.** Renewable technologies increased from **17.9% of new energy projects in 2005–2009 to 92.1% in 2020–2024**, driven primarily by solar PV.

- **Capital is more geographically concentrated than project activity.** The five largest recipient economies account for **58.0% of reported investment commitments**, while the five largest markets by project exposure account for **40.9% of project activity**.

- **Development finance is embedded in a substantial share of PPI.** Multilateral and/or bilateral support is present in **41.3% of projects** reaching financial close.

- **Development-finance participation is considerably more prevalent in lower-income markets.** Support is present in **55.0% of country-project exposures in low-income economies**, compared with **22.9% in upper-middle-income economies**.

- **The income gradient survives conditional analysis.** After accounting for sector, project type and financial-close period, the estimated odds of development-finance participation are approximately **5.1 times higher in low-income markets** and **4.4 times higher in lower-middle-income markets** than in upper-middle-income markets. Standard errors are clustered by underlying project.

- **Infrastructure need and private participation remain poorly aligned.** The Core Infrastructure Access Gap has a **Spearman correlation of −0.739** with cumulative PPI per capita.

- **Nineteen economies are classified as higher-need/lower-PPI markets.** These represent potential PPI alignment gaps for further diagnosis rather than estimates of monetary financing gaps.

---

# Analytical Findings

## 1. African PPI has become increasingly energy-led

The composition of African PPI changed substantially over the study period.

Energy represents **445 of the 729 projects** reaching financial close during 2000–2024, equivalent to approximately **61.0%** of the project sample.

The sector became even more dominant in the most recent period:

| Financial-close period | ICT | Energy | Transport | Water & sewerage | Municipal solid waste |
|---|---:|---:|---:|---:|---:|
| 2000–2004 | 25.5% | 33.0% | 33.0% | 8.5% | 0.0% |
| 2005–2009 | 13.8% | 38.6% | 34.5% | 13.1% | 0.0% |
| 2010–2014 | 5.8% | 79.2% | 8.3% | 4.2% | 2.5% |
| 2015–2019 | 3.6% | 73.2% | 10.7% | 3.0% | 9.5% |
| 2020–2024 | 10.9% | **69.3%** | 13.4% | 5.0% | 1.5% |

This means growth in PPI project activity should not be interpreted as uniform expansion across infrastructure services. Much of the recent project pipeline is concentrated in energy.

![Sector composition of new PPI projects](Output/figures/ppi_sector_composition_over_time.png)

---

## 2. The energy portfolio shifted decisively toward renewables

The technology composition of energy PPI changed even more dramatically.

Renewables represented only **17.9% of new energy projects in 2005–2009**, compared with:

- **70.5%** in 2010–2014
- **87.0%** in 2015–2019
- **92.1%** in 2020–2024

Solar PV accounts for **184 projects**, making it the largest individual technology in the energy sample.

![Renewable energy transition](Output/figures/energy_ppi_transition.png)

The shift is visible in reported capital commitments as well as project counts. Renewable-energy projects account for approximately **USD 51.1 billion** in reported commitments, compared with **USD 20.6 billion** for fossil-fuel projects.

However, median reported project investment is lower for renewable projects:

- Renewable: **USD 76.5 million**
- Fossil fuel: **USD 132.9 million**

The transition therefore reflects not only a change in technology but also a proliferation of comparatively smaller renewable projects. The analysis does not establish whether this difference results from technology economics, financing structures, project design or other factors.

---

## 3. PPI capital remains geographically concentrated

Private participation has reached a broad range of African economies, but access to large investment commitments remains uneven.

The largest recipients of reported PPI commitments during the study period are:

| Country | Reported commitments | Share of reported PPI |
|---|---:|---:|
| South Africa | USD 29.6 bn | 20.4% |
| Egypt | USD 17.4 bn | 12.0% |
| Morocco | USD 14.7 bn | 10.1% |
| Nigeria | USD 14.1 bn | 9.7% |
| Ghana | USD 8.6 bn | 5.9% |

Together:

- **Top 1:** 20.4%
- **Top 3:** 42.4%
- **Top 5:** 58.0%
- **Top 10:** 75.1%

The overall investment HHI is approximately **885**, compared with **567** for project exposure.

This distinction matters: projects are geographically more dispersed than the capital committed to them.

![Geographic concentration of PPI](Output/figures/ppi_geographic_concentration.png)

The pattern also changes over time. In 2020–2024, investment HHI fell to approximately **980**, while project-exposure HHI declined to approximately **398**.

This suggests that recent PPI activity has reached a broader set of markets, but large investment commitments remain more geographically concentrated than project participation.

A sensitivity analysis excluding the largest investment records produces only modest changes in the overall investment HHI, indicating that concentration is not explained solely by a small number of mega-projects.

---

## 4. Development finance is embedded in African PPI

Development-finance institutions participate in a substantial share of projects involving private participation.

Of the 729 projects reaching financial close during 2000–2024:

- **35.4%** received multilateral support
- **20.2%** received bilateral support
- **41.3%** received at least one of the two
- **14.3%** received both

Participation differs substantially across sectors.

| Sector | Any development-finance support |
|---|---:|
| Energy | **50.3%** |
| ICT | 35.4% |
| Transport | 27.2% |
| Water & sewerage | 25.5% |
| Municipal solid waste | 0.0% |

Development-finance participation is therefore particularly prevalent in the energy PPI market.

---

## 5. Development-finance participation rises as income falls

The relationship with country income is even more pronounced.

Among country-project exposures:

| Income group | Multilateral | Bilateral | Any support |
|---|---:|---:|---:|
| Low income | 47.7% | 21.1% | **55.0%** |
| Lower middle income | 41.8% | 23.4% | **47.4%** |
| Upper middle income | 19.4% | 8.5% | **22.9%** |

![Development-finance support by income](Output/figures/development_finance_support_by_income.png)

IDA classification shows a similar pattern:

- **IDA:** 54.5%
- **Blended:** 36.4%
- **Non-IDA:** 34.2%

The relationship also persists within the energy sector. Development-finance support is present in **65.3% of energy project exposures in IDA economies**, compared with **39.4% in non-IDA economies**.

This reduces the likelihood that the aggregate income gradient is simply a consequence of different sector compositions across income groups.

---

## 6. Conditional analysis confirms the income gradient

A logistic regression tests whether the relationship between income classification and development-finance participation remains after accounting for observable project characteristics.

### Model

The dependent variable equals one when a country-project exposure receives multilateral and/or bilateral support.

The model controls for:

- income group
- infrastructure sector
- project type
- five-year financial-close period

Because cross-border projects can generate multiple country-project exposures, standard errors are **clustered by underlying project ID**.

### Results

Relative to upper-middle-income economies:

- Low-income project exposures have approximately **5.14 times the odds** of receiving development-finance support.
- Lower-middle-income project exposures have approximately **4.37 times the odds**.

Both relationships are statistically significant at **p < 0.001**.

Adjusted predicted probabilities are approximately:

| Income group | Adjusted probability of support |
|---|---:|
| Low income | **52.5%** |
| Lower middle income | **49.3%** |
| Upper middle income | **22.6%** |

The result indicates that the income gradient is not explained solely by broad differences in sector, project type or period.

The estimates remain observational and should not be interpreted as evidence that lower income causes development-finance participation.

---

# Infrastructure Need and PPI Alignment

## 7. Measuring infrastructure-access need

The project links PPI activity to 2024 infrastructure-access indicators from the World Development Indicators.

Two dimensions are used:

**Electricity deficit**

> 100 − share of population with access to electricity

**Digital deficit**

> 100 − share of individuals using the Internet

Among the 50 economies with both indicators available in 2024, the two deficits are strongly related:

- Pearson correlation: **0.845**
- Spearman correlation: **0.850**

The indicators are standardized and averaged to create a **Core Infrastructure Access Gap**.

The index is intended as a broad access diagnostic rather than a comprehensive measure of infrastructure need. It does not capture transport quality, reliability, affordability, water and sanitation conditions, logistics performance or infrastructure maintenance requirements.

---

## 8. Higher infrastructure need is associated with lower PPI intensity

The project's strongest cross-country result is the negative relationship between infrastructure-access deficits and historical PPI intensity.

The Core Infrastructure Access Gap has:

- Pearson correlation with cumulative PPI per capita: **−0.618**
- Spearman correlation: **−0.739**
- Correlation with log PPI per capita: **−0.730**

Countries with larger infrastructure-access deficits therefore tend to rank lower in cumulative PPI commitments per person.

### Signature finding

![Infrastructure need and PPI alignment](Output/figures/infrastructure_need_ppi_typology.png)

Countries are classified relative to the cross-country medians of:

- Core Infrastructure Access Gap
- cumulative PPI commitments per capita

The resulting typology contains:

| Classification | Economies |
|---|---:|
| Higher need / lower PPI | **19** |
| Higher need / higher PPI | 6 |
| Lower need / higher PPI | 19 |
| Lower need / lower PPI | 6 |

The **higher-need/lower-PPI** group includes economies such as Chad, Burundi, Central African Republic, Malawi, Niger, Democratic Republic of Congo, Madagascar, Uganda, Burkina Faso, Sierra Leone and Ethiopia.

The Central African Republic represents an especially stark case: its 2024 electricity deficit is **81.8 percentage points** and its digital deficit **86.2 percentage points**, while no qualifying PPI activity is observed in the 2000–2024 sample.

The classification should not be interpreted as a ranking of investment priorities. Countries close to the median thresholds differ substantially from the most extreme cases.

Instead, the typology identifies a set of markets for **further diagnostic analysis**.

---

## 9. The alignment gap persists within corresponding sectors

The broad result is not solely an artifact of comparing total PPI with a composite infrastructure-access measure.

When infrastructure need is matched with the corresponding investment sector:

**Electricity deficit vs energy PPI per capita**

- Pearson: **−0.496**
- Spearman: **−0.456**

**Digital deficit vs ICT PPI per capita**

- Pearson: **−0.443**
- Spearman: **−0.417**

The sector-specific relationships are more moderate than the composite relationship but point in the same direction.

Higher electricity and digital access deficits are generally associated with lower historical private-participation intensity in the corresponding infrastructure sectors.

---

# Development-Finance Implications

The evidence suggests that the central challenge is not simply increasing the aggregate volume of private infrastructure investment in Africa.

## 1. Move beyond aggregate mobilization targets

Additional private capital concentrated in already established markets can increase total PPI without materially improving the geographic alignment between infrastructure finance and infrastructure need.

Measures of mobilization should therefore be complemented by indicators of:

- geographic reach
- sector diversification
- infrastructure-access need
- participation in constrained markets

## 2. Diagnose constraints in higher-need/lower-PPI markets

The 19-country typology should be treated as a **diagnostic starting point**, not an investment ranking.

For these markets, the next analytical question is why viable private participation remains limited.

Potential constraints include:

- project preparation
- regulatory credibility
- revenue models
- market size
- political and commercial risk
- currency and financing risk
- institutional capacity
- availability of bankable projects

Different constraints require different financing responses.

## 3. Treat development finance as part of the market architecture

The substantially higher prevalence of multilateral and bilateral participation in lower-income and IDA markets suggests that private participation in more constrained environments frequently occurs alongside additional institutional support.

The relevant policy question is therefore not simply how public or development finance can be replaced by private capital.

A more useful question is:

> **Which combination of public finance, development finance, risk mitigation and private capital can make socially valuable infrastructure investable where private participation is appropriate?**

## 4. Avoid assuming that PPI is appropriate everywhere

Low historical PPI does not necessarily represent policy failure.

Some infrastructure services may require predominantly public or concessional financing because of affordability constraints, public-good characteristics or weak commercial revenue models.

The objective should therefore be to expand the set of markets and projects where private participation is **economically appropriate and developmentally additional**, rather than maximizing PPI across every country and sector.

---

# Data and Analytical Design

## Data Sources

### World Bank Private Participation in Infrastructure Database

The PPI database provides project-level information on infrastructure projects involving private participation, including:

- country
- financial-close year
- infrastructure sector and subsector
- project type
- reported investment commitments
- project status
- technology
- multilateral support
- bilateral support
- PPP classification

The raw dataset contains **11,640 records and 9,370 unique project IDs** globally.

The African analysis covers projects and investment activity during **2000–2024**.

### World Development Indicators

WDI indicators are retrieved programmatically through the World Bank API for the 52-economy African universe.

Indicators include:

| Indicator | WDI code |
|---|---|
| Population | `SP.POP.TOTL` |
| GDP | `NY.GDP.MKTP.CD` |
| GDP per capita | `NY.GDP.PCAP.CD` |
| Electricity access | `EG.ELC.ACCS.ZS` |
| Individuals using the Internet | `IT.NET.USER.ZS` |

The resulting WDI panel contains **1,300 country-year observations** covering 52 economies from 2000 to 2024.

---

## Units of Analysis

The project preserves several analytical units rather than treating each raw row as an independent project.

### Investment-record level

Used to analyze investment commitments over time.

A project may contain multiple investment records corresponding to additional investment in later years.

### Project level

Used to analyze unique projects reaching financial close.

The final sample contains **729 distinct African projects reaching financial close during 2000–2024**.

### Country-project exposure level

Cross-border projects can appear in multiple economies.

A separate country-project dataset contains **778 country-project exposures representing 729 underlying projects**.

This dataset is used for country-context and development-finance analysis.

### Country level

The country-level dataset combines cumulative PPI activity with 2024 infrastructure-access and socioeconomic indicators.

---

# Methods

The project combines descriptive, statistical and relational analysis.

### Python

Used for:

- data validation and restructuring
- categorical-label recovery
- project/investment unit construction
- investment and sector analysis
- HHI concentration measures
- renewable-energy classification
- development-finance analysis
- logistic regression
- clustered standard errors
- infrastructure-access index construction
- correlation and robustness analysis
- publication-quality figures
- WDI API integration

### SQL / SQLite

The processed datasets are loaded into a relational SQLite database.

The accompanying SQL analysis contains seven validated queries demonstrating:

- CTEs
- `CASE WHEN`
- conditional aggregation
- `COUNT(DISTINCT ...)`
- `LEFT JOIN`
- `CROSS JOIN`
- `COALESCE`
- window functions
- `RANK() OVER (...)`
- cumulative `SUM() OVER (...)`
- investment normalization

The SQL queries independently reproduce several central findings from the Python analysis.

---

# Repository Structure

```text
.
├── README.md
│
├── Data
│   ├── Processed
│   │   ├── africa_ppi_country_project_exposures_2000_2024.csv
│   │   ├── africa_ppi_infrastructure_need_country_summary.csv
│   │   ├── africa_ppi_investment_records_2000_2024.csv
│   │   ├── africa_ppi_new_projects_2000_2024.csv
│   │   └── africa_wdi_panel_2000_2024.csv
│   │
│   └── Raw
│       └── 2024-PPI-Full-DTA.dta
│
├── Notebook
│   └── 01_african_ppi_analysis.ipynb
│
├── Output
│   └── figures
│       ├── development_finance_support_by_income.png
│       ├── energy_ppi_transition.png
│       ├── infrastructure_need_ppi_typology.png
│       ├── ppi_geographic_concentration.png
│       └── ppi_sector_composition_over_time.png
│
├── Policy_Brief
│   ├── African_Infrastructure_PPI_Policy_Brief.pdf
│   └── African_Infrastructure_PPI_Policy_Brief.docx
│
└── SQL
    ├── 01_african_ppi_analysis.sql
    └── africa_ppi.db
```

---

# Processed Datasets

Five analysis-ready datasets are exported.

| Dataset | Purpose |
|---|---|
| `africa_ppi_investment_records_2000_2024.csv` | Investment-record analysis |
| `africa_ppi_new_projects_2000_2024.csv` | Unique projects reaching financial close |
| `africa_ppi_country_project_exposures_2000_2024.csv` | Country-project and development-finance analysis |
| `africa_ppi_infrastructure_need_country_summary.csv` | Country PPI intensity, access gaps and typology |
| `africa_wdi_panel_2000_2024.csv` | Annual WDI panel for 52 African economies |

---

# Reproducibility

The full analytical workflow is documented in the **[Jupyter notebook](Notebook/01_african_ppi_analysis.ipynb)**, including data preparation, World Bank API retrieval, statistical analysis, robustness checks, figure generation and processed-data exports.

The accompanying **[SQL script](SQL/01_african_ppi_analysis.sql)** reproduces selected findings using the analysis-ready SQLite database.

---

# Limitations

Several limitations are important when interpreting the results.

### PPI is not total infrastructure investment

The PPI database captures qualifying projects involving private participation. It does not represent all infrastructure investment undertaken through governments, state-owned enterprises, development institutions or purely public financing arrangements.

### Reported commitments are not equivalent to private capital mobilized

Reported project investment commitments may contain both public and private financing components.

The analysis therefore does not interpret total reported commitments as the amount of private capital mobilized.

### Investment reporting is incomplete

Project-level investment coverage is approximately **89.5%** and varies by sector, project type and period.

Investment-value trends are therefore interpreted alongside project counts and reporting coverage.

### Infrastructure need is multidimensional

The Core Infrastructure Access Gap captures electricity and digital access.

It does not measure all dimensions of infrastructure need, including transport connectivity, infrastructure quality, reliability, affordability, water and sanitation conditions or maintenance requirements.

### The country typology is relative

The higher-need/lower-PPI classification uses cross-country median thresholds.

It identifies potential alignment gaps within the sample rather than estimating monetary infrastructure financing gaps.

### Results are observational

The logistic regression and cross-country correlations identify conditional associations rather than causal effects.

Unobserved differences in regulatory quality, political and macroeconomic risk, project preparation, financing structures, institutional capacity and market conditions may influence the observed relationships.

---

# Technology Stack

**Python**

`pandas` · `NumPy` · `Matplotlib` · `statsmodels` · `requests`

**SQL**

SQLite · CTEs · joins · conditional aggregation · window functions

**Data**

World Bank PPI Database · World Development Indicators API

**Outputs**

Jupyter Notebook · SQLite database · SQL analysis · policy brief · publication-ready figures

---

# Key Takeaway

African infrastructure investment with private participation expanded substantially between 2000 and 2024 and underwent a major transition toward renewable energy.

However, the expansion remains uneven.

Large investment commitments are more geographically concentrated than project participation, development-finance institutions remain particularly prevalent in lower-income markets, and economies with the largest infrastructure-access deficits generally attract less PPI per person.

The evidence therefore suggests that the central challenge is not simply increasing the aggregate volume of private infrastructure investment.

It is expanding the range of countries and infrastructure services in which viable investment can occur while identifying the appropriate combination of **public finance, development finance, risk mitigation and private capital** for different market contexts.

---

## Data Sources

- **World Bank Private Participation in Infrastructure (PPI) Database**
- **World Bank World Development Indicators (WDI)**

---

## Author

**Onyinyechi Christiana Onyia**

M.S. Business Analytics  
Arizona State University

Research interests: economic development, development finance, infrastructure investment, public policy and applied data analytics.