# Québec Pension Plan contribution tables for 2009

[Related regulations](regulations.md) · [Paired numeric transcription](../../inventory/2026-12-08/r-9-2009-deduction-bands.csv) · [Transcription script](../../inventory/tools/index_qpp_2009_deductions.py) · [Lean lookup](../../QuebecLaw/QuebecPensionPlan/ContributionTables2009.lean) · [Checked examples](../../QuebecLaw/QuebecPensionPlan/ContributionTables2009Examples.lean)

The Minister of Revenue drew up Tables A and B under R-9, s. 59. The order is dated November 5, 2008, was published November 26, 2008 in volume 140, issue 48, and sets January 1, 2009 as the commencement date. The regulation’s archived Schedule 1 points to French p. 5971 and English p. 5155. Those pages begin the published source-deduction material. The pension bands appear later in the same issue.

| Table | Basis | French pages | English pages | Paired bands |
| --- | --- | --- | --- | ---: |
| A | 52 pay periods per year | 6013–6023 | 5197–5207 | 4,115 |
| A | 26 pay periods per year | 6024–6045 | 5208–5229 | 8,240 |
| A | 24 pay periods per year | 6046–6069 | 5230–5253 | 8,990 |
| A | 12 pay periods per year | 6070–6117 | 5254–5301 | 17,990 |
| B | Hourly rate | 6118 | 5302 | 300 |
| B | Daily rate | 6119 | 5303 | 300 |
| **Total** | | | | **39,935** |

The transcription checks every numeric band against both editions and checks that the inclusive ranges are contiguous within each period. The Lean lookup yields the printed deduction in cents and reports absence for an uncovered amount. For Table B, the hourly section title and instruction refer to hours in both languages, although its internal column labels say daily rate. The English daily instruction repeats the hourly text. The French daily instruction uses the daily rate and the number of paid days. The model exposes rate-band lookup separately from multiplication by paid units, so application can use an independently verified interpretation.

The schedule remains partial. Verify the applicable withholding method and historical legal status, and model the fallback for pay beyond the printed bands. The supplemental irregular-pay exemption table is outside this transcription.

[Official French issue](https://www.publicationsduquebec.gouv.qc.ca/fileadmin/gazette/pdf_encrypte/gaz_entiere/0848-F.pdf) · [Official English issue](https://www.publicationsduquebec.gouv.qc.ca/fileadmin/gazette/pdf_encrypte/gaz_entiere/0848-A.pdf)
