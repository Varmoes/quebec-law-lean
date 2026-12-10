# Historical automobile insurance contribution schedules

This topic records the three schedules of former A-25, r. 3.2. Both official archived editions record revocation on October 1, 2018 by the June 20, 2018 decision, cited as 2018 G.O. 2, 6135 in French and 2018 G.O. 2, 4201 in English. Section 53 provides for commencement on October 1, 2015 and preserves predecessor A-25, r. 3.1 for specified payments and entitlements before January 1, 2016. The models require verified applicability of the former regime and the archived tariff’s 2018 due year. Section 1 fixes statutory and regulatory cross-references as of June 19, 2014. Legal review remains pending.

- [Lean model](../../QuebecLaw/AutomobileInsurance/LaterContributionSchedules.lean)
- [Checked examples](../../QuebecLaw/AutomobileInsurance/LaterContributionSchedulesExamples.lean)
- [Official French source](https://www.legisquebec.gouv.qc.ca/fr/document/rc/A-25,%20r.%203.2)
- [Official English source](https://www.legisquebec.gouv.qc.ca/en/document/cr/A-25,%20r.%203.2)

| Provision | Status and modeled scope | XML date-eev (FR / EN) | XML full-id (FR / EN) | Remaining work |
| --- | --- | --- | --- | --- |
| A-25, r. 3.2, Schedule I | Indexed only. Both editions reference an external 33-page motorcycle list. Section 4(3)’s separate VIN-prefix route and rate are modeled using the substantive XML section. | `20180117` / `20180117` | `37364` / `37307` | Obtain both original attachments, check recorded digests and transcribe exact make, model and VIN rows. |
| A-25, r. 3.2, Schedule II | Historical partial model. The seven owner classes and the exclusions are modeled, together with the archived 2018 axle-based rates from section 4(10)–(11). | `20151001` / `20151001` | `37365` / `37308` | Verify a specific owner’s legal classification under the historically incorporated texts. |
| A-25, r. 3.2, Schedule III | Historical partial model. All nine entity names and the archived 2018 bus or minibus rate from section 4(12) are modeled. | `20151001` / `20151001` | `37366` / `37309` | Verify ownership and vehicle type and applicable tariff version. |

## Schedule I attachment metadata

| Edition | Source filename | Pages | Publisher digest |
| --- | --- | --- | --- |
| French | `A-25R3.2_FR_003_004.pdf` | 33 | `173E42DAF65BF8173CECD7C15D7D6C3B` |
| English | `A-25R3.2_EN_003_004.pdf` | 33 | `D98D849EEDD4EF3A2F320F84BAFAB80C` |

The available statute and regulation ZIPs lack both PDF files. The model takes verified Schedule I membership as an input. Section 4(3) treats the verified make/model and first ten VIN characters excluding the ninth, or the independent first-seven-character prefix `2SAAQQ4`, as alternative tested routes for a combustion-engine or electric motorcycle. The archived 2018 contribution is $1,187.54.

## Schedule II owner classes

| Item | Scope |
| --- | --- |
| 1 | Québec government or an agency as defined under A-19.1, s. 1, excluding listed state enterprises under C-24.2, r. 29, Schedule I and their subsidiaries. |
| 2 | Government of Canada. |
| 3 | Foreign government granting the same privilege to Québec. |
| 4 | School board. |
| 5 | Hospital centre defined under S-5, s. 1(h). |
| 6 | Qualifying public institution operating a general and specialized hospital, a psychiatric hospital or a residential and long-term care centre governed by S-4.2. |
| 7 | Recognized non-profit legal person exclusively devoted to charitable purposes under its constituting Act. |

| 2018 contribution | Two axles | Three or four axles | Five or more axles |
| --- | --- | --- | --- |
| Ordinary truck under section 4(10) | $105.84 | $172.35 | $299.94 |
| Schedule II truck or farm vehicle over 3,000 kg under section 4(11) | $87.66 | $112.68 | $176.33 |

## Schedule III transit authorities

| Item | Name in both archived editions |
| --- | --- |
| 1 | Société de transport de Montréal |
| 2 | Société de transport de Québec |
| 3 | Société de transport de l’Outaouais |
| 4 | Société de transport de Longueuil |
| 5 | Société de transport de Lévis |
| 6 | Société de transport de Laval |
| 7 | Société de transport de Trois-Rivières |
| 8 | Société de transport du Saguenay |
| 9 | Société de transport de Sherbrooke |

The archived 2018 contribution under section 4(12) is $1,684.33 for a bus or minibus owned by a listed authority.
