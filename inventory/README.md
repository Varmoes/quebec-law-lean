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
rules, and case law. The [coverage wiki index](../coverage/README.md) tracks
provision-level indexing and formalization.

## Civil Code of Québec article inventory

The [bilingual article index](2026-12-08/ccq-1991-articles.csv) lists all 3,524
article entries in the ten books of the Civil Code in this export. It joins
the French and English XML by article code and preserves the book number,
printed labels, and language-specific XML IDs and `date-eev` attributes.
Those dates are publisher metadata. Determining when a provision applies
requires checking the applicable version and transitional rules. The index
follows the source order and includes any repealed article entries present in
the XML. It covers article entries in the Code body. The preliminary provision,
subsections, and historical versions are outside this index.

| Book | Subject | Indexed articles |
|---:|---|---:|
| 1 | Persons | 431 |
| 2 | The family | 410 |
| 3 | Successions | 294 |
| 4 | Property | 497 |
| 5 | Obligations | 1,298 |
| 6 | Prior claims and hypothecs | 178 |
| 7 | Evidence | 75 |
| 8 | Prescription | 60 |
| 9 | Publication of rights | 174 |
| 10 | Private international law | 107 |

To regenerate the index from the statutes archive linked above, verify the
archive SHA-256 and run the extractor with Python 3 from the repository root.

```sh
sha256sum 20261208_lois.zip
python3 inventory/tools/index_civil_code.py 20261208_lois.zip > /tmp/ccq-1991-articles.csv
cmp /tmp/ccq-1991-articles.csv inventory/2026-12-08/ccq-1991-articles.csv
```

Expected archive SHA-256
`7af68910128b838885cb4858437729503db5b4c711df1d2425b051e299e613e3`.
The bilingual article index contains metadata only. To inspect the official
text for this edition, read the `CCQ-1991_FR.xml` and `CCQ-1991_EN.xml`
members of the statutes archive. The links in the CSV point to the live Code.

## Code of Civil Procedure article inventory

The [bilingual article index](2026-12-08/c-25.01-articles.csv) lists all 876
article entries across eight books in the December 2026 export. It uses the
same columns and publisher metadata as the Civil Code inventory. The index
includes inserted and repealed article entries present in the archive and
excludes the preliminary provision and historical versions.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-25.01 > /tmp/c-25.01-articles.csv
cmp /tmp/c-25.01-articles.csv inventory/2026-12-08/c-25.01-articles.csv
```

See the [Code of Civil Procedure coverage wiki](../coverage/civil-procedure/README.md)
for modeled provisions and remaining work.

## Charter of human rights and freedoms section inventory

The [bilingual section index](2026-12-08/c-12-articles.csv) lists all 162
section entries in the December 2026 export. The shared extractor uses the
`book` column for the ordinal of the Charter's seven source parts. The
Charter's preamble is outside that numbered inventory.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-12 > /tmp/c-12-articles.csv
cmp /tmp/c-12-articles.csv inventory/2026-12-08/c-12-articles.csv
```

See the [Charter coverage wiki](../coverage/charter-rights/README.md) for
modeled provisions and remaining work.

## Charter of the French language section inventory

The [bilingual section index](2026-12-08/c-11-articles.csv) lists all 482
section entries in the December 2026 export. The shared extractor uses the
`book` column for the ordinal of the Charter's nine source titles, including
inserted titles. The preamble and schedules are tracked separately.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-11 > /tmp/c-11-articles.csv
cmp /tmp/c-11-articles.csv inventory/2026-12-08/c-11-articles.csv
```

See the [French language Charter coverage wiki](../coverage/french-language/README.md)
for modeled provisions and remaining work.

## Interpretation Act section inventory

The [bilingual section index](2026-12-08/i-16-articles.csv) lists all 73
numbered entries in the December 2026 export, including sections outside
the Act's numbered parts. The extractor records those sections with
`book=0` and preserves source order.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument I-16 > /tmp/i-16-articles.csv
cmp /tmp/i-16-articles.csv inventory/2026-12-08/i-16-articles.csv
```

See the [Interpretation Act coverage wiki](../coverage/interpretation-act/README.md)
for modeled provisions and remaining work.

## Labour Code section inventory

The [bilingual section index](2026-12-08/c-27-articles.csv) lists all 451
numbered section entries in the December 2026 export. The shared extractor
preserves source order and the publisher metadata for both languages.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-27 > /tmp/c-27-articles.csv
cmp /tmp/c-27-articles.csv inventory/2026-12-08/c-27-articles.csv
```

See the [Labour Code coverage wiki](../coverage/labour-code/README.md) for
modeled provisions and remaining work.

## Act respecting labour standards section inventory

The [bilingual section index](2026-12-08/n-1.1-articles.csv) lists all 353
numbered entries in the December 2026 export, in source order, with publisher
metadata and links for both language editions.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument N-1.1 > /tmp/n-1.1-articles.csv
cmp /tmp/n-1.1-articles.csv inventory/2026-12-08/n-1.1-articles.csv
```

See the [labour standards coverage wiki](../coverage/labour-standards/README.md)
for modeled provisions and remaining work.

## Act respecting occupational health and safety section inventory

The [bilingual section index](2026-12-08/s-2.1-articles.csv) lists all 522
numbered entries in the December 2026 export, in source order, with publisher
metadata and links for both language editions.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument S-2.1 > /tmp/s-2.1-articles.csv
cmp /tmp/s-2.1-articles.csv inventory/2026-12-08/s-2.1-articles.csv
```

See the [occupational health and safety coverage wiki](../coverage/occupational-health-and-safety/README.md)
for modeled provisions and remaining work.

## Act respecting industrial accidents and occupational diseases section inventory

The [bilingual section index](2026-12-08/a-3.001-articles.csv) lists all 800
numbered entries in source order, with publisher metadata and links for both
language editions.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument A-3.001 > /tmp/a-3.001-articles.csv
cmp /tmp/a-3.001-articles.csv inventory/2026-12-08/a-3.001-articles.csv
```

See the [industrial accidents and occupational diseases coverage wiki](../coverage/industrial-accidents/README.md)
for modeled provisions and remaining work.

## Act to establish the Administrative Labour Tribunal section inventory

The [bilingual section index](2026-12-08/t-15.1-articles.csv) lists all 284
numbered entries in source order, with publisher metadata and links for
both language editions.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument T-15.1 > /tmp/t-15.1-articles.csv
cmp /tmp/t-15.1-articles.csv inventory/2026-12-08/t-15.1-articles.csv
```

See the [Tribunal coverage wiki](../coverage/administrative-labour-tribunal/README.md)
for provision-level models, amendment destinations and the jurisdiction schedule.

## Pay Equity Act section inventory

The [bilingual section index](2026-12-08/e-12.001-articles.csv) lists all 177
numbered entries in source order, with publisher metadata and links for
both language editions.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument E-12.001 > /tmp/e-12.001-articles.csv
cmp /tmp/e-12.001-articles.csv inventory/2026-12-08/e-12.001-articles.csv
```

See the [Pay Equity Act coverage wiki](../coverage/pay-equity/README.md)
for provision-level models and the Repeal Schedules.

## Act respecting collective agreement decrees section inventory

The [bilingual section index](2026-12-08/d-2-articles.csv) lists all 93
numbered entries in source order, with publisher metadata and links for
both language editions.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument D-2 > /tmp/d-2-articles.csv
cmp /tmp/d-2-articles.csv inventory/2026-12-08/d-2-articles.csv
```

See the [collective agreement decrees coverage wiki](../coverage/collective-agreement-decrees/README.md)
for provision-level models and the Repeal Schedule.

## Construction labour relations Act section inventory

The [bilingual section index](2026-12-08/r-20-articles.csv) lists all 415
numbered entries of the Act respecting labour relations, vocational training
and workforce management in the construction industry. The entries retain
source order, publisher metadata and links for both language editions.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument R-20 > /tmp/r-20-articles.csv
cmp /tmp/r-20-articles.csv inventory/2026-12-08/r-20-articles.csv
```

See the [construction labour coverage wiki](../coverage/construction-labour/README.md)
for modeled scope and remaining work.

## Act to ensure the protection of trainees in the workplace section inventory

The [bilingual section index](2026-12-08/p-39.3-articles.csv) lists all 43
numbered entries in source order, with publisher metadata and links for both
language editions.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument P-39.3 > /tmp/p-39.3-articles.csv
cmp /tmp/p-39.3-articles.csv inventory/2026-12-08/p-39.3-articles.csv
```

See the [workplace trainees coverage wiki](../coverage/workplace-trainees/README.md)
for modeled provisions and remaining work.

## Disclosure and reprisal protection section inventories

The bilingual indexes list all [31 reprisal protection entries](2026-12-08/p-33.01-articles.csv)
and [76 public-body disclosure entries](2026-12-08/d-11.1-articles.csv),
with source order, publisher metadata and links for both languages.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument P-33.01 > /tmp/p-33.01-articles.csv
cmp /tmp/p-33.01-articles.csv inventory/2026-12-08/p-33.01-articles.csv
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument D-11.1 > /tmp/d-11.1-articles.csv
cmp /tmp/d-11.1-articles.csv inventory/2026-12-08/d-11.1-articles.csv
```

See the [reprisal protection wiki](../coverage/disclosure-reprisals/README.md)
and [public-body disclosure wiki](../coverage/disclosure-of-wrongdoings/README.md).

## National Holiday Act section inventory

The [bilingual section index](2026-12-08/f-1.1-articles.csv) lists all 21
numbered entries in source order, with publisher metadata and links for both
language editions.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument F-1.1 > /tmp/f-1.1-articles.csv
cmp /tmp/f-1.1-articles.csv inventory/2026-12-08/f-1.1-articles.csv
```

See the [National Holiday Act coverage wiki](../coverage/national-holiday/README.md)
for modeled provisions and the Repeal Schedule.

## Public Protector and Anti-Corruption Act section inventories

The bilingual indexes list all [58 Public Protector Act entries](2026-12-08/p-32-articles.csv)
and [124 Anti-Corruption Act entries](2026-12-08/l-6.1-articles.csv),
with source order, publisher metadata and links for both languages.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument P-32 > /tmp/p-32-articles.csv
cmp /tmp/p-32-articles.csv inventory/2026-12-08/p-32-articles.csv
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument L-6.1 > /tmp/l-6.1-articles.csv
cmp /tmp/l-6.1-articles.csv inventory/2026-12-08/l-6.1-articles.csv
```

See the [Public Protector coverage wiki](../coverage/public-protector/README.md)
and [Anti-Corruption Act coverage wiki](../coverage/anti-corruption/README.md).

## Police Act section inventory

The [bilingual section index](2026-12-08/p-13.1-articles.csv) lists all 514
numbered entries in source order, with publisher metadata and links for both
language editions.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument P-13.1 > /tmp/p-13.1-articles.csv
cmp /tmp/p-13.1-articles.csv inventory/2026-12-08/p-13.1-articles.csv
```

See the [Police Act coverage wiki](../coverage/police/README.md) for modeled
provisions and remaining work.

## Act respecting administrative justice section inventory

The [bilingual section index](2026-12-08/j-3-articles.csv) lists all 220
numbered entries in source order, with publisher metadata and links for both
language editions.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument J-3 > /tmp/j-3-articles.csv
cmp /tmp/j-3-articles.csv inventory/2026-12-08/j-3-articles.csv
```

See the [administrative justice coverage wiki](../coverage/administrative-justice/README.md)
for modeled provisions and remaining work.

## Professional Code section inventory

The [bilingual section index](2026-12-08/c-26-articles.csv) lists all 488
numbered entries in source order, with publisher metadata and links for both
language editions.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-26 > /tmp/c-26-articles.csv
cmp /tmp/c-26-articles.csv inventory/2026-12-08/c-26-articles.csv
```

The [statute inventory](../coverage/professional-code/code-inventory.md)
tracks the three schedules and distinguishes statute coverage from regulation
coverage.

## Courts of Justice Act section inventory

The [bilingual section index](2026-12-08/t-16-articles.csv) lists all 527
numbered entries in source order, with publisher metadata and links for both
editions.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument T-16 > /tmp/t-16-articles.csv
cmp /tmp/t-16-articles.csv inventory/2026-12-08/t-16-articles.csv
```

See the [Courts of Justice Act coverage wiki](../coverage/courts-of-justice/README.md)
for modeled provisions, schedule metadata and remaining work.

## Act respecting financial services cooperatives section inventory

