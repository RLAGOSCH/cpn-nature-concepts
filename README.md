# Shared and fragmented meanings of nature

Data and code for:

> Chaigneau, S. E., Lagos, R., Montecinos, M., Ramos, D., Moreno, S., Canessa, E., & Marchant, N. *Shared and fragmented meanings of nature: Comparing perceptually grounded and discursively mediated environmental concepts.* Manuscript submitted for publication.

Participants listed properties for 48 nature-related concepts. Responses were coded with FACT (Python), and the coded data were analysed in R.

## Repository contents

```
├── analysis.Rmd          All analyses, tables and figures in the Results section
├── R/functions.R         Helper functions (Chao2-BC, coverage, incidence matrices)
├── python/
│   ├── FACT_2.5_en.ipynb Automatic coding of property responses (FACT)
│   └── requirements.txt
├── data/                 Input data (see data/README.md)
└── output/
    ├── figures/          figure1.pdf … figure4.pdf
    └── tables/           table2 … table7 (.csv)
```

## Reproducing the results

1. Install R (≥ 4.3) and these packages:

   ```r
   install.packages(c("dplyr", "tidyr", "ggplot2", "patchwork", "tidytext",
                      "emmeans", "dendextend", "RColorBrewer", "readxl",
                      "rmarkdown", "knitr"))
   ```

2. Open `analysis.Rmd` in RStudio and click **Knit**, or run from this folder:

   ```r
   rmarkdown::render("analysis.Rmd", output_dir = "output")
   ```

This writes an HTML report (`output/analysis.html`) and saves every figure and table to `output/`.

## Where each result comes from

| Paper | Section of `analysis.Rmd` | Output file |
|---|---|---|
| Table 2 | 4.1 Sampling effort | `tables/table2_sampling_effort.csv` |
| Table 3 | 4.2 ANOVAs on ranks | `tables/table3_anova_ranks.csv` |
| Table 4 | 4.2 Planned contrasts | `tables/table4_planned_contrasts.csv` |
| Table 5 | 4.2 Descriptive indicators | `tables/table5_descriptive_indicators.csv` |
| Figure 1 | 4.2 | `figures/figure1.pdf` |
| Table 6 | 4.3 | `tables/table6_repertoire_composition.csv` |
| Figure 2 | 4.3 | `figures/figure2.pdf` |
| Table 7 | 4.4 The concept *nature* | `tables/table7_nature_percentiles.csv` |
| Figure 3 | 4.4 | `figures/figure3.pdf` |
| Figure 4 | 4.5 Hierarchical clustering | `figures/figure4.pdf` |

Table 1 (definitions of the variables) has no code; the same definitions are in `data/README.md`.

## Coding the raw responses with FACT (optional)

The coded data in `data/` are the ones used in the paper, so you don't need to rerun FACT to reproduce the results. To run the coding step yourself:

```bash
pip install -r python/requirements.txt
```

Then copy `data/raw_data.csv` into `python/` and run `FACT_2.5_en.ipynb` from that folder (the notebook reads the CSV from its working directory). Some notes:

* The notebook uses the `intfloat/e5-base-v2` model, which is downloaded on the first run.
* The grid search over `k`, `sim_min` and `resolution` takes about 30 minutes on a laptop CPU.
* Output files are written to the working directory with the prefix `.._raw_data_`.
* The outputs shown inside the notebook come from an earlier run on a file with a different name, so the file names printed there differ from the ones you will get.

## License

Code: MIT (see `LICENSE`). Data: CC BY 4.0.

## Contact

Sergio E. Chaigneau, sergio.chaigneau@uai.cl
