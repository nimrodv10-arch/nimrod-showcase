# Data Lab: code

Code behind the case study: https://nimrodv10-arch.github.io/nimrod-showcase/tools/data-lab/

**All data here is synthetic.** I generated it to look like a subscription security app ("SecureApp"). None of it comes from a real company.

| Folder / file | What it is |
|---|---|
| `nb1_attribution_incrementality_ltv.ipynb` | 4 attribution models, geo-holdout test with Difference-in-Differences, LTV/CAC by cohort |
| `nb2_experiment_analyst_agent.ipynb` | Experiment Analyst Agent: SRM check, primary + guardrail metric, power, A/A sanity test. Python computes, the LLM only writes from the computed facts |
| `dbt/models/staging/` | dbt staging models (BigQuery SQL) that clean the raw tables, plus a data test (`unique`, `not_null` on `user_id`) |
| `data/` | The synthetic CSVs (gzipped). The notebooks download them automatically |

## Run it yourself
Open a notebook in Google Colab and choose **Runtime > Run all**. Nothing to install or upload.

- [Open notebook 1 in Colab](https://colab.research.google.com/github/nimrodv10-arch/nimrod-showcase/blob/main/tools/data-lab/code/nb1_attribution_incrementality_ltv.ipynb)
- [Open notebook 2 in Colab](https://colab.research.google.com/github/nimrodv10-arch/nimrod-showcase/blob/main/tools/data-lab/code/nb2_experiment_analyst_agent.ipynb)

Notebook 2 calls Claude only if an `ANTHROPIC_API_KEY` is set in Colab Secrets. Without a key it prints the facts prompt to paste into claude.ai.

Notes in the notebooks are in Hebrew; code and outputs are in English.
