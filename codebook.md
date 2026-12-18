# Codebook: dengue vaccine search queries

Unit of analysis: one Google Trends search query. Assign one primary code per query.

| Code | Definition | Examples |
|---|---|---|
| EXISTENCE | Asks whether a dengue vaccine exists | hay vacuna para el dengue; is there a dengue vaccine |
| LOCATION | Names a country, city or place to get vaccinated or travel to | vacuna dengue argentina; vacuna dengue caba |
| ELIGIBILITY | Who can get it: age, adults, doses | vacuna contra el dengue para adultos |
| AVAILABILITY | Approval, brand or access: FDA, Qdenga, Takeda, "available" | qdenga vaccine |
| SAFETY | Risks, side effects, antibody-dependent enhancement | (none yet) |
| DISEASE | About dengue itself, not the vaccine | que es el dengue; what is dengue |
| GENERIC | Mentions the vaccine with no further detail | vacuna contra dengue; dengue vaccine |
| NOISE | Unrelated to dengue; excluded from analysis | mpox; application programming interface |

## Context rule
In the U.S. context, where no dengue vaccine is available, a generic vaccine search
(e.g., "vacuna contra dengue") is coded EXISTENCE: the reviewer reads it as an implied
question about whether a vaccine exists. This is a latent (interpretive) coding choice;
under manifest coding these queries would be GENERIC.

## Decisions log
- 2026-12-18: Duplicate download of top queries moved to data/_duplicados.
- 2026-12-18: Manual coding of 14 Spanish queries (M. Fernández). Context rule applied to generic searches.