The [bilingual section index](2026-12-08/c-67.3-articles.csv) lists all 955
numbered entries in XML order. Each row records publisher IDs, dates and links
for both language editions. The chapter register tracks the unnumbered repeal
schedule separately.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-67.3 > /tmp/c-67.3-articles.csv
cmp /tmp/c-67.3-articles.csv inventory/2026-12-08/c-67.3-articles.csv
```

See the [financial services cooperatives coverage wiki](../coverage/financial-cooperatives/README.md)
for modeled scope, archive dispositions and related regulations.

## Trust Companies and Savings Companies Act section inventory

The [bilingual section index](2026-12-08/s-29.02-articles.csv) lists all 329
numbered entries in XML order with publisher IDs, dates and links.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument S-29.02 > /tmp/s-29.02-articles.csv
cmp /tmp/s-29.02-articles.csv inventory/2026-12-08/s-29.02-articles.csv
```

See the [trust companies coverage wiki](../coverage/trust-companies/README.md)
for modeled scope and remaining work.

## Real Estate Brokerage Act section inventory

The [bilingual section index](2026-12-08/c-73.2-articles.csv) records all 207
numbered entries in XML order with publisher IDs, dates and links.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-73.2 > /tmp/c-73.2-articles.csv
cmp /tmp/c-73.2-articles.csv inventory/2026-12-08/c-73.2-articles.csv
```

See the [real estate brokerage coverage wiki](../coverage/real-estate-brokerage/README.md)
for modeled scope, archive dispositions and the regulation inventory.

## Cooperatives Act section inventory

The [bilingual section index](2026-12-08/c-67.2-articles.csv) records all 557
numbered entries in XML order with publisher IDs, dates and links.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-67.2 > /tmp/c-67.2-articles.csv
cmp /tmp/c-67.2-articles.csv inventory/2026-12-08/c-67.2-articles.csv
```

See the [cooperatives coverage wiki](../coverage/cooperatives/README.md) for
modeled scope, the repeal schedule and the regulation inventory.

## Distribution of financial products and services section inventory

The [bilingual section index](2026-12-08/d-9.2-articles.csv) records all 689
numbered entries in XML order with publisher IDs, dates and links.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument D-9.2 > /tmp/d-9.2-articles.csv
cmp /tmp/d-9.2-articles.csv inventory/2026-12-08/d-9.2-articles.csv
```

See the [financial distribution coverage wiki](../coverage/financial-distribution/README.md)
for modeled scope and the regulation inventory.

## Wildlife conservation section inventory

The [bilingual section index](2026-12-08/c-61.1-articles.csv) records all 340 numbered entries in XML order with publisher IDs, dates and links.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-61.1 > /tmp/c-61.1-articles.csv
cmp /tmp/c-61.1-articles.csv inventory/2026-12-08/c-61.1-articles.csv
```

The [wildlife conservation coverage wiki](../coverage/wildlife-conservation/README.md) records modeled scope and related instruments.

## Environment Quality Act section inventory

The [bilingual section index](2026-12-08/q-2-articles.csv) lists all 781 numbered records with publisher IDs, dates and links. The English archive contains a second §114.2 row for a historical repeal, paired editions are matched by date for that repeated code.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument Q-2 --include-unpaired > /tmp/q-2-articles.csv
cmp /tmp/q-2-articles.csv inventory/2026-12-08/q-2-articles.csv
```

See the [environment quality coverage wiki](../coverage/environment-quality/README.md) for models, dispositions and related instruments.

## Land use planning and development section inventory

The [bilingual section index](2026-12-08/a-19.1-articles.csv) lists all 765
numbered entries in XML order with publisher IDs, dates and links.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument A-19.1 > /tmp/a-19.1-articles.csv
cmp /tmp/a-19.1-articles.csv inventory/2026-12-08/a-19.1-articles.csv
```

See the [land use planning wiki](../coverage/land-use-planning/README.md)
for modeled scope and the repeal schedule.

## Agricultural land and activities section inventory

The [bilingual section index](2026-12-08/p-41.1-articles.csv) lists all 273
numbered entries in XML order with publisher IDs, dates and links.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument P-41.1 > /tmp/p-41.1-articles.csv
cmp /tmp/p-41.1-articles.csv inventory/2026-12-08/p-41.1-articles.csv
```

See the [agricultural land wiki](../coverage/agricultural-land/README.md)
for modeled scope and the schedules.

## Non-resident farm land acquisition section inventory

The [bilingual section index](2026-12-08/a-4.1-articles.csv) lists all 46 numbered entries in XML order with publisher IDs, dates and links.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument A-4.1 > /tmp/a-4.1-articles.csv
cmp /tmp/a-4.1-articles.csv inventory/2026-12-08/a-4.1-articles.csv
```

See the [farm land acquisition wiki](../coverage/farm-land-acquisition/README.md) for modeled scope, dispositions and related instruments.

## James Bay and New Québec land regime section inventory

The [bilingual section index](2026-12-08/r-13.1-articles.csv) lists all 279 indexed
entries in XML order with publisher IDs, dates and links.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument R-13.1 > /tmp/r-13.1-articles.csv
cmp /tmp/r-13.1-articles.csv inventory/2026-12-08/r-13.1-articles.csv
```

See the [James Bay land regime wiki](../coverage/james-bay-land-regime/README.md)
for modeled scope and the repeal schedule.

## Cree, Inuit and Naskapi beneficiaries section inventory

The [bilingual section index](2026-12-08/a-33.1-articles.csv) lists all 67 numbered
entries in XML order with publisher IDs, dates and links.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument A-33.1 > /tmp/a-33.1-articles.csv
cmp /tmp/a-33.1-articles.csv inventory/2026-12-08/a-33.1-articles.csv
```

See the [beneficiary coverage wiki](../coverage/james-bay-beneficiaries/README.md) for modeled scope and the repeal schedule.

## Cree Nation Government section inventory

The [bilingual section index](2026-12-08/g-1.031-articles.csv) lists all 145 numbered
entries in XML order with publisher IDs, dates and links. The [coverage wiki](../coverage/cree-nation-government/README.md)
tracks the schedules and the A-6.1 predecessor notice.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument G-1.031 > /tmp/g-1.031-articles.csv
cmp /tmp/g-1.031-articles.csv inventory/2026-12-08/g-1.031-articles.csv
```

## Eeyou Istchee James Bay Regional Government section inventory

The [bilingual section index](2026-12-08/g-1.04-articles.csv) lists all 102 numbered entries in XML order with publisher IDs, dates and links. See the [coverage wiki](../coverage/eeyou-istchee-james-bay/README.md) for models and dispositions.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument G-1.04 > /tmp/g-1.04-articles.csv
cmp /tmp/g-1.04-articles.csv inventory/2026-12-08/g-1.04-articles.csv
```

## James Bay and New Québec hunting and fishing rights section inventory

The [bilingual section index](2026-12-08/d-13.1-articles.csv) lists all 157 numbered entries in XML order with publisher IDs, dates and links. See the [coverage wiki](../coverage/james-bay-harvest-rights/README.md) for the related agreements, schedules and renewal provisions.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument D-13.1 > /tmp/d-13.1-articles.csv
cmp /tmp/d-13.1-articles.csv inventory/2026-12-08/d-13.1-articles.csv
```

## Cree Villages and Naskapi Village section inventory

The [bilingual section index](2026-12-08/v-5.1-articles.csv) lists 71 numbered chapter sections with publisher IDs, dates and links. The [coverage wiki](../coverage/cree-naskapi-villages/README.md) also tracks the embedded C-19 adaptations and the schedule.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument V-5.1 --chapter-only > /tmp/v-5.1-articles.csv
cmp /tmp/v-5.1-articles.csv inventory/2026-12-08/v-5.1-articles.csv
```

## Northern villages and Kativik Regional Government section inventory

The [bilingual section index](2026-12-08/v-6.1-articles.csv) lists all 502 numbered entries with paired publisher IDs, dates and links. See the [coverage wiki](../coverage/northern-villages/README.md) for models, dispositions and the repeal schedule.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument V-6.1 --chapter-only > /tmp/v-6.1-articles.csv
cmp /tmp/v-6.1-articles.csv inventory/2026-12-08/v-6.1-articles.csv
```

## James Bay development section inventories

The [James Bay Region Development Act index](2026-12-08/d-8.0.1-articles.csv) lists 83 sections. The [James Bay Native Development Corporation index](2026-12-08/s-9.1-articles.csv) lists 25. Both preserve the publisher's paired section IDs and dates. The [regional development wiki](../coverage/james-bay-development/README.md) and [native development corporation wiki](../coverage/james-bay-native-development/README.md) track models, dispositions and schedules.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument D-8.0.1 > /tmp/d-8.0.1-articles.csv
cmp /tmp/d-8.0.1-articles.csv inventory/2026-12-08/d-8.0.1-articles.csv
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument S-9.1 > /tmp/s-9.1-articles.csv
cmp /tmp/s-9.1-articles.csv inventory/2026-12-08/s-9.1-articles.csv
```

## State domain lands section inventory

The [bilingual section index](2026-12-08/t-8.1-articles.csv) lists all 129 numbered entries with paired publisher IDs, dates and links. See the [state domain lands wiki](../coverage/state-domain-lands/README.md) for models, dispositions, and schedules.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument T-8.1 > /tmp/t-8.1-articles.csv
cmp /tmp/t-8.1-articles.csv inventory/2026-12-08/t-8.1-articles.csv
```

## Municipal affairs ministry and municipal powers section inventories

The [M-22.1 bilingual index](2026-12-08/m-22.1-articles.csv) lists 113 numbered entries. The [C-47.1 bilingual index](2026-12-08/c-47.1-articles.csv) lists 314. Both preserve the paired publisher IDs and dates. See the [municipal affairs ministry wiki](../coverage/municipal-affairs-ministry/README.md) and [municipal powers wiki](../coverage/municipal-powers/README.md) for detailed coverage.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument M-22.1 > /tmp/m-22.1-articles.csv
cmp /tmp/m-22.1-articles.csv inventory/2026-12-08/m-22.1-articles.csv
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-47.1 > /tmp/c-47.1-articles.csv
cmp /tmp/c-47.1-articles.csv inventory/2026-12-08/c-47.1-articles.csv
```

## Municipal contracting section inventory

The [C-65.01 bilingual index](2026-12-08/c-65.01-articles.csv) lists 266 numbered entries with paired publisher IDs and dates. The [municipal contracting wiki](../coverage/municipal-contracts/README.md) tracks commencement, integrated amendments and subordinate instruments.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-65.01 > /tmp/c-65.01-articles.csv
cmp /tmp/c-65.01-articles.csv inventory/2026-12-08/c-65.01-articles.csv
```

## Cities and Towns Act section inventory

The [C-19 bilingual index](2026-12-08/c-19-articles.csv) lists all 1,291 numbered entries with paired publisher IDs and dates. The [Cities and Towns Act wiki](../coverage/cities-and-towns/README.md) tracks disposition, forms, schedules and related regulations.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-19 --chapter-only > /tmp/c-19-articles.csv
cmp /tmp/c-19-articles.csv inventory/2026-12-08/c-19-articles.csv
```

## Municipal territorial organization section inventory

The [O-9 bilingual index](2026-12-08/o-9-articles.csv) lists all 484 numbered entries with paired publisher IDs and dates. The [municipal territorial organization wiki](../coverage/municipal-territory/README.md) tracks the chapter and its two schedules.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument O-9 --chapter-only > /tmp/o-9-articles.csv
cmp /tmp/o-9-articles.csv inventory/2026-12-08/o-9-articles.csv
```

## Municipal Code of Québec section inventory

The [C-27.1 bilingual index](2026-12-08/c-27.1-articles.csv) lists all 1,575 numbered entries with paired publisher IDs and dates. The [Municipal Code wiki](../coverage/municipal-code/README.md) tracks formalization and schedules.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-27.1 --chapter-only > /tmp/c-27.1-articles.csv
cmp /tmp/c-27.1-articles.csv inventory/2026-12-08/c-27.1-articles.csv
```

## Municipal elections and referendums section inventory

The [E-2.2 bilingual index](2026-12-08/e-2.2-articles.csv) lists all 1,093 numbered entries with paired publisher IDs and dates. The [municipal elections wiki](../coverage/municipal-elections/README.md) tracks coverage and the sources for related warden-election adaptations.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument E-2.2 --chapter-only > /tmp/e-2.2-articles.csv
cmp /tmp/e-2.2-articles.csv inventory/2026-12-08/e-2.2-articles.csv
```

## Municipal taxation section inventory

The [F-2.1 bilingual index](2026-12-08/f-2.1-articles.csv) lists all 1,007 numbered entries with paired publisher IDs and dates. The [municipal taxation wiki](../coverage/municipal-taxation/README.md) tracks the chapter, schedules and companion regulations.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument F-2.1 --chapter-only > /tmp/f-2.1-articles.csv
cmp /tmp/f-2.1-articles.csv inventory/2026-12-08/f-2.1-articles.csv
```

## Transfer duties and municipal tax exemptions section inventories

