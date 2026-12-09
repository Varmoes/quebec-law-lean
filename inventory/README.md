# Québec statutes and regulations inventory

The December 8, 2026 edition indexes every instrument in the two codified
legislation XML archives published for that edition on Données Québec. Use the
publisher's instrument code to join the catalogs and the status files. The
files contain one row per instrument per available language; titles and status
suffixes are preserved as published.

| Catalog | Statutes | Regulations | Total |
|---|---:|---:|---:|
| [French](2026-12-08/liste_lois_regs_fr_2026-12-08.csv) | 1,004 | 492 | 1,496 |
| [English](2026-12-08/liste_lois_regs_en_2026-12-08.csv) | 1,004 | 491 | 1,495 |

The publisher lists `I-9,R.1` in the French catalog and archive only. Both
catalogs are semicolon-delimited UTF-8 with a byte-order mark. All codes are
unique within each catalog. For this edition, the code segment `,R.` identifies
a regulation. The catalog identifiers and language availability were checked
against the corresponding XML archive entries.

## Statute statuses

The [French status file](2026-12-08/Statutes_FR_Status.txt) and
[English status file](2026-12-08/Statutes_EN_Status.txt) are comma-delimited
with four fields and no header. The fields are instrument code, publisher
status description, status code, and status date in YYYYMMDD format.

| Publisher status code | Meaning in this edition | Statutes |
|---|---|---:|
| J | Updated to the stated date | 543 |
| A | Repealed on the stated date | 302 |
| R | Replaced on the stated date | 159 |

An update date describes the publisher's consolidation. Applicability and
commencement still need to be checked at the provision level. Regulation status
suffixes are preserved in the catalog titles. An entry without a suffix has
no independently verified in-force status in this inventory.

## Sources and remaining inventory

The catalogs and status files are unmodified extracts from the Gouvernement du
Québec dataset *Lois et règlements codifiés du Québec*, retrieved December 9,
2026. The publisher lists the dataset under CC BY-NC-ND 4.0.
[Dataset and license](https://www.donneesquebec.ca/recherche/dataset/https-donneesquebec-ca-recherche-dataset-edit-lois-et-reglements-quebec)
· [Statutes archive](https://www.donneesquebec.ca/recherche/dataset/c8433300-f752-4815-8ea2-69cad416dd80/resource/71cb275d-e8fa-45e3-8c59-79ced034a2b4/download/20261208_lois.zip)
· [Regulations archive](https://www.donneesquebec.ca/recherche/dataset/c8433300-f752-4815-8ea2-69cad416dd80/resource/72f1118c-0681-4395-99f8-72ce2fbcd1cb/download/20261208_reglements.zip)

Reconciliation against the full live LégisQuébec listings remains pending.
Other open collections include annual and uncodified Acts, historical versions
beyond this edition, municipal bylaws, applicable federal and constitutional
rules, and case law. The [coverage register](../COVERAGE.md) tracks
provision-level indexing and formalization.
