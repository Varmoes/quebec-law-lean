# Québec pension agreements with Germany, Austria and Switzerland

The paired official XML archives contain 11 numbered entries across these three implementing regulations. Eight are partially modeled and three record publisher omissions. The schedule index links the available article-level coverage. The model requires verified applicability of the regulation edition and independently established treaty coverage. The dates in the metadata columns are the publisher’s `date-eev` values.

- [Regulation inventory](regulations.md)
- [Lean model](../../QuebecLaw/QuebecPensionPlan/InternationalEurope.lean)
- [Checked examples](../../QuebecLaw/QuebecPensionPlan/InternationalEuropeExamples.lean)

| Instrument | Order | XML edition in both languages | Official FR / EN |
| --- | --- | --- | --- |
| Germany, R-9, r. 7.1 | D. / O.C. 62-2014 | 2016-01-01 | [FR](https://www.legisquebec.gouv.qc.ca/fr/document/rc/R-9,%20r.%207.1) / [EN](https://www.legisquebec.gouv.qc.ca/en/document/cr/R-9,%20r.%207.1) |
| Austria, R-9, r. 8.1 | D. / O.C. 1667-2023 | 2024-02-01 | [FR](https://www.legisquebec.gouv.qc.ca/fr/document/rc/R-9,%20r.%208.1) / [EN](https://www.legisquebec.gouv.qc.ca/en/document/cr/R-9,%20r.%208.1) |
| Switzerland, R-9, r. 40 | D. / O.C. 918-95 | 2012-09-01 | [FR](https://www.legisquebec.gouv.qc.ca/fr/document/rc/R-9,%20r.%2040) / [EN](https://www.legisquebec.gouv.qc.ca/en/document/cr/R-9,%20r.%2040) |

| Provision | Status and scope | XML date-eev FR / EN | XML full-id FR / EN | Remaining work |
| --- | --- | --- | --- | --- |
| R-9, r. 7.1, s. 1 | Partial model. Québec Pension Plan Act and regulations apply to persons covered by the Germany agreement signed at Québec on 20 April 2010. | `20140401` / `20140401` | `158212` / `158204` | Determine who is covered and which event dates qualify. |
| R-9, r. 7.1, s. 2 | Partial model. Application follows the agreement, final protocol and implementation arrangement in Schedules 1, 2 and 3 respectively. | `20140401` / `20140401` | `158213` / `158205` | See the linked partial schedule coverage and verify residual clauses. |
| R-9, r. 7.1, s. 3 | Partial model. Identifies the regulation replaced as R-9, r. 7. | `20140401` / `20140401` | `158214` / `158206` | Verify case-specific transition and effects on pre-existing claims. |
| R-9, r. 7.1, s. 4 | Omitted in both editions. | `20140401` / `20140401` | `158215` / `158207` | Consult D. / O.C. 62-2014 for original omitted text and any commencement terms. |
| R-9, r. 8.1, s. 1 | Partial model. Québec Pension Plan Act and regulations apply to persons covered by the Austria agreement signed at Montréal on 14 December 2022 and published in Schedule 1 (FR) / I (EN). | `20240201` / `20240201` | `239076` / `239069` | Determine covered persons and event dates under the agreement. |
| R-9, r. 8.1, s. 2 | Partial model. Application follows the agreement and the administrative arrangement signed at Montréal on 14 December 2022 and published in Schedule 2 (FR) / II (EN). | `20240201` / `20240201` | `239077` / `239070` | Formalize the schedule and its procedural requirements. |
| R-9, r. 8.1, s. 3 | Partial model. Both XML entries carry the amending type and specify replacement of R-9, r. 8 and r. 9. | `20240201` / `20240201` | `239078` / `239071` | Verify case-specific transition and effects on pre-existing claims. |
| R-9, r. 8.1, s. 4 | Omitted in both editions. | `20240201` / `20240201` | `239079` / `239072` | Consult D. / O.C. 1667-2023 for original omitted text and any commencement terms. |
| R-9, r. 40, s. 1 | Partial model. Québec Pension Plan Act and regulations apply to persons covered by the Swiss agreement signed on 25 February 1994 and published in Schedule I. | `20120901` / `20120901` | `158037` / `158030` | Determine who is covered and which event dates qualify. |
| R-9, r. 40, s. 2 | Partial model. Application follows the agreement, final protocol and administrative arrangement. Section 1 locates the agreement in Schedule I. Schedules II and III contain the protocol and arrangement respectively. | `20120901` / `20120901` | `158038` / `158031` | See the linked partial schedule coverage and verify residual clauses. |
| R-9, r. 40, s. 3 | Omitted in both editions. | `20120901` / `20120901` | `158039` / `158032` | Consult D. / O.C. 918-95 for original omitted text and any commencement terms. |

## Schedules

See [Austria schedule coverage](austria-schedules.md). The [Germany agreement](germany-agreement.md) and [Germany protocol and arrangement](germany-protocol-arrangement.md) have article-level models. The [Switzerland agreement](switzerland-agreement.md) and [Swiss protocol and arrangement](switzerland-protocol-arrangement.md) also have clause-level models.

| Regulation and schedule | Scope | XML code | XML date-eev FR / EN | XML full-id FR / EN |
| --- | --- | --- | --- | --- |
| R-9, r. 7.1, Schedule 1 | Agreement on Social Security | `sc-nb:1` | `20160101` / `20160101` | `158209` / `158201` |
| R-9, r. 7.1, Schedule 2 | Final Protocol | `sc-nb:2` | `20140401` / `20140401` | `158210` / `158202` |
| R-9, r. 7.1, Schedule 3 | Implementation Arrangement | `sc-nb:3` | `20160101` / `20160101` | `158211` / `158203` |
| R-9, r. 8.1, Schedule 1 (FR) / I (EN) | Understanding on Social Security | `sc-nb:1` | `20240201` / `20240201` | `239074` / `239067` |
| R-9, r. 8.1, Schedule 2 (FR) / II (EN) | Administrative Arrangement | `sc-nb:2` | `20240201` / `20240201` | `239075` / `239068` |
| R-9, r. 40, Schedule I | Understanding on Social Security | `sc-nb:1` | `20120901` / `20120901` | `158034` / `158027` |
| R-9, r. 40, Schedule II | Final Protocol | `sc-nb:2` | `20120901` / `20120901` | `158035` / `158028` |
| R-9, r. 40, Schedule III | Administrative Arrangement | `sc-nb:3` | `20120901` / `20120901` | `158036` / `158029` |

Both German schedule editions contain an editorial note on the CNESST name substitution beginning 1 January 2016 under S.Q. 2015, c. 15, s. 237. Schedule formalization still needs to cover persons and benefits, applicable legislation, contribution coordination, and administration and transition rules.
