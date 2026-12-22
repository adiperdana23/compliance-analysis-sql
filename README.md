# Compliance Analysis using SQL

**Main finding:** in 2025, 62 of 170 import inspections (36.5%) found no violation. In most of these cases, the company already had an exemption, but it was not in our system. If we check documents before every LS visit and add exemptions to the system, we can save up to 1 in 3 visits.

📄 **Slides:** [Compliance Analysis using SQL (PDF)](deck.pdf)

> **All data here is synthetic.** I made it from the structure of my work sheet for post-border supervision. No real company, PIB number or result is used. Company names start with "PT Fiktif".

---

## The problem

In my work, every post-border inspection starts with a flag from the system. For example, the import record has no LS, PI or NPB. Then the team visits the company and checks.

My question: **how many of these visits find a real violation, and why not the others?**

## The data

`data/post_border_2025_synthetic.csv`: 170 inspections in 2025, one row each.

| Column | Meaning |
|---|---|
| `commodity` | Type of goods, e.g. Plastik Hilir |
| `suspected_violation` | Why the system flagged the company, e.g. Tidak memiliki LS |
| `violation` | What the inspection found |
| `final_sanction` | The final result or sanction |

I loaded the CSV into Google BigQuery and answered each question with SQL.

## Questions and results

### Question 1: Which commodity had the most violations?
`sql/q1_violations_by_commodity.sql`

| Commodity | Inspections | Violations | Rate |
|---|---|---|---|
| Plastik Hilir | 85 | 52 | 61.2% |
| Hasil Perikanan | 11 | 7 | 63.6% |
| Hewan dan Produk Hewan | 12 | 7 | 58.3% |
| Produk Kehutanan | 13 | 6 | 46.2% |

Plastik Hilir has the most violations. Hasil Perikanan has the highest rate, but only 11 inspections, so one or two cases can change it a lot. I trust Plastik Hilir's result more.

### Question 2: Which type of flag gives the most false alarms?
`sql/q2_false_alarms_by_flag.sql`

| Flag | Inspections | False alarms | Rate |
|---|---|---|---|
| Tidak memiliki LS | 99 | 40 | 40.4% |
| Tidak memiliki PI | 38 | 13 | 34.2% |
| Tidak memiliki NPB | 21 | 5 | 23.8% |

LS flags caused 40 of the 62 false alarms, about 2 out of 3.

### Question 3: How many visits found nothing, and why?
`sql/q3a_share_no_violation.sql` and `sql/q3b_why_no_violation.sql`

- 62 of 170 inspections (36.5%) found no violation.
- In 53 of them, the company had an exemption. In 9, it had full documents.

So a flag does not always mean the company broke the rules. Often it only means the document is not in our system.

## Checking a wrong query

`sql/wrong_query_example.sql` is a wrong query that I kept on purpose. It runs without error, but it divides violations (counted per inspection) by unique companies (counted per company). Because of that, Plastik Hilir shows **80.0%** instead of **61.2%**, and it wrongly becomes the top commodity.

**Lesson:** a rate only makes sense when the top and the bottom count the same thing.

## What I recommend

1. Check for an exemption or document before every LS visit.
2. Ask the system team to add exemption records, starting with LS.
3. Keep the focus on Plastik Hilir: its rate is based on 85 inspections.
4. Inspect at least 30 companies each in Hasil Perikanan and Hewan dan Produk Hewan, plus a few picked by chance.
5. After six months, measure the false alarm rate again. It should be lower than 36.5%.

**One limit:** every inspection here started with a flag, so the rates describe flagged companies, not all importers.

## How to run it

1. Upload `data/post_border_2025_synthetic.csv` to BigQuery as a table.
2. In each `.sql` file, change `postborder.postborder_project.inspections_2025` to your own `project.dataset.table`.
3. Run the queries.

---

**Adhi Perdana Putra** · adhiperdanaputra@gmail.com
