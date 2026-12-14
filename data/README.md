# Data

All data are anonymised. Participant IDs are arbitrary codes.

## Files

### `raw_data.csv`
Property responses as written by participants. Input for the FACT notebook.

| Column | Description |
|---|---|
| `concept` | Concept the participant was asked about |
| `participant` | Anonymous participant ID |
| `property` | Property written by the participant |

### `fact_coded_properties.csv`
Responses after automatic coding with FACT. Input for `analysis.Rmd`.

| Column | Description |
|---|---|
| `Unnamed: 0` | Row index written by pandas (not used) |
| `concept` | Concept |
| `participant` | Anonymous participant ID |
| `property` | Original response |
| `property_norm` | Response after light normalisation (lower case, no punctuation or stopwords) |
| `code` | FACT code. Codes are shared across concepts: the same code groups similar properties wherever they appear. Used for all analyses |

### `concept_domains.xlsx`
Theoretical domain of each concept.

| Column | Description |
|---|---|
| `Concept` | Concept |
| `Cluster` | Domain: *Core sensory-based nature concepts*, *Ecological & environmental science concepts* or *Socio-economic & political-environmental concepts* |

## Variables computed in the analysis (Table 1 of the paper)

All variables are computed per concept.

| Dimension | Variable | Notation | Meaning |
|---|---|---|---|
| Sampling effort | Contributing participants | T | Participants who produced valid properties for the concept |
| Sampling effort | Total property mentions | U | Total coded property responses for the concept |
| Repertoire extent | Observed property richness | S_obs | Number of distinct coded properties |
| Repertoire extent | Estimated total property richness | Chao2BC | Estimated number of properties that would emerge with more sampling (Lagos et al., 2026) |
| Recurrence | Recurrent property richness | S_cut | Distinct properties mentioned by at least three participants |
| Recurrence | Recurrent core proportion | S_cut / S_obs | Share of the observed repertoire made of recurrent properties |
| Low-frequency content | One-off property count | Q1 | Properties mentioned by exactly one participant |
| Low-frequency content | Twice-mentioned property count | Q2 | Properties mentioned by exactly two participants |
| Low-frequency content | Rare-property proportion | (Q1 + Q2) / S_obs | Share of the repertoire in the low-frequency tail |
| Sampling completeness | Estimated property coverage | Coverage | Estimated share of the underlying property distribution captured by the sample |
