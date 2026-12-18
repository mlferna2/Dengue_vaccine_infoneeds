# What do people in the U.S. ask about the dengue vaccine?

**A pilot social listening study using Google Trends, qualitative coding and R**

Marina L. Fernández, MPH · December 2026

![Dengue vaccine: U.S. vs Argentina](figures/Infografia_3_Dengue_vacuna_US_vs_Argentina.png)

## Why this project

Friends in the United States often ask me about dengue in Argentina and whether they can get vaccinated before visiting. This project checks whether those questions show up in public search data, and whether official information answers them.

The context makes the question relevant. No dengue vaccine is currently available to U.S. travelers, while Argentina offers Qdenga through a targeted public strategy and the private sector.

## Research questions

1. What do Spanish speakers in the U.S. search for when they look up the dengue vaccine?
2. Which information needs (existence, location, eligibility, safety) appear most often?
3. How well does official information from the U.S. and Argentina answer those needs?

## Data

| Source | What | Period |
|---|---|---|
| Google Trends | Related queries and topics for "vacuna dengue" and "dengue vaccine", United States | Dec 2021 – Dec 2026, downloaded 2026-12-18 |
| CDC, AAP | U.S. dengue vaccine status and traveler guidance | Accessed Dec 2026 |
| Argentina Ministry of Health, ANMAT | Vaccine approval, target population, schedule | Accessed Dec 2026 |

Raw downloads are kept unchanged in `data/raw/`. A duplicate download was moved to `data/_duplicados/` and logged.

## Methods

1. **Query collection.** Related queries for "vacuna dengue" (U.S., past 5 years) were downloaded from Google Trends: 14 distinct queries.
2. **Codebook.** Eight codes describe the information need behind each query: EXISTENCE, LOCATION, ELIGIBILITY, AVAILABILITY, SAFETY, DISEASE, GENERIC and NOISE. Definitions, examples and decisions are in [`codebook.md`](codebook.md).
3. **Automated coding in R.** A keyword-rule classifier (`analysis/01_code_and_plot_queries.R`) assigned a first code to each query.
4. **Manual review.** Each query was read and coded by the author. The manual code overrides the automated one, and agreement between the two is reported.
5. **Context rule.** Because no vaccine is available in the U.S., generic vaccine searches were coded as EXISTENCE (an implied question about whether a vaccine exists). This interpretive choice is documented in the codebook.
6. **Communication.** Findings and official guidance were turned into three infographics for a general audience.

## Findings

![Queries by code](figures/01_queries_by_code_spanish.png)

| Code | Queries | Summed search interest* |
|---|---|---|
| EXISTENCE | 10 | 514 |
| LOCATION | 2 | 10 |
| DISEASE | 1 | 8 |
| ELIGIBILITY | 1 | 6 |

\*Search interest is a relative index (0–100); totals are used only to compare themes within the same download.

- **Whether a vaccine exists is the main information need.** Ten of 14 queries were coded EXISTENCE, three of them asking explicitly ("hay vacuna para el dengue", "existe vacuna para el dengue").
- **Argentina is a reference point.** "vacuna dengue argentina" and "vacuna dengue caba" appear as breakout searches, suggesting people look for vaccination there.
- **Eligibility questions are emerging.** "vacuna contra el dengue para adultos" is a breakout query.
- **Automated coding alone misses context.** Keyword rules agreed with manual review in 50% of queries (7/14). All disagreements came from generic searches coded EXISTENCE under the context rule.

An exploratory look at English-language queries ("dengue vaccine") showed rising searches for "is there a dengue vaccine", "dengue vaccine for adults", Qdenga and the FDA, plus safety-related topics such as antibody-dependent enhancement. These have not yet been coded.

## Information gap

| | United States | Argentina |
|---|---|---|
| Vaccine available? | No, for travelers | Yes, with limits |
| Vaccine | Dengvaxia discontinued; Qdenga not approved | Qdenga (Takeda), approved by ANMAT in 2023 |
| Who can get it | No one, for now | Free for ages 15–39 in priority areas; also private |
| Doses | — | 2 doses, 3 months apart; protection ~2 weeks after dose 2 |

People keep asking whether a vaccine exists, and the answer depends on the country. A traveler starting the Argentine schedule now would not be fully protected for about 3.5 months, which official traveler messaging does not make obvious.

## Limitations

- **Pilot scale:** 14 queries, one search term, one download.
- **Google Trends is relative and sampled:** it shows interest, not numbers of people, and low-volume terms return zeros.
- **Single coder:** intercoder reliability with a second coder (Cohen's kappa) is a next step.
- **Interpretive coding:** the context rule raises the EXISTENCE count; under manifest coding, six of those queries would be GENERIC.

## Next steps

- Code the English-language queries and compare both audiences.
- Add news coverage from Media Cloud with Boolean queries.
- Recode a sample with a second coder and report Cohen's kappa.

## Repository structure

```
├── README.md
├── codebook.md                   codes, definitions, context rule, decisions log
├── analysis/
│   └── 01_code_and_plot_queries.R
├── data/
│   ├── raw/vacuna_dengue/        Google Trends downloads, unchanged
│   ├── coded/                    manual codes, automated codes, summary
│   └── _duplicados/              duplicate download (logged)
└── figures/                      chart and infographics
```



## Sources

- CDC. [Dengue Vaccine](https://www.cdc.gov/dengue/hcp/vaccine/index.html).
- CDC. [Areas with Risk of Dengue](https://www.cdc.gov/dengue/areaswithrisk/around-the-world.html).
- American Academy of Pediatrics. [Dengue](https://www.aap.org/en/patient-care/dengue/).
- Ministerio de Salud de la Nación, Argentina. [Recomendaciones para viajeros ante el aumento regional de casos de dengue](https://www.argentina.gob.ar/node/523623) (Dec 4, 2026).
- Ministerio de Salud de la Nación, Argentina. [Distribución de 170.000 dosis de la vacuna contra el dengue](https://www.argentina.gob.ar/node/490259) (2026).
- Google Trends. [Explore: "vacuna dengue" vs "dengue vaccine", U.S., past 5 years](https://trends.google.com/explore?geo=US&date=today%205-y&q=vacuna%20dengue,dengue%20vaccine).

*General information, not medical advice.*