The bilingual indexes retain paired publisher IDs and dates for [D-15.1](2026-12-08/d-15.1-articles.csv) (61 entries), [D-17](2026-12-08/d-17-articles.csv) (59 entries), and [E-20](2026-12-08/e-20-articles.csv) (six entries). The [transfer duties wiki](../coverage/immovable-transfer-duties/README.md) records the M-39 predecessor notice separately.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument D-15.1 --chapter-only > /tmp/d-15.1-articles.csv
cmp /tmp/d-15.1-articles.csv inventory/2026-12-08/d-15.1-articles.csv
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument D-17 --chapter-only > /tmp/d-17-articles.csv
cmp /tmp/d-17-articles.csv inventory/2026-12-08/d-17-articles.csv
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument E-20 --chapter-only > /tmp/e-20-articles.csv
cmp /tmp/e-20-articles.csv inventory/2026-12-08/e-20-articles.csv
```

## Urban agglomerations section inventory

The [E-20.001 bilingual index](2026-12-08/e-20.001-articles.csv) lists 314 numbered chapter sections. The [agglomeration wiki](../coverage/municipal-agglomerations/README.md) covers the 16 embedded amendments and the repeal schedule.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument E-20.001 --chapter-only > /tmp/e-20.001-articles.csv
cmp /tmp/e-20.001-articles.csv inventory/2026-12-08/e-20.001-articles.csv
```

## Longueuil and Montréal charters

The bilingual indexes preserve paired publisher IDs and dates for the [Longueuil charter](2026-12-08/c-11.3-articles.csv) (205 entries) and the [Montréal charter](2026-12-08/c-11.4-articles.csv) (349 entries). The [Longueuil wiki](../coverage/longueuil-charter/README.md) and [Montréal wiki](../coverage/montreal-charter/README.md) track section and schedule coverage.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-11.3 --chapter-only > /tmp/c-11.3-articles.csv
cmp /tmp/c-11.3-articles.csv inventory/2026-12-08/c-11.3-articles.csv
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-11.4 --chapter-only > /tmp/c-11.4-articles.csv
cmp /tmp/c-11.4-articles.csv inventory/2026-12-08/c-11.4-articles.csv
```

## Québec City charter

The [C-11.5 bilingual index](2026-12-08/c-11.5-articles.csv) records 252 numbered sections. The [Québec City charter wiki](../coverage/quebec-city-charter/README.md) tracks section and schedule coverage.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-11.5 --chapter-only > /tmp/c-11.5-articles.csv
cmp /tmp/c-11.5-articles.csv inventory/2026-12-08/c-11.5-articles.csv
```

## Gatineau and Lévis charters

