# Historical insurance contribution schedules

[Automobile insurance coverage](README.md)

Both regulation headers record revocation under the 17 June 2015 decision. The publisher’s chapter date and notice date marker are 1 October 2015. The French and English notices cite Gazette pages 2741 and 1791 respectively. The models require verified historical applicability in the case at hand.

[Lean model](../../QuebecLaw/AutomobileInsurance/HistoricalContributionSchedules.lean) · [Checked examples](../../QuebecLaw/AutomobileInsurance/HistoricalContributionSchedulesExamples.lean) · [French source](https://www.legisquebec.gouv.qc.ca/fr/document/rc/A-25,%20r.%203.1) · [English source](https://www.legisquebec.gouv.qc.ca/en/document/cr/A-25,%20r.%203.1)

| Provision | Status and scope | XML effective dates (FR / EN) | XML IDs (FR / EN) | Gaps |
| --- | --- | --- | --- | --- |
| A-25, r. 3.1, Schedule I | Partial model. Verified table-membership input and s. 2(3) route. | `20141230` / `20141230` | `37249` / `37191` | Both editions reference a 31-page PDF. The archived ZIP lacks both payloads, so make, model and VIN rows remain unverified. |
| A-25, r. 3.1, Schedule II | Partial model. Seven owner classes and class 1 exclusions for s. 2(10) and (11). | `20120901` / `20120901` | `37250` / `37192` | Verify underlying legal status, including A-19.1 and the historical C-24.2, r. 29 Schedule I. |
| A-25, r. 3.1, Schedule III | Partial model. Nine named entities for s. 2(12) and (13), preserving historical names and order. | `20120901` / `20120901` | `37251` / `37193` | Verify legal identity and applicable s. 2 vehicle class and payment year. |

## Schedule I

Both source entries use code `sc-nb:1`. French embeds `A-25R3.1_FR_001_002.pdf` with digest `F11C6CFE3A6CB19C329A2074AC258A09`. English embeds `A-25R3.1_EN_001_002.pdf` with digest `2E7EB1D1AC3F9D4D6E5F489CA814A942`. Source section 2(3) specifies make, model and the first ten VIN characters except the ninth. It separately prints the prefix `2SAAQQ4`. The Lean table route uses verified membership and displacement; the separate prefix is recorded without deciding how the surrounding displacement wording applies to that route.

## Schedule II

Both editions use code `sc-nb:2` and list the same seven entries.

| Paragraph | Historical owner class |
| --- | --- |
| 1 | Québec government or an A-19.1 s. 1 public agency, excluding the state-owned enterprises listed in C-24.2, r. 29 Schedule I and their subsidiaries |
| 2 | Government of Canada |
| 3 | Foreign government granting the same privilege to the Québec government |
| 4 | School board |
| 5 | Hospital centre defined by S-5, s. 1 first paragraph (h) |
| 6 | Public institution operating a general and specialized hospital, psychiatric hospital, or residential and long-term care centre governed by S-4.2 |
| 7 | Incorporated non-profit institution exclusively devoted to charitable works and recognized as such by its constituting Act |

## Schedule III

Both editions use code `sc-nb:3` and list these nine entities in the same order.

1. Société de transport de Montréal
2. Société de transport de Québec
3. Société de transport de l’Outaouais
4. Société de transport de Longueuil
5. Société de transport de Lévis
6. Société de transport de Laval
7. Société de transport de Trois-Rivières
8. Société de transport du Saguenay
9. Société de transport de Sherbrooke