The [Gatineau bilingual index](2026-12-08/c-11.1-articles.csv) records 177 numbered sections. The [Gatineau wiki](../coverage/gatineau-charter/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-11.1 --chapter-only > /tmp/c-11.1-articles.csv
cmp /tmp/c-11.1-articles.csv inventory/2026-12-08/c-11.1-articles.csv
```

The [Lévis bilingual index](2026-12-08/c-11.2-articles.csv) records 178 numbered sections. The [Lévis wiki](../coverage/levis-charter/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-11.2 --chapter-only > /tmp/c-11.2-articles.csv
cmp /tmp/c-11.2-articles.csv inventory/2026-12-08/c-11.2-articles.csv
```

## Municipal Commission and municipal ethics

The [C-35 bilingual index](2026-12-08/c-35-articles.csv) records 147 numbered entries. The [chapter wiki](../coverage/municipal-commission/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-35 --chapter-only > /tmp/c-35-articles.csv
cmp /tmp/c-35-articles.csv inventory/2026-12-08/c-35-articles.csv
```

The [E-15.1.0.1 bilingual index](2026-12-08/e-15.1.0.1-articles.csv) records 71 numbered entries. The [chapter wiki](../coverage/municipal-ethics/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument E-15.1.0.1 --chapter-only > /tmp/e-15.1.0.1-articles.csv
cmp /tmp/e-15.1.0.1-articles.csv inventory/2026-12-08/e-15.1.0.1-articles.csv
```

## Municipal remuneration and industrial immovables

The [T-11.001 bilingual index](2026-12-08/t-11.001-articles.csv) records 108 numbered entries. The [chapter wiki](../coverage/municipal-remuneration/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument T-11.001 --chapter-only > /tmp/t-11.001-articles.csv
cmp /tmp/t-11.001-articles.csv inventory/2026-12-08/t-11.001-articles.csv
```

The [I-0.1 bilingual index](2026-12-08/i-0.1-articles.csv) records 32 numbered entries. The [chapter wiki](../coverage/municipal-industrial-immovables/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument I-0.1 --chapter-only > /tmp/i-0.1-articles.csv
cmp /tmp/i-0.1-articles.csv inventory/2026-12-08/i-0.1-articles.csv
```

## Elected municipal officer protection

The [P-42.1.1 bilingual index](2026-12-08/p-42.1.1-articles.csv) records nine numbered sections.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument P-42.1.1 --chapter-only > /tmp/p-42.1.1-articles.csv
cmp /tmp/p-42.1.1-articles.csv inventory/2026-12-08/p-42.1.1-articles.csv
```

## Municipal aid, works and administrative penalties

The [I-15 bilingual index](2026-12-08/i-15-articles.csv) records 3 numbered entries. The [chapter wiki](../coverage/municipal-aid-prohibition/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument I-15 --chapter-only > /tmp/i-15-articles.csv
cmp /tmp/i-15-articles.csv inventory/2026-12-08/i-15-articles.csv
```

The [T-14 bilingual index](2026-12-08/t-14-articles.csv) records 8 numbered entries. The [chapter wiki](../coverage/municipal-works/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument T-14 --chapter-only > /tmp/t-14-articles.csv
cmp /tmp/t-14-articles.csv inventory/2026-12-08/t-14-articles.csv
```

The [S-2.01 bilingual index](2026-12-08/s-2.01-articles.csv) records 11 numbered entries. The [chapter wiki](../coverage/municipal-administrative-penalties/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument S-2.01 --chapter-only > /tmp/s-2.01-articles.csv
cmp /tmp/s-2.01-articles.csv inventory/2026-12-08/s-2.01-articles.csv
```

## Municipal dismissals, franchises and corruption

The [D-6 bilingual index](2026-12-08/d-6-articles.csv) records 13 numbered entries. The [chapter wiki](../coverage/municipal-officer-dismissal/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument D-6 --chapter-only > /tmp/d-6-articles.csv
cmp /tmp/d-6-articles.csv inventory/2026-12-08/d-6-articles.csv
```

The [C-49 bilingual index](2026-12-08/c-49-articles.csv) records 5 numbered entries. The [chapter wiki](../coverage/municipal-franchises/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-49 --chapter-only > /tmp/c-49-articles.csv
cmp /tmp/c-49-articles.csv inventory/2026-12-08/c-49-articles.csv
```

The [F-6 bilingual index](2026-12-08/f-6-articles.csv) records 30 numbered entries. The [chapter wiki](../coverage/municipal-bribery/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument F-6 --chapter-only > /tmp/f-6-articles.csv
cmp /tmp/f-6-articles.csv inventory/2026-12-08/f-6-articles.csv
```

## Municipal loans, buildings, organization and regrouping

The [D-7 bilingual index](2026-12-08/d-7-articles.csv) records 68 numbered entries. The [chapter wiki](../coverage/municipal-debts/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument D-7 --chapter-only > /tmp/d-7-articles.csv
cmp /tmp/d-7-articles.csv inventory/2026-12-08/d-7-articles.csv
```

The [R-18 bilingual index](2026-12-08/r-18-articles.csv) records 8 numbered entries. The [chapter wiki](../coverage/municipal-public-buildings/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument R-18 --chapter-only > /tmp/r-18-articles.csv
cmp /tmp/r-18-articles.csv inventory/2026-12-08/r-18-articles.csv
```

The [O-8 bilingual index](2026-12-08/o-8-articles.csv) records 22 numbered entries. The [chapter wiki](../coverage/municipal-territory-special/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument O-8 --chapter-only > /tmp/o-8-articles.csv
cmp /tmp/o-8-articles.csv inventory/2026-12-08/o-8-articles.csv
```

The [R-19 bilingual index](2026-12-08/r-19-articles.csv) records 29 numbered entries. The [chapter wiki](../coverage/municipal-regrouping/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument R-19 --chapter-only > /tmp/r-19-articles.csv
cmp /tmp/r-19-articles.csv inventory/2026-12-08/r-19-articles.csv
```

## Municipal tax, infrastructure and transit statutes

The [C-60.1 bilingual index](2026-12-08/c-60.1-articles.csv) records 137 numbered entries. The [chapter wiki](../coverage/municipal-montreal-transit/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-60.1 --chapter-only > /tmp/c-60.1-articles.csv
cmp /tmp/c-60.1-articles.csv inventory/2026-12-08/c-60.1-articles.csv
```

The [M-40 bilingual index](2026-12-08/m-40-articles.csv) records 7 numbered entries. The [chapter wiki](../coverage/municipal-education-taxes/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument M-40 --chapter-only > /tmp/m-40-articles.csv
cmp /tmp/m-40-articles.csv inventory/2026-12-08/m-40-articles.csv
```

The [M-41 bilingual index](2026-12-08/m-41-articles.csv) records 7 numbered entries. The [chapter wiki](../coverage/municipal-hospital-taxes/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument M-41 --chapter-only > /tmp/m-41-articles.csv
cmp /tmp/m-41-articles.csv inventory/2026-12-08/m-41-articles.csv
```

The [C-66 bilingual index](2026-12-08/c-66-articles.csv) records 3 numbered entries. The [chapter wiki](../coverage/municipal-road-contributions/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-66 --chapter-only > /tmp/c-66-articles.csv
cmp /tmp/c-66-articles.csv inventory/2026-12-08/c-66-articles.csv
```

The [A-15 bilingual index](2026-12-08/a-15-articles.csv) records 3 numbered entries. The [chapter wiki](../coverage/municipal-railway-crossings/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument A-15 --chapter-only > /tmp/a-15-articles.csv
cmp /tmp/a-15-articles.csv inventory/2026-12-08/a-15-articles.csv
```

The [P-3 bilingual index](2026-12-08/p-3-articles.csv) records 2 numbered entries. The [chapter wiki](../coverage/municipal-school-tax-payment/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument P-3 --chapter-only > /tmp/p-3-articles.csv
cmp /tmp/p-3-articles.csv inventory/2026-12-08/p-3-articles.csv
```

The [S-30.1 bilingual index](2026-12-08/s-30.1-articles.csv) records 149 numbered entries. The [chapter wiki](../coverage/municipal-transit-authorities/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument S-30.1 --chapter-only > /tmp/s-30.1-articles.csv
cmp /tmp/s-30.1-articles.csv inventory/2026-12-08/s-30.1-articles.csv
```

## Public transit and metropolitan transport authorities

The [S-30.01 bilingual index](2026-12-08/s-30.01-articles.csv) records 344 numbered entries. The [chapter wiki](../coverage/public-transit-authorities/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument S-30.01 --chapter-only > /tmp/s-30.01-articles.csv
cmp /tmp/s-30.01-articles.csv inventory/2026-12-08/s-30.01-articles.csv
```

The [A-33.3 bilingual index](2026-12-08/a-33.3-articles.csv) records 155 numbered entries. The [chapter wiki](../coverage/metropolitan-transport-authority/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument A-33.3 --chapter-only > /tmp/a-33.3-articles.csv
cmp /tmp/a-33.3-articles.csv inventory/2026-12-08/a-33.3-articles.csv
```

The [R-25.01 bilingual index](2026-12-08/r-25.01-articles.csv) records 107 numbered entries. The [chapter wiki](../coverage/metropolitan-transit-network/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument R-25.01 --chapter-only > /tmp/r-25.01-articles.csv
cmp /tmp/r-25.01-articles.csv inventory/2026-12-08/r-25.01-articles.csv
```

## Mobilité Infra Québec and Montréal shared transportation reorganization

The [M-36.1 bilingual index](2026-12-08/m-36.1-articles.csv) records 104 numbered entries. The [chapter wiki](../coverage/mobilite-infra-quebec/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument M-36.1 --chapter-only > /tmp/m-36.1-articles.csv
cmp /tmp/m-36.1-articles.csv inventory/2026-12-08/m-36.1-articles.csv
```

The [O-7.3 bilingual index](2026-12-08/o-7.3-articles.csv) records 142 numbered entries. The [chapter wiki](../coverage/montreal-transport-reorganization/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument O-7.3 --chapter-only > /tmp/o-7.3-articles.csv
cmp /tmp/o-7.3-articles.csv inventory/2026-12-08/o-7.3-articles.csv
```

## REM, Québec City transit network and historical metropolitan agency

The [R-25.02 bilingual index](2026-12-08/r-25.02-articles.csv) records 93 numbered entries. The [chapter wiki](../coverage/rem-statute/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument R-25.02 --chapter-only > /tmp/r-25.02-articles.csv
cmp /tmp/r-25.02-articles.csv inventory/2026-12-08/r-25.02-articles.csv
```

The [R-25.03 bilingual index](2026-12-08/r-25.03-articles.csv) records 31 numbered entries. The [chapter wiki](../coverage/quebec-city-transit-network/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument R-25.03 --chapter-only > /tmp/r-25.03-articles.csv
cmp /tmp/r-25.03-articles.csv inventory/2026-12-08/r-25.03-articles.csv
```

The [A-7.02 bilingual index](2026-12-08/a-7.02-articles.csv) records 185 numbered entries. The [chapter wiki](../coverage/metropolitan-transport-agency/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument A-7.02 --chapter-only > /tmp/a-7.02-articles.csv
cmp /tmp/a-7.02-articles.csv inventory/2026-12-08/a-7.02-articles.csv
```

## Transport Act, guided land transport safety and transport ministry

The [T-12 bilingual index](2026-12-08/t-12-articles.csv) records 279 numbered entries. The [chapter wiki](../coverage/transport-act/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument T-12 --chapter-only > /tmp/t-12-articles.csv
cmp /tmp/t-12-articles.csv inventory/2026-12-08/t-12-articles.csv
```

The [S-3.3 bilingual index](2026-12-08/s-3.3-articles.csv) records 91 numbered entries. The [chapter wiki](../coverage/guided-land-transport-safety/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument S-3.3 --chapter-only > /tmp/s-3.3-articles.csv
cmp /tmp/s-3.3-articles.csv inventory/2026-12-08/s-3.3-articles.csv
```

The [M-28 bilingual index](2026-12-08/m-28-articles.csv) records 99 numbered entries. The [chapter wiki](../coverage/transport-ministry/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument M-28 --chapter-only > /tmp/m-28-articles.csv
cmp /tmp/m-28-articles.csv inventory/2026-12-08/m-28-articles.csv
```

## Heavy vehicles, passenger transportation and historical trucking

The [P-30.3 bilingual index](2026-12-08/p-30.3-articles.csv) records 198 numbered entries. The [chapter wiki](../coverage/heavy-vehicles/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument P-30.3 --chapter-only > /tmp/p-30.3-articles.csv
cmp /tmp/p-30.3-articles.csv inventory/2026-12-08/p-30.3-articles.csv
```

The [T-11.2 bilingual index](2026-12-08/t-11.2-articles.csv) records 323 numbered entries. The [chapter wiki](../coverage/remunerated-passenger-transport/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument T-11.2 --chapter-only > /tmp/t-11.2-articles.csv
cmp /tmp/t-11.2-articles.csv inventory/2026-12-08/t-11.2-articles.csv
```

The [C-5.1 bilingual index](2026-12-08/c-5.1-articles.csv) records 131 numbered entries. The [chapter wiki](../coverage/historical-truck-transport/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-5.1 --chapter-only > /tmp/c-5.1-articles.csv
cmp /tmp/c-5.1-articles.csv inventory/2026-12-08/c-5.1-articles.csv
```

## Historical taxi statutes

The [S-6.01 bilingual index](2026-12-08/s-6.01-articles.csv) records 188 numbered entries. The [chapter wiki](../coverage/historical-taxi-services/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument S-6.01 --chapter-only > /tmp/s-6.01-articles.csv
cmp /tmp/s-6.01-articles.csv inventory/2026-12-08/s-6.01-articles.csv
```

The [T-11.1 bilingual index](2026-12-08/t-11.1-articles.csv) records 197 numbered entries. The [chapter wiki](../coverage/historical-taxi-transport/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument T-11.1 --chapter-only > /tmp/t-11.1-articles.csv
cmp /tmp/t-11.1-articles.csv inventory/2026-12-08/t-11.1-articles.csv
```

## Roads and off-highway vehicle statutes

The [V-1.2 bilingual index](2026-12-08/v-1.2-articles.csv) records 166 numbered entries. The [chapter wiki](../coverage/historical-off-highway-vehicles/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument V-1.2 --chapter-only > /tmp/v-1.2-articles.csv
cmp /tmp/v-1.2-articles.csv inventory/2026-12-08/v-1.2-articles.csv
```

The [V-1.3 bilingual index](2026-12-08/v-1.3-articles.csv) records 152 numbered entries. The [chapter wiki](../coverage/off-highway-vehicles/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument V-1.3 --chapter-only > /tmp/v-1.3-articles.csv
cmp /tmp/v-1.3-articles.csv inventory/2026-12-08/v-1.3-articles.csv
```

The [V-9 bilingual index](2026-12-08/v-9-articles.csv) records 83 numbered entries. The [chapter wiki](../coverage/roads-act/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument V-9 --chapter-only > /tmp/v-9-articles.csv
cmp /tmp/v-9-articles.csv inventory/2026-12-08/v-9-articles.csv
```

## Historical roads, colonization roads and roadside advertising

The [V-8 bilingual index](2026-12-08/v-8-articles.csv) records 119 numbered entries. The [chapter wiki](../coverage/historical-roads/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument V-8 --chapter-only > /tmp/v-8-articles.csv
cmp /tmp/v-8-articles.csv inventory/2026-12-08/v-8-articles.csv
```

The [C-13 bilingual index](2026-12-08/c-13-articles.csv) records 17 numbered entries. The [chapter wiki](../coverage/colonization-roads/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-13 --chapter-only > /tmp/c-13-articles.csv
cmp /tmp/c-13-articles.csv inventory/2026-12-08/c-13-articles.csv
```

The [P-44 bilingual index](2026-12-08/p-44-articles.csv) records 39 numbered entries. The [chapter wiki](../coverage/roadside-advertising/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument P-44 --chapter-only > /tmp/p-44-articles.csv
cmp /tmp/p-44-articles.csv inventory/2026-12-08/p-44-articles.csv
```

## Expropriation and public infrastructure

The [E-24 bilingual index](2026-12-08/e-24-articles.csv) records 145 numbered entries. The [chapter wiki](../coverage/historical-expropriation/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument E-24 --chapter-only > /tmp/e-24-articles.csv
cmp /tmp/e-24-articles.csv inventory/2026-12-08/e-24-articles.csv
```

The [E-25 bilingual index](2026-12-08/e-25-articles.csv) records 249 numbered entries. The [chapter wiki](../coverage/expropriation/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument E-25 --chapter-only > /tmp/e-25-articles.csv
cmp /tmp/e-25-articles.csv inventory/2026-12-08/e-25-articles.csv
```

The [I-8.3 bilingual index](2026-12-08/i-8.3-articles.csv) records 179 numbered entries. The [chapter wiki](../coverage/public-infrastructure/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument I-8.3 --chapter-only > /tmp/i-8.3-articles.csv
cmp /tmp/i-8.3-articles.csv inventory/2026-12-08/i-8.3-articles.csv
```

## Infrastructure maintenance, railways and public administration

The [M-1.2 bilingual index](2026-12-08/m-1.2-articles.csv) records 9 numbered entries. The [chapter wiki](../coverage/historical-public-infrastructure/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument M-1.2 --chapter-only > /tmp/m-1.2-articles.csv
cmp /tmp/m-1.2-articles.csv inventory/2026-12-08/m-1.2-articles.csv
```

The [C-14.1 bilingual index](2026-12-08/c-14.1-articles.csv) records 60 numbered entries. The [chapter wiki](../coverage/railways/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-14.1 --chapter-only > /tmp/c-14.1-articles.csv
cmp /tmp/c-14.1-articles.csv inventory/2026-12-08/c-14.1-articles.csv
```

The [A-6.01 bilingual index](2026-12-08/a-6.01-articles.csv) records 274 numbered entries. The [chapter wiki](../coverage/public-administration/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument A-6.01 --chapter-only > /tmp/a-6.01-articles.csv
cmp /tmp/a-6.01-articles.csv inventory/2026-12-08/a-6.01-articles.csv
```

The [A-6.001 bilingual index](2026-12-08/a-6.001-articles.csv) records 206 numbered entries. The [chapter wiki](../coverage/financial-administration/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument A-6.001 --chapter-only > /tmp/a-6.001-articles.csv
cmp /tmp/a-6.001-articles.csv inventory/2026-12-08/a-6.001-articles.csv
```

## Historical financial administration, public service and public contracting

The [A-6 bilingual index](2026-12-08/a-6-articles.csv) records 160 numbered entries. The [chapter wiki](../coverage/historical-financial-administration/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument A-6 --chapter-only > /tmp/a-6-articles.csv
cmp /tmp/a-6-articles.csv inventory/2026-12-08/a-6-articles.csv
```

The [F-3.1.1 bilingual index](2026-12-08/f-3.1.1-articles.csv) records 205 numbered entries. The [chapter wiki](../coverage/public-service/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument F-3.1.1 --chapter-only > /tmp/f-3.1.1-articles.csv
cmp /tmp/f-3.1.1-articles.csv inventory/2026-12-08/f-3.1.1-articles.csv
```

The [C-65.1 bilingual index](2026-12-08/c-65.1-articles.csv) records 244 numbered entries. The [chapter wiki](../coverage/public-contracting/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-65.1 --chapter-only > /tmp/c-65.1-articles.csv
cmp /tmp/c-65.1-articles.csv inventory/2026-12-08/c-65.1-articles.csv
```

## Sustainable development and environmental oversight

The [D-8.1.1 bilingual index](2026-12-08/d-8.1.1-articles.csv) records 38 numbered entries. The [chapter wiki](../coverage/sustainable-development/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument D-8.1.1 --chapter-only > /tmp/d-8.1.1-articles.csv
cmp /tmp/d-8.1.1-articles.csv inventory/2026-12-08/d-8.1.1-articles.csv
```

The [M-30.001 bilingual index](2026-12-08/m-30.001-articles.csv) records 171 numbered entries. The [chapter wiki](../coverage/environment-ministry/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument M-30.001 --chapter-only > /tmp/m-30.001-articles.csv
cmp /tmp/m-30.001-articles.csv inventory/2026-12-08/m-30.001-articles.csv
```

The [M-11.6 bilingual index](2026-12-08/m-11.6-articles.csv) records 98 numbered entries. The [chapter wiki](../coverage/environmental-enforcement/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument M-11.6 --chapter-only > /tmp/m-11.6-articles.csv
cmp /tmp/m-11.6-articles.csv inventory/2026-12-08/m-11.6-articles.csv
```

The [P-9.02 bilingual index](2026-12-08/p-9.02-articles.csv) records 32 numbered entries. The [chapter wiki](../coverage/buildings-environmental-performance/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument P-9.02 --chapter-only > /tmp/p-9.02-articles.csv
cmp /tmp/p-9.02-articles.csv inventory/2026-12-08/p-9.02-articles.csv
```

## Water governance, dam safety and watercourses

The [C-6.2 bilingual index](2026-12-08/c-6.2-articles.csv) records 64 numbered entries. The [chapter wiki](../coverage/water-governance/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-6.2 --chapter-only > /tmp/c-6.2-articles.csv
cmp /tmp/c-6.2-articles.csv inventory/2026-12-08/c-6.2-articles.csv
```

The [S-3.1.01 bilingual index](2026-12-08/s-3.1.01-articles.csv) records 72 numbered entries. The [chapter wiki](../coverage/dam-safety/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument S-3.1.01 --chapter-only > /tmp/s-3.1.01-articles.csv
cmp /tmp/s-3.1.01-articles.csv inventory/2026-12-08/s-3.1.01-articles.csv
```

The [R-13 bilingual index](2026-12-08/r-13-articles.csv) records 128 numbered entries. The [chapter wiki](../coverage/watercourses/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument R-13 --chapter-only > /tmp/r-13-articles.csv
cmp /tmp/r-13-articles.csv inventory/2026-12-08/r-13-articles.csv
```

## Natural heritage, threatened species and historical water preservation

The [C-61.01 bilingual index](2026-12-08/c-61.01-articles.csv) records 161 numbered entries. The [chapter wiki](../coverage/natural-heritage/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-61.01 --chapter-only > /tmp/c-61.01-articles.csv
cmp /tmp/c-61.01-articles.csv inventory/2026-12-08/c-61.01-articles.csv
```

The [P-18.1 bilingual index](2026-12-08/p-18.1-articles.csv) records 6 numbered entries. The [chapter wiki](../coverage/water-resources-preservation/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument P-18.1 --chapter-only > /tmp/p-18.1-articles.csv
cmp /tmp/p-18.1-articles.csv inventory/2026-12-08/p-18.1-articles.csv
```

The [E-12.01 bilingual index](2026-12-08/e-12.01-articles.csv) records 71 numbered entries. The [chapter wiki](../coverage/threatened-species/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument E-12.01 --chapter-only > /tmp/e-12.01-articles.csv
cmp /tmp/e-12.01-articles.csv inventory/2026-12-08/e-12.01-articles.csv
```

## Conservation council, parks, wildlife and forest development

The [C-56.1 bilingual index](2026-12-08/c-56.1-articles.csv) records 29 numbered entries. The [chapter wiki](../coverage/historical-conservation-council/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-56.1 --chapter-only > /tmp/c-56.1-articles.csv
cmp /tmp/c-56.1-articles.csv inventory/2026-12-08/c-56.1-articles.csv
```

The [P-9 bilingual index](2026-12-08/p-9-articles.csv) records 34 numbered entries. The [chapter wiki](../coverage/parks-act/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument P-9 --chapter-only > /tmp/p-9-articles.csv
cmp /tmp/p-9-articles.csv inventory/2026-12-08/p-9-articles.csv
```

The [C-61 bilingual index](2026-12-08/c-61-articles.csv) records 96 numbered entries. The [chapter wiki](../coverage/historical-wildlife-conservation/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-61 --chapter-only > /tmp/c-61-articles.csv
cmp /tmp/c-61-articles.csv inventory/2026-12-08/c-61-articles.csv
```

The [A-18.1 bilingual index](2026-12-08/a-18.1-articles.csv) records 411 numbered entries. The [chapter wiki](../coverage/sustainable-forest-development/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument A-18.1 --chapter-only > /tmp/a-18.1-articles.csv
cmp /tmp/a-18.1-articles.csv inventory/2026-12-08/a-18.1-articles.csv
```

The A-18.1 regulation archive supplies two replaced instruments. The [regulations register](../coverage/sustainable-forest-development/regulations.md) links their section inventories and identifies their successor instruments.

```sh
python3 inventory/tools/index_civil_code.py 20261208_reglements.zip --regulation --instrument A-18.1,R.10 --chapter-only > /tmp/a-18.1-r.10-articles.csv
cmp /tmp/a-18.1-r.10-articles.csv inventory/2026-12-08/a-18.1-r.10-articles.csv
python3 inventory/tools/index_civil_code.py 20261208_reglements.zip --regulation --instrument A-18.1,R.11 --chapter-only > /tmp/a-18.1-r.11-articles.csv
cmp /tmp/a-18.1-r.11-articles.csv inventory/2026-12-08/a-18.1-r.11-articles.csv
```

## Historical forestry and Northern Plan funding

The [F-4.1 bilingual index](2026-12-08/f-4.1-articles.csv) records 563 numbered entries. The [chapter wiki](../coverage/historical-forest-act/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument F-4.1 --chapter-only > /tmp/f-4.1-articles.csv
cmp /tmp/f-4.1-articles.csv inventory/2026-12-08/f-4.1-articles.csv
```

The [F-3.3 bilingual index](2026-12-08/f-3.3-articles.csv) records 10 numbered entries. The [chapter wiki](../coverage/historical-forestry-fund/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument F-3.3 --chapter-only > /tmp/f-3.3-articles.csv
cmp /tmp/f-3.3-articles.csv inventory/2026-12-08/f-3.3-articles.csv
```

The [F-3.2.1.1.1 bilingual index](2026-12-08/f-3.2.1.1.1-articles.csv) records 28 numbered entries. The [chapter wiki](../coverage/northern-plan-fund/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument F-3.2.1.1.1 --chapter-only > /tmp/f-3.2.1.1.1-articles.csv
cmp /tmp/f-3.2.1.1.1-articles.csv inventory/2026-12-08/f-3.2.1.1.1-articles.csv
```

## Forestry credit, administration and professions

The [C-42 bilingual index](2026-12-08/c-42-articles.csv) records 70 numbered entries. The [chapter wiki](../coverage/timber-driving-companies/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-42 --chapter-only > /tmp/c-42-articles.csv
cmp /tmp/c-42-articles.csv inventory/2026-12-08/c-42-articles.csv
```

The [C-78.1 bilingual index](2026-12-08/c-78.1-articles.csv) records 73 numbered entries. The [chapter wiki](../coverage/private-forestry-credit/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-78.1 --chapter-only > /tmp/c-78.1-articles.csv
cmp /tmp/c-78.1-articles.csv inventory/2026-12-08/c-78.1-articles.csv
```

The [C-78 bilingual index](2026-12-08/c-78-articles.csv) records 64 numbered entries. The [chapter wiki](../coverage/forestry-credit/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-78 --chapter-only > /tmp/c-78-articles.csv
cmp /tmp/c-78-articles.csv inventory/2026-12-08/c-78-articles.csv
```

The [T-9 bilingual index](2026-12-08/t-9-articles.csv) records 169 numbered entries. The [chapter wiki](../coverage/historical-lands-and-forests/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument T-9 --chapter-only > /tmp/t-9-articles.csv
cmp /tmp/t-9-articles.csv inventory/2026-12-08/t-9-articles.csv
```

The [I-10 bilingual index](2026-12-08/i-10-articles.csv) records 15 numbered entries. The [chapter wiki](../coverage/forest-engineers/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument I-10 --chapter-only > /tmp/i-10-articles.csv
cmp /tmp/i-10-articles.csv inventory/2026-12-08/i-10-articles.csv
```

The [M-11 bilingual index](2026-12-08/m-11-articles.csv) records 8 numbered entries. The [chapter wiki](../coverage/historical-forestry-merit/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument M-11 --chapter-only > /tmp/m-11-articles.csv
cmp /tmp/m-11-articles.csv inventory/2026-12-08/m-11-articles.csv
```

The [M-11.1 bilingual index](2026-12-08/m-11.1-articles.csv) records 14 numbered entries. The [chapter wiki](../coverage/forestry-merit/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument M-11.1 --chapter-only > /tmp/m-11.1-articles.csv
cmp /tmp/m-11.1-articles.csv inventory/2026-12-08/m-11.1-articles.csv
```

The [R-1 bilingual index](2026-12-08/r-1-articles.csv) records 6 numbered entries. The [chapter wiki](../coverage/historical-forestry-schools/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument R-1 --chapter-only > /tmp/r-1-articles.csv
cmp /tmp/r-1-articles.csv inventory/2026-12-08/r-1-articles.csv
```

The [U-2 bilingual index](2026-12-08/u-2-articles.csv) records 9 numbered entries. The [chapter wiki](../coverage/historical-forest-resources-use/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument U-2 --chapter-only > /tmp/u-2-articles.csv
cmp /tmp/u-2-articles.csv inventory/2026-12-08/u-2-articles.csv
```

The [S-12 bilingual index](2026-12-08/s-12-articles.csv) records 41 numbered entries. The [chapter wiki](../coverage/historical-forestry-corporation/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument S-12 --chapter-only > /tmp/s-12-articles.csv
cmp /tmp/s-12-articles.csv inventory/2026-12-08/s-12-articles.csv
```

The [P-25 bilingual index](2026-12-08/p-25-articles.csv) records 5 numbered entries. The [chapter wiki](../coverage/historical-pulpwood-price/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument P-25 --chapter-only > /tmp/p-25-articles.csv
cmp /tmp/p-25-articles.csv inventory/2026-12-08/p-25-articles.csv
```

The [A-29.1 bilingual index](2026-12-08/a-29.1-articles.csv) records 64 numbered entries. The [chapter wiki](../coverage/historical-farm-forestry-loan-insurance/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument A-29.1 --chapter-only > /tmp/a-29.1-articles.csv
cmp /tmp/a-29.1-articles.csv inventory/2026-12-08/a-29.1-articles.csv
```

## Mining, taxation and professions

The [M-13.1 bilingual index](2026-12-08/m-13.1-articles.csv) records 520 numbered entries. The [chapter wiki](../coverage/mining-act/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument M-13.1 --chapter-only > /tmp/m-13.1-articles.csv
cmp /tmp/m-13.1-articles.csv inventory/2026-12-08/m-13.1-articles.csv
```

The [M-13 bilingual index](2026-12-08/m-13-articles.csv) records 356 numbered entries. The [chapter wiki](../coverage/historical-mining-act/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument M-13 --chapter-only > /tmp/m-13-articles.csv
cmp /tmp/m-13-articles.csv inventory/2026-12-08/m-13-articles.csv
```

The [I-0.4 bilingual index](2026-12-08/i-0.4-articles.csv) records 269 numbered entries. The [chapter wiki](../coverage/mining-tax/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument I-0.4 --chapter-only > /tmp/i-0.4-articles.csv
cmp /tmp/i-0.4-articles.csv inventory/2026-12-08/i-0.4-articles.csv
```

The [I-13.1.2 bilingual index](2026-12-08/i-13.1.2-articles.csv) records 37 numbered entries. The [chapter wiki](../coverage/mining-institute/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument I-13.1.2 --chapter-only > /tmp/i-13.1.2-articles.csv
cmp /tmp/i-13.1.2-articles.csv inventory/2026-12-08/i-13.1.2-articles.csv
```

The [M-11.5 bilingual index](2026-12-08/m-11.5-articles.csv) records 55 numbered entries. The [chapter wiki](../coverage/extractive-transparency/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument M-11.5 --chapter-only > /tmp/m-11.5-articles.csv
cmp /tmp/m-11.5-articles.csv inventory/2026-12-08/m-11.5-articles.csv
```

The [C-47 bilingual index](2026-12-08/c-47-articles.csv) records 25 numbered entries. The [chapter wiki](../coverage/mining-companies/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-47 --chapter-only > /tmp/c-47-articles.csv
cmp /tmp/c-47-articles.csv inventory/2026-12-08/c-47-articles.csv
```

The [G-1.01 bilingual index](2026-12-08/g-1.01-articles.csv) records 25 numbered entries. The [chapter wiki](../coverage/geologists/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument G-1.01 --chapter-only > /tmp/g-1.01-articles.csv
cmp /tmp/g-1.01-articles.csv inventory/2026-12-08/g-1.01-articles.csv
```

The [V-6 bilingual index](2026-12-08/v-6-articles.csv) records 11 numbered entries. The [chapter wiki](../coverage/historical-mining-villages/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument V-6 --chapter-only > /tmp/v-6-articles.csv
cmp /tmp/v-6-articles.csv inventory/2026-12-08/v-6-articles.csv
```

The [V-7 bilingual index](2026-12-08/v-7-articles.csv) records 16 numbered entries. The [chapter wiki](../coverage/historical-mining-towns/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument V-7 --chapter-only > /tmp/v-7-articles.csv
cmp /tmp/v-7-articles.csv inventory/2026-12-08/v-7-articles.csv
```

The [I-7 bilingual index](2026-12-08/i-7-articles.csv) records 16 numbered entries. The [chapter wiki](../coverage/historical-mine-disease-indemnities/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument I-7 --chapter-only > /tmp/i-7-articles.csv
cmp /tmp/i-7-articles.csv inventory/2026-12-08/i-7-articles.csv
```

The [S-26 bilingual index](2026-12-08/s-26-articles.csv) records 26 numbered entries. The [chapter wiki](../coverage/historical-mineral-exploration-partnerships/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument S-26 --chapter-only > /tmp/s-26-articles.csv
cmp /tmp/s-26-articles.csv inventory/2026-12-08/s-26-articles.csv
```

The [M-13.1, r. 0.2 bilingual index](2026-12-08/m-13.1-r.0.2-articles.csv) records four archived sections. The [related regulation register](../coverage/mining-act/schedules-and-delegation.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_reglements.zip --regulation --instrument M-13.1,R.0.2 --chapter-only > /tmp/m-13.1-r.0.2-articles.csv
cmp /tmp/m-13.1-r.0.2-articles.csv inventory/2026-12-08/m-13.1-r.0.2-articles.csv
```

The [I-0.4, r. 1 bilingual index](2026-12-08/i-0.4-r.1-articles.csv) records five archived sections. The [related regulation register](../coverage/mining-tax/schedule-and-historical-allowance.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_reglements.zip --regulation --instrument I-0.4,R.1 --chapter-only > /tmp/i-0.4-r.1-articles.csv
cmp /tmp/i-0.4-r.1-articles.csv inventory/2026-12-08/i-0.4-r.1-articles.csv
```

## Petroleum products, cessation, storage and pipelines

The [S-34.1 bilingual index](2026-12-08/s-34.1-articles.csv) records 301 numbered entries. The [chapter wiki](../coverage/natural-gas-storage-and-pipelines/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument S-34.1 --chapter-only > /tmp/s-34.1-articles.csv
cmp /tmp/s-34.1-articles.csv inventory/2026-12-08/s-34.1-articles.csv
```

The [R-1.01 bilingual index](2026-12-08/r-1.01-articles.csv) records 78 numbered entries. The [chapter wiki](../coverage/petroleum-exploration-cessation/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument R-1.01 --chapter-only > /tmp/r-1.01-articles.csv
cmp /tmp/r-1.01-articles.csv inventory/2026-12-08/r-1.01-articles.csv
```

The [P-30.01 bilingual index](2026-12-08/p-30.01-articles.csv) records 118 numbered entries. The [chapter wiki](../coverage/petroleum-products/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument P-30.01 --chapter-only > /tmp/p-30.01-articles.csv
cmp /tmp/p-30.01-articles.csv inventory/2026-12-08/p-30.01-articles.csv
```

The [C-31 bilingual index](2026-12-08/c-31-articles.csv) records 45 numbered entries. The [chapter wiki](../coverage/historical-petroleum-products-trade/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-31 --chapter-only > /tmp/c-31-articles.csv
cmp /tmp/c-31-articles.csv inventory/2026-12-08/c-31-articles.csv
```

The [S-34.1,R.2 bilingual index](2026-12-08/s-34.1-r.2-articles.csv) records 336 regulation sections. The [regulation register](../coverage/natural-gas-storage-and-pipelines/land-regulation.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_reglements.zip --regulation --instrument S-34.1,R.2 --chapter-only > /tmp/s-34.1-r.2-articles.csv
cmp /tmp/s-34.1-r.2-articles.csv inventory/2026-12-08/s-34.1-r.2-articles.csv
```

The [P-30.01,R.0.1 bilingual index](2026-12-08/p-30.01-r.0.1-articles.csv) records 16 regulation sections. The [regulation register](../coverage/petroleum-products/low-carbon-content-regulation.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_reglements.zip --regulation --instrument P-30.01,R.0.1 --chapter-only > /tmp/p-30.01-r.0.1-articles.csv
cmp /tmp/p-30.01-r.0.1-articles.csv inventory/2026-12-08/p-30.01-r.0.1-articles.csv
```

## Energy regulation, utilities and installations

The [R-6.01 bilingual index](2026-12-08/r-6.01-articles.csv) records 275 numbered entries. The [chapter wiki](../coverage/energy-board/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument R-6.01 --chapter-only > /tmp/r-6.01-articles.csv
cmp /tmp/r-6.01-articles.csv inventory/2026-12-08/r-6.01-articles.csv
```

The [H-5 bilingual index](2026-12-08/h-5-articles.csv) records 174 numbered entries. The [chapter wiki](../coverage/hydro-quebec/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument H-5 --chapter-only > /tmp/h-5-articles.csv
cmp /tmp/h-5-articles.csv inventory/2026-12-08/h-5-articles.csv
```

The [P-30.1.2 bilingual index](2026-12-08/p-30.1.2-articles.csv) records 6 numbered entries. The [chapter wiki](../coverage/hydro-domestic-assistance/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument P-30.1.2 --chapter-only > /tmp/p-30.1.2-articles.csv
cmp /tmp/p-30.1.2-articles.csv inventory/2026-12-08/p-30.1.2-articles.csv
```

The [E-23 bilingual index](2026-12-08/e-23-articles.csv) records 12 numbered entries. The [chapter wiki](../coverage/electric-power-export/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument E-23 --chapter-only > /tmp/e-23-articles.csv
cmp /tmp/e-23-articles.csv inventory/2026-12-08/e-23-articles.csv
```

The [S-41 bilingual index](2026-12-08/s-41-articles.csv) records 23 numbered entries. The [chapter wiki](../coverage/municipal-electric-power/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument S-41 --chapter-only > /tmp/s-41-articles.csv
cmp /tmp/s-41-articles.csv inventory/2026-12-08/s-41-articles.csv
```

The [N-1.01 bilingual index](2026-12-08/n-1.01-articles.csv) records 73 numbered entries. The [chapter wiki](../coverage/energy-efficiency-products/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument N-1.01 --chapter-only > /tmp/n-1.01-articles.csv
cmp /tmp/n-1.01-articles.csv inventory/2026-12-08/n-1.01-articles.csv
```

The [C-44 bilingual index](2026-12-08/c-44-articles.csv) records 102 numbered entries. The [chapter wiki](../coverage/utility-companies/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-44 --chapter-only > /tmp/c-44-articles.csv
cmp /tmp/c-44-articles.csv inventory/2026-12-08/c-44-articles.csv
```

The [M-37 bilingual index](2026-12-08/m-37-articles.csv) records 27 numbered entries. The [chapter wiki](../coverage/electric-and-gas-payment/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument M-37 --chapter-only > /tmp/m-37-articles.csv
cmp /tmp/m-37-articles.csv inventory/2026-12-08/m-37-articles.csv
```

The [E-1.2 bilingual index](2026-12-08/e-1.2-articles.csv) records 22 numbered entries. The [chapter wiki](../coverage/historical-appliance-efficiency/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument E-1.2 --chapter-only > /tmp/e-1.2-articles.csv
cmp /tmp/e-1.2-articles.csv inventory/2026-12-08/e-1.2-articles.csv
```

The [E-17.1 bilingual index](2026-12-08/e-17.1-articles.csv) records 34 numbered entries. The [chapter wiki](../coverage/historical-electricity-complaints/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument E-17.1 --chapter-only > /tmp/e-17.1-articles.csv
cmp /tmp/e-17.1-articles.csv inventory/2026-12-08/e-17.1-articles.csv
```

The [I-13.01 bilingual index](2026-12-08/i-13.01-articles.csv) records 56 numbered entries. The [chapter wiki](../coverage/historical-electrical-installations/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument I-13.01 --chapter-only > /tmp/i-13.01-articles.csv
cmp /tmp/i-13.01-articles.csv inventory/2026-12-08/i-13.01-articles.csv
```

The [E-1.1 bilingual index](2026-12-08/e-1.1-articles.csv) records 28 numbered entries. The [chapter wiki](../coverage/historical-building-energy/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument E-1.1 --chapter-only > /tmp/e-1.1-articles.csv
cmp /tmp/e-1.1-articles.csv inventory/2026-12-08/e-1.1-articles.csv
```

The [M-14.1 bilingual index](2026-12-08/m-14.1-articles.csv) records 82 numbered entries. The [chapter wiki](../coverage/economy-innovation-energy-ministry/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument M-14.1 --chapter-only > /tmp/m-14.1-articles.csv
cmp /tmp/m-14.1-articles.csv inventory/2026-12-08/m-14.1-articles.csv
```

The [M-3 bilingual index](2026-12-08/m-3-articles.csv) records 70 numbered entries. The [chapter wiki](../coverage/master-electricians/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument M-3 --chapter-only > /tmp/m-3-articles.csv
cmp /tmp/m-3-articles.csv inventory/2026-12-08/m-3-articles.csv
```

The [R-6.01, r. 4.2 bilingual index](2026-12-08/r-6.01-r.4.2-articles.csv) records 16 numbered mediation rules. The [regulation register](../coverage/energy-board/regulations.md) tracks formalization and the separate r. 4.3 redirect.

```sh
python3 inventory/tools/index_civil_code.py 20261208_reglements.zip --regulation --instrument R-6.01,R.4.2 --chapter-only > /tmp/r-6.01-r.4.2-articles.csv
cmp /tmp/r-6.01-r.4.2-articles.csv inventory/2026-12-08/r-6.01-r.4.2-articles.csv
```

## Building, building professions and public safety

The [B-1.1 bilingual index](2026-12-08/b-1.1-articles.csv) records 488 numbered entries. The [chapter wiki](../coverage/building-act/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument B-1.1 --chapter-only > /tmp/b-1.1-articles.csv
cmp /tmp/b-1.1-articles.csv inventory/2026-12-08/b-1.1-articles.csv
```

The [S-3 bilingual index](2026-12-08/s-3-articles.csv) records 50 numbered entries. The [chapter wiki](../coverage/historical-public-building-safety/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument S-3 --chapter-only > /tmp/s-3-articles.csv
cmp /tmp/s-3-articles.csv inventory/2026-12-08/s-3-articles.csv
```

The [S-2.4 bilingual index](2026-12-08/s-2.4-articles.csv) records 98 numbered entries. The [chapter wiki](../coverage/civil-protection/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument S-2.4 --chapter-only > /tmp/s-2.4-articles.csv
cmp /tmp/s-2.4-articles.csv inventory/2026-12-08/s-2.4-articles.csv
```

The [P-33 bilingual index](2026-12-08/p-33-articles.csv) records 7 numbered entries. The [chapter wiki](../coverage/historical-civil-protection/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument P-33 --chapter-only > /tmp/p-33-articles.csv
cmp /tmp/p-33-articles.csv inventory/2026-12-08/p-33-articles.csv
```

The [A-21 bilingual index](2026-12-08/a-21-articles.csv) records 33 numbered entries. The [chapter wiki](../coverage/architects/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument A-21 --chapter-only > /tmp/a-21-articles.csv
cmp /tmp/a-21-articles.csv inventory/2026-12-08/a-21-articles.csv
```

The [M-4 bilingual index](2026-12-08/m-4-articles.csv) records 69 numbered entries. The [chapter wiki](../coverage/master-pipe-mechanics/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument M-4 --chapter-only > /tmp/m-4-articles.csv
cmp /tmp/m-4-articles.csv inventory/2026-12-08/m-4-articles.csv
```

The [S-3.4 bilingual index](2026-12-08/s-3.4-articles.csv) records 200 numbered entries. The [chapter wiki](../coverage/fire-safety/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument S-3.4 --chapter-only > /tmp/s-3.4-articles.csv
cmp /tmp/s-3.4-articles.csv inventory/2026-12-08/s-3.4-articles.csv
```

The [Q-1 bilingual index](2026-12-08/q-1-articles.csv) records 96 numbered entries. The [chapter wiki](../coverage/historical-building-contractor-qualifications/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument Q-1 --chapter-only > /tmp/q-1-articles.csv
cmp /tmp/q-1-articles.csv inventory/2026-12-08/q-1-articles.csv
```

The [M-6 bilingual index](2026-12-08/m-6-articles.csv) records 26 numbered entries. The [chapter wiki](../coverage/stationary-enginemen/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument M-6 --chapter-only > /tmp/m-6-articles.csv
cmp /tmp/m-6-articles.csv inventory/2026-12-08/m-6-articles.csv
```

The [B-1.1, r. 1 bilingual index](2026-12-08/b-1.1-r.1-articles.csv) records 26 numbered entries. The [regulation archive register](../coverage/building-act/regulations.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_reglements.zip --regulation --instrument B-1.1,R.1 --chapter-only > /tmp/b-1.1-r.1-articles.csv
cmp /tmp/b-1.1-r.1-articles.csv inventory/2026-12-08/b-1.1-r.1-articles.csv
```

The [B-1.1, r. 8 bilingual index](2026-12-08/b-1.1-r.8-articles.csv) records 176 numbered entries. The [regulation archive register](../coverage/building-act/regulations.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_reglements.zip --regulation --instrument B-1.1,R.8 --chapter-only > /tmp/b-1.1-r.8-articles.csv
cmp /tmp/b-1.1-r.8-articles.csv inventory/2026-12-08/b-1.1-r.8-articles.csv
```

## Historical disaster protection and emergency communication centres

The [P-38.1 bilingual index](2026-12-08/p-38.1-articles.csv) records 64 numbered entries. The [chapter wiki](../coverage/historical-disaster-protection/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument P-38.1 --chapter-only > /tmp/p-38.1-articles.csv
cmp /tmp/p-38.1-articles.csv inventory/2026-12-08/p-38.1-articles.csv
```

The [C-8.2.1 bilingual index](2026-12-08/c-8.2.1-articles.csv) records 219 numbered entries. The [chapter wiki](../coverage/emergency-communication-centres/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-8.2.1 --chapter-only > /tmp/c-8.2.1-articles.csv
cmp /tmp/c-8.2.1-articles.csv inventory/2026-12-08/c-8.2.1-articles.csv
```

The [S-3.4, r. 1 paired index](2026-12-08/s-3.4-r.1-articles.csv) records 16 numbered entries. The [fire safety regulation register](../coverage/fire-safety/regulations.md) tracks sources and modeling.

```sh
python3 inventory/tools/index_civil_code.py 20261208_reglements.zip --regulation --instrument S-3.4,R.1 --chapter-only > /tmp/s-3.4-r.1-articles.csv
cmp /tmp/s-3.4-r.1-articles.csv inventory/2026-12-08/s-3.4-r.1-articles.csv
```

The [S-3.4, r. 1.1 paired index](2026-12-08/s-3.4-r.1.1-articles.csv) records 2 numbered entries. The [fire safety regulation register](../coverage/fire-safety/regulations.md) tracks sources and modeling.

```sh
python3 inventory/tools/index_civil_code.py 20261208_reglements.zip --regulation --instrument S-3.4,R.1.1 --chapter-only > /tmp/s-3.4-r.1.1-articles.csv
cmp /tmp/s-3.4-r.1.1-articles.csv inventory/2026-12-08/s-3.4-r.1.1-articles.csv
```

The [S-3.4, r. 2 paired index](2026-12-08/s-3.4-r.2-articles.csv) records 3 numbered entries. The [fire safety regulation register](../coverage/fire-safety/regulations.md) tracks sources and modeling.

```sh
python3 inventory/tools/index_civil_code.py 20261208_reglements.zip --regulation --instrument S-3.4,R.2 --chapter-only > /tmp/s-3.4-r.2-articles.csv
cmp /tmp/s-3.4-r.2-articles.csv inventory/2026-12-08/s-3.4-r.2-articles.csv
```

The [S-3.4, r. 3 paired index](2026-12-08/s-3.4-r.3-articles.csv) records 55 numbered entries. The [fire safety regulation register](../coverage/fire-safety/regulations.md) tracks sources and modeling.

```sh
python3 inventory/tools/index_civil_code.py 20261208_reglements.zip --regulation --instrument S-3.4,R.3 --chapter-only > /tmp/s-3.4-r.3-articles.csv
cmp /tmp/s-3.4-r.3-articles.csv inventory/2026-12-08/s-3.4-r.3-articles.csv
```

## Historical piping installations

The [I-12.1 bilingual index](2026-12-08/i-12.1-articles.csv) records 34 numbered entries. The [chapter wiki](../coverage/historical-piping-installations/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument I-12.1 --chapter-only > /tmp/i-12.1-articles.csv
cmp /tmp/i-12.1-articles.csv inventory/2026-12-08/i-12.1-articles.csv
```

The [M-4, r. 2 union index](2026-12-08/m-4-r.2-articles.csv) records 37 numbered entries, including five that appear only in the later French XML. The [regulation register](../coverage/master-pipe-mechanics/provincial-board-regulation.md) records the edition differences.

```sh
python3 inventory/tools/index_civil_code.py 20261208_reglements.zip --regulation --instrument M-4,R.2 --chapter-only --include-unpaired > /tmp/m-4-r.2-articles.csv
cmp /tmp/m-4-r.2-articles.csv inventory/2026-12-08/m-4-r.2-articles.csv
```

## Engineering and land survey

The [I-9 bilingual index](2026-12-08/i-9-articles.csv) records 38 numbered entries. The [chapter wiki](../coverage/engineers/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument I-9 --chapter-only > /tmp/i-9-articles.csv
cmp /tmp/i-9-articles.csv inventory/2026-12-08/i-9-articles.csv
```

The [A-22 bilingual index](2026-12-08/a-22-articles.csv) records 22 numbered entries. The [chapter wiki](../coverage/land-survey/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument A-22 --chapter-only > /tmp/a-22-articles.csv
cmp /tmp/a-22-articles.csv inventory/2026-12-08/a-22-articles.csv
```

The [A-23 bilingual index](2026-12-08/a-23-articles.csv) records 69 numbered entries. The [chapter wiki](../coverage/land-surveyors/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument A-23 --chapter-only > /tmp/a-23-articles.csv
cmp /tmp/a-23-articles.csv inventory/2026-12-08/a-23-articles.csv
```

## Engineering and land survey regulations

The [I-9,R.5 archive index](2026-12-08/i-9-r.5-articles.csv) records 19 numbered entries. The [regulation register](../coverage/engineers/regulations.md) records the edition scope.

```sh
python3 inventory/tools/index_civil_code.py 20261208_reglements.zip --regulation --instrument I-9,R.5 --chapter-only > /tmp/i-9-r.5-articles.csv
cmp /tmp/i-9-r.5-articles.csv inventory/2026-12-08/i-9-r.5-articles.csv
```

The [I-9,R.11 archive index](2026-12-08/i-9-r.11-articles.csv) records 32 numbered entries. The [regulation register](../coverage/engineers/regulations.md) records the edition scope.

```sh
python3 inventory/tools/index_civil_code.py 20261208_reglements.zip --regulation --instrument I-9,R.11 --chapter-only > /tmp/i-9-r.11-articles.csv
cmp /tmp/i-9-r.11-articles.csv inventory/2026-12-08/i-9-r.11-articles.csv
```

The [I-9,R.12.1 archive index](2026-12-08/i-9-r.12.1-articles.csv) records 4 numbered entries. The [regulation register](../coverage/engineers/regulations.md) records the edition scope.

```sh
python3 inventory/tools/index_civil_code.py 20261208_reglements.zip --regulation --instrument I-9,R.12.1 --chapter-only --include-unpaired > /tmp/i-9-r.12.1-articles.csv
cmp /tmp/i-9-r.12.1-articles.csv inventory/2026-12-08/i-9-r.12.1-articles.csv
```

The [A-23,R.2.1 archive index](2026-12-08/a-23-r.2.1-articles.csv) records 4 numbered entries. The [regulation register](../coverage/land-surveyors/regulations.md) records the edition scope.

```sh
python3 inventory/tools/index_civil_code.py 20261208_reglements.zip --regulation --instrument A-23,R.2.1 --chapter-only > /tmp/a-23-r.2.1-articles.csv
cmp /tmp/a-23-r.2.1-articles.csv inventory/2026-12-08/a-23-r.2.1-articles.csv
```

The [A-23,R.8 archive index](2026-12-08/a-23-r.8-articles.csv) records 19 numbered entries. The [regulation register](../coverage/land-surveyors/regulations.md) records the edition scope.

```sh
python3 inventory/tools/index_civil_code.py 20261208_reglements.zip --regulation --instrument A-23,R.8 --chapter-only > /tmp/a-23-r.8-articles.csv
cmp /tmp/a-23-r.8-articles.csv inventory/2026-12-08/a-23-r.8-articles.csv
```

The [A-23,R.14 archive index](2026-12-08/a-23-r.14-articles.csv) records 9 numbered entries. The [regulation register](../coverage/land-surveyors/regulations.md) records the edition scope.

```sh
python3 inventory/tools/index_civil_code.py 20261208_reglements.zip --regulation --instrument A-23,R.14 --chapter-only > /tmp/a-23-r.14-articles.csv
cmp /tmp/a-23-r.14-articles.csv inventory/2026-12-08/a-23-r.14-articles.csv
```

The [A-23,R.17 archive index](2026-12-08/a-23-r.17-articles.csv) records 14 numbered entries. The [regulation register](../coverage/land-surveyors/regulations.md) records the edition scope.

```sh
python3 inventory/tools/index_civil_code.py 20261208_reglements.zip --regulation --instrument A-23,R.17 --chapter-only > /tmp/a-23-r.17-articles.csv
cmp /tmp/a-23-r.17-articles.csv inventory/2026-12-08/a-23-r.17-articles.csv
```

## Workforce qualifications, benefits and labour mobility

The [F-5 bilingual index](2026-12-08/f-5-articles.csv) records 59 numbered entries. The [chapter wiki](../coverage/workforce-qualifications/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument F-5 --chapter-only > /tmp/f-5-articles.csv
cmp /tmp/f-5-articles.csv inventory/2026-12-08/f-5-articles.csv
```

The [D-8.3 bilingual index](2026-12-08/d-8.3-articles.csv) records 91 numbered entries. The [chapter wiki](../coverage/workforce-skills/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument D-8.3 --chapter-only > /tmp/d-8.3-articles.csv
cmp /tmp/d-8.3-articles.csv inventory/2026-12-08/d-8.3-articles.csv
```

The [R-15 bilingual index](2026-12-08/r-15-articles.csv) records 6 numbered entries. The [chapter wiki](../coverage/construction-complementary-benefits/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument R-15 --chapter-only > /tmp/r-15-articles.csv
cmp /tmp/r-15-articles.csv inventory/2026-12-08/r-15-articles.csv
```

The [C-30.1 bilingual index](2026-12-08/c-30.1-articles.csv) records 15 numbered entries. The [chapter wiki](../coverage/interprovincial-trade-and-mobility/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-30.1 --chapter-only > /tmp/c-30.1-articles.csv
cmp /tmp/c-30.1-articles.csv inventory/2026-12-08/c-30.1-articles.csv
```

The [C-64.01 bilingual index](2026-12-08/c-64.01-articles.csv) records 30 numbered entries. The [chapter wiki](../coverage/historical-housing-construction/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-64.01 --chapter-only > /tmp/c-64.01-articles.csv
cmp /tmp/c-64.01-articles.csv inventory/2026-12-08/c-64.01-articles.csv
```

The [D-8.3, r. 8 union index](2026-12-08/d-8.3-r.8-articles.csv) records two historical French sections. The English archive file supplies no numbered text. [Coverage](../coverage/workforce-skills/fund-investment-regulation.md)

```sh
python3 inventory/tools/index_civil_code.py 20261208_reglements.zip --regulation --chapter-only --include-unpaired --instrument D-8.3,R.8 > /tmp/d-8.3-r.8-articles.csv
cmp /tmp/d-8.3-r.8-articles.csv inventory/2026-12-08/d-8.3-r.8-articles.csv
```

## Commemorative days and historical floral emblem

The [J-1.02 bilingual index](2026-12-08/j-1.02-articles.csv) records 2 numbered entries. The [chapter wiki](../coverage/nelson-mandela-day/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument J-1.02 --chapter-only > /tmp/j-1.02-articles.csv
cmp /tmp/j-1.02-articles.csv inventory/2026-12-08/j-1.02-articles.csv
```

The [J-1.03 bilingual index](2026-12-08/j-1.03-articles.csv) records 2 numbered entries. The [chapter wiki](../coverage/perinatal-bereavement/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument J-1.03 --chapter-only > /tmp/j-1.03-articles.csv
cmp /tmp/j-1.03-articles.csv inventory/2026-12-08/j-1.03-articles.csv
```

The [E-5 bilingual index](2026-12-08/e-5-articles.csv) records 2 numbered entries. The [chapter wiki](../coverage/floral-emblem/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument E-5 --chapter-only > /tmp/e-5-articles.csv
cmp /tmp/e-5-articles.csv inventory/2026-12-08/e-5-articles.csv
```

## Québec emblems, regulation-making and official compilation

The [D-12.1 bilingual index](2026-12-08/d-12.1-articles.csv) records 16 numbered entries. The [chapter wiki](../coverage/quebec-flag-and-emblems/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument D-12.1 --chapter-only > /tmp/d-12.1-articles.csv
cmp /tmp/d-12.1-articles.csv inventory/2026-12-08/d-12.1-articles.csv
```

The [R-18.1 bilingual index](2026-12-08/r-18.1-articles.csv) records 33 numbered entries. The [chapter wiki](../coverage/regulations-act/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument R-18.1 --chapter-only > /tmp/r-18.1-articles.csv
cmp /tmp/r-18.1-articles.csv inventory/2026-12-08/r-18.1-articles.csv
```

The [R-2.2.0.0.2 bilingual index](2026-12-08/r-2.2.0.0.2-articles.csv) records 18 numbered entries. The [chapter wiki](../coverage/quebec-laws-compilation/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument R-2.2.0.0.2 --chapter-only > /tmp/r-2.2.0.0.2-articles.csv
cmp /tmp/r-2.2.0.0.2-articles.csv inventory/2026-12-08/r-2.2.0.0.2-articles.csv
```

## Historical official flag and statutory consolidation

The [D-13 bilingual index](2026-12-08/d-13-articles.csv) records 3 numbered entries. The [chapter wiki](../coverage/historical-quebec-flag/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument D-13 --chapter-only > /tmp/d-13-articles.csv
cmp /tmp/d-13-articles.csv inventory/2026-12-08/d-13-articles.csv
```

The [R-3 bilingual index](2026-12-08/r-3-articles.csv) records 37 numbered entries. The [chapter wiki](../coverage/historical-statutes-consolidation/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument R-3 --chapter-only > /tmp/r-3-articles.csv
cmp /tmp/r-3-articles.csv inventory/2026-12-08/r-3-articles.csv
```

## Government air service fund

The [F-3.2.2 bilingual index](2026-12-08/f-3.2.2-articles.csv) records 60 numbered entries. The [chapter wiki](../coverage/historical-government-air-service/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument F-3.2.2 --chapter-only > /tmp/f-3.2.2-articles.csv
cmp /tmp/f-3.2.2-articles.csv inventory/2026-12-08/f-3.2.2-articles.csv
```

## Historical public supplies and shared services

The [M-23.01 bilingual index](2026-12-08/m-23.01-articles.csv) records 47 numbered entries. The [chapter wiki](../coverage/historical-government-communications/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument M-23.01 --chapter-only > /tmp/m-23.01-articles.csv
cmp /tmp/m-23.01-articles.csv inventory/2026-12-08/m-23.01-articles.csv
```

The [C-8.1.1 bilingual index](2026-12-08/c-8.1.1-articles.csv) records 111 numbered entries. The [chapter wiki](../coverage/historical-shared-services/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-8.1.1 --chapter-only > /tmp/c-8.1.1-articles.csv
cmp /tmp/c-8.1.1-articles.csv inventory/2026-12-08/c-8.1.1-articles.csv
```

## Government procurement and technology infrastructure

The [C-7.01 bilingual index](2026-12-08/c-7.01-articles.csv) records 66 numbered entries. The [chapter wiki](../coverage/government-procurement-centre/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-7.01 --chapter-only > /tmp/c-7.01-articles.csv
cmp /tmp/c-7.01-articles.csv inventory/2026-12-08/c-7.01-articles.csv
```

The [I-8.4 bilingual index](2026-12-08/i-8.4-articles.csv) records 42 numbered entries. The [chapter wiki](../coverage/historical-technology-infrastructure/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument I-8.4 --chapter-only > /tmp/i-8.4-articles.csv
cmp /tmp/i-8.4-articles.csv inventory/2026-12-08/i-8.4-articles.csv
```

## Cybersecurity and digital technology ministry

The English XML inserts a sectionless title group before the first substantive part. The indexer skips the sectionless title when comparing part ordinals. Both editions mark section 5.2, fourth paragraph, as awaiting commencement.

The [M-17.1.1 bilingual index](2026-12-08/m-17.1.1-articles.csv) records 38 numbered entries. The [chapter wiki](../coverage/cybersecurity-and-digital-ministry/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument M-17.1.1 --chapter-only > /tmp/m-17.1.1-articles.csv
cmp /tmp/m-17.1.1-articles.csv inventory/2026-12-08/m-17.1.1-articles.csv
```

## Information resources, executive council and departments

The [G-1.03 bilingual index](2026-12-08/g-1.03-articles.csv) records 100 numbered entries. The [chapter wiki](../coverage/information-resources-governance/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument G-1.03 --chapter-only > /tmp/g-1.03-articles.csv
cmp /tmp/g-1.03-articles.csv inventory/2026-12-08/g-1.03-articles.csv
```

The [M-30 bilingual index](2026-12-08/m-30-articles.csv) records 81 numbered entries. The [chapter wiki](../coverage/executive-council/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument M-30 --chapter-only > /tmp/m-30-articles.csv
cmp /tmp/m-30-articles.csv inventory/2026-12-08/m-30-articles.csv
```

The [M-34 bilingual index](2026-12-08/m-34-articles.csv) records 2 numbered entries. The [chapter wiki](../coverage/government-departments/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument M-34 --chapter-only > /tmp/m-34-articles.csv
cmp /tmp/m-34-articles.csv inventory/2026-12-08/m-34-articles.csv
```

## International relations, rights and prerogatives

The [M-25.1 bilingual index](2026-12-08/m-25.1-articles.csv) records 38 numbered entries. The [chapter wiki](../coverage/historical-international-relations/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument M-25.1 --chapter-only > /tmp/m-25.1-articles.csv
cmp /tmp/m-25.1-articles.csv inventory/2026-12-08/m-25.1-articles.csv
```

The [M-25.1.1 bilingual index](2026-12-08/m-25.1.1-articles.csv) records 128 numbered entries. The [chapter wiki](../coverage/international-relations/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument M-25.1.1 --chapter-only > /tmp/m-25.1.1-articles.csv
cmp /tmp/m-25.1.1-articles.csv inventory/2026-12-08/m-25.1.1-articles.csv
```

The [E-20.2 bilingual index](2026-12-08/e-20.2-articles.csv) records 15 numbered entries. The [chapter wiki](../coverage/quebec-rights-and-prerogatives/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument E-20.2 --chapter-only > /tmp/e-20.2-articles.csv
cmp /tmp/e-20.2-articles.csv inventory/2026-12-08/e-20.2-articles.csv
```

## Regions, territorial vitality and the former metropolitan ministry

The [M-25.001 bilingual index](2026-12-08/m-25.001-articles.csv) records 76 numbered entries. The [chapter wiki](../coverage/historical-regions-ministry/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument M-25.001 --chapter-only > /tmp/m-25.001-articles.csv
cmp /tmp/m-25.001-articles.csv inventory/2026-12-08/m-25.001-articles.csv
```

The [O-1.3 bilingual index](2026-12-08/o-1.3-articles.csv) records 26 numbered entries. The [chapter wiki](../coverage/territorial-vitality/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument O-1.3 --chapter-only > /tmp/o-1.3-articles.csv
cmp /tmp/o-1.3-articles.csv inventory/2026-12-08/o-1.3-articles.csv
```

The [M-19.1.1 bilingual index](2026-12-08/m-19.1.1-articles.csv) records 31 numbered entries. The [chapter wiki](../coverage/historical-greater-montreal-ministry/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument M-19.1.1 --chapter-only > /tmp/m-19.1.1-articles.csv
cmp /tmp/m-19.1.1-articles.csv inventory/2026-12-08/m-19.1.1-articles.csv
```

## Economic development and higher education ministry statutes

The [M-30.01 bilingual index](2026-12-08/m-30.01-articles.csv) records 200 numbered entries. The [chapter wiki](../coverage/historical-economic-development-ministry/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument M-30.01 --chapter-only > /tmp/m-30.01-articles.csv
cmp /tmp/m-30.01-articles.csv inventory/2026-12-08/m-30.01-articles.csv
```

The [M-15.1.0.1 bilingual index](2026-12-08/m-15.1.0.1-articles.csv) records 221 numbered entries. The [chapter wiki](../coverage/higher-education-ministry/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument M-15.1.0.1 --chapter-only > /tmp/m-15.1.0.1-articles.csv
cmp /tmp/m-15.1.0.1-articles.csv inventory/2026-12-08/m-15.1.0.1-articles.csv
```

The [M-30.01, r. 2.1 provision index](2026-12-08/m-30.01-r.2.1-articles.csv) preserves 14 French entries with empty English provision fields. See the [coverage register](../coverage/historical-economic-development-ministry/research-fund-signature.md) for the conflicting replacement notices.

```sh
python3 inventory/tools/index_civil_code.py 20261208_reglements.zip --instrument M-30.01,R.2.1 --regulation --chapter-only --include-unpaired > /tmp/m-30.01-r.2.1-articles.csv
cmp /tmp/m-30.01-r.2.1-articles.csv inventory/2026-12-08/m-30.01-r.2.1-articles.csv
```

## University-level institutions, education ministry and Université du Québec

The [E-14.1 bilingual index](2026-12-08/e-14.1-articles.csv) records 18 numbered entries. The [chapter wiki](../coverage/university-level-institutions/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument E-14.1 --chapter-only > /tmp/e-14.1-articles.csv
cmp /tmp/e-14.1-articles.csv inventory/2026-12-08/e-14.1-articles.csv
```

The [M-15 bilingual index](2026-12-08/m-15-articles.csv) records 55 numbered entries. The [chapter wiki](../coverage/education-ministry/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument M-15 --chapter-only > /tmp/m-15-articles.csv
cmp /tmp/m-15-articles.csv inventory/2026-12-08/m-15-articles.csv
```

The [U-1 bilingual index](2026-12-08/u-1-articles.csv) records 76 numbered entries. The [chapter wiki](../coverage/universite-du-quebec/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument U-1 --chapter-only > /tmp/u-1-articles.csv
cmp /tmp/u-1-articles.csv inventory/2026-12-08/u-1-articles.csv
```

## General and vocational colleges and student financial assistance

The [C-29 bilingual index](2026-12-08/c-29-articles.csv) records 124 numbered entries. The [chapter wiki](../coverage/general-and-vocational-colleges/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument C-29 --chapter-only > /tmp/c-29-articles.csv
cmp /tmp/c-29-articles.csv inventory/2026-12-08/c-29-articles.csv
```

The [A-13.3 bilingual index](2026-12-08/a-13.3-articles.csv) records 77 numbered entries. The [chapter wiki](../coverage/student-financial-assistance/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument A-13.3 --chapter-only > /tmp/a-13.3-articles.csv
cmp /tmp/a-13.3-articles.csv inventory/2026-12-08/a-13.3-articles.csv
```

## College and education financial assistance regulations

The bilingual indices for [C-29, r. 1](2026-12-08/c-29-r.1-articles.csv), [C-29, r. 3](2026-12-08/c-29-r.3-articles.csv), and [A-13.3, r. 1](2026-12-08/a-13.3-r.1-articles.csv) record 3, 9 and 123 numbered entries respectively.

```sh
python3 inventory/tools/index_civil_code.py 20261208_reglements.zip --instrument C-29,R.1 --regulation --chapter-only > /tmp/c-29-r.1-articles.csv
python3 inventory/tools/index_civil_code.py 20261208_reglements.zip --instrument C-29,R.3 --regulation --chapter-only > /tmp/c-29-r.3-articles.csv
python3 inventory/tools/index_civil_code.py 20261208_reglements.zip --instrument A-13.3,R.1 --regulation --chapter-only > /tmp/a-13.3-r.1-articles.csv
```

## Former and current private education statutes

The [E-9 bilingual index](2026-12-08/e-9-articles.csv) records 89 numbered entries. The [chapter wiki](../coverage/historical-private-education/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument E-9 --chapter-only > /tmp/e-9-articles.csv
cmp /tmp/e-9-articles.csv inventory/2026-12-08/e-9-articles.csv
```

The [E-9.1 bilingual index](2026-12-08/e-9.1-articles.csv) records 243 numbered entries. The [chapter wiki](../coverage/private-education/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument E-9.1 --chapter-only > /tmp/e-9.1-articles.csv
cmp /tmp/e-9.1-articles.csv inventory/2026-12-08/e-9.1-articles.csv
```

The [E-9.1, r. 3 bilingual index](2026-12-08/e-9.1-r.3-articles.csv) records 17 numbered entries of the Regulation respecting private educational institutions at the preschool, elementary school and secondary school levels.

```sh
python3 inventory/tools/index_civil_code.py 20261208_reglements.zip --instrument E-9.1,R.3 --regulation --chapter-only > /tmp/e-9.1-r.3-articles.csv
cmp /tmp/e-9.1-r.3-articles.csv inventory/2026-12-08/e-9.1-r.3-articles.csv
```

## Public Education Act

The [I-13.3 bilingual index](2026-12-08/i-13.3-articles.csv) records 1126 numbered entries. The [chapter wiki](../coverage/public-education/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument I-13.3 --chapter-only > /tmp/i-13.3-articles.csv
cmp /tmp/i-13.3-articles.csv inventory/2026-12-08/i-13.3-articles.csv
```

The [Education Act regulation register](../coverage/public-education/regulations.md) links five bilingual indices with 74 numbered entries.

```sh
for regulation in 2.4 3 7 7.1 12; do
  python3 inventory/tools/index_civil_code.py 20261208_reglements.zip \
    --instrument "I-13.3,R.${regulation}" --regulation --chapter-only > "/tmp/i-13.3-r.${regulation}-articles.csv"
  cmp "/tmp/i-13.3-r.${regulation}-articles.csv" "inventory/2026-12-08/i-13.3-r.${regulation}-articles.csv"
done
```

## National Student Ombudsman

The [P-32.01 bilingual index](2026-12-08/p-32.01-articles.csv) records 103 numbered entries. The [chapter wiki](../coverage/national-student-ombudsman/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument P-32.01 --chapter-only > /tmp/p-32.01-articles.csv
cmp /tmp/p-32.01-articles.csv inventory/2026-12-08/p-32.01-articles.csv
```

## Cree, Inuit and Naskapi education and historical public elementary and secondary education

The [I-14 bilingual index](2026-12-08/i-14-articles.csv) records 835 numbered entries. The [chapter wiki](../coverage/cree-inuit-naskapi-education/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument I-14 --chapter-only > /tmp/i-14-articles.csv
cmp /tmp/i-14-articles.csv inventory/2026-12-08/i-14-articles.csv
```

The [E-8.1 bilingual index](2026-12-08/e-8.1-articles.csv) records 661 numbered entries. The [chapter wiki](../coverage/historical-public-elementary-secondary-education/README.md) tracks formalization.

```sh
python3 inventory/tools/index_civil_code.py 20261208_lois.zip --instrument E-8.1 --chapter-only > /tmp/e-8.1-articles.csv
cmp /tmp/e-8.1-articles.csv inventory/2026-12-08/e-8.1-articles.csv
```
