# Public proceedings, time limits and representation

[Code of Civil Procedure](README.md) · [Coverage home](../README.md)

These provisions have partial, mechanically checked Lean models. Dates are publisher XML metadata.

| Provision | Modeled scope | Publisher date FR / EN |
|---|---|---|
| C-25.01, art. 78 | Criminal or penal notice on the specified reparation application at least 10 days before trial, statutory exceptions, service and postponement, waiver and court-shortened period. | `20160101` / `20160101` |
| C-25.01, art. 79 | Court may order invitation of Québec's Attorney General in a public-interest case. The Attorney General may intervene without formalities or proof of interest and appeal whether or not previously a party. | `20160101` / `20160101` |
| C-25.01, art. 80 | General bar against forced execution against Québec's Attorney General, real-action exception, and payment of a received final monetary judgment from appropriations or the Consolidated Revenue Fund. | `20160101` / `20160101` |
| C-25.01, art. 81 | Bar on covered judicial measures against public actors in a matter relating to statutory functions or authority, with a possible exception if lack or excess of jurisdiction is shown. | `20160101` / `20160101` |
| C-25.01, art. 82 | Saturdays and procedural holidays, urgent on-call hearing route, first-instance recess and mandatory case classes, pretrial availability check and priority ordering. | `20231229` / `20231229` |
| C-25.01, art. 83 | Trigger-date addition for whole days, calendar-month clipping, end-of-day expiry and search for the next working day when the nominal date is Saturday or a holiday. | `20160101` / `20160101` |
| C-25.01, art. 84 | Extension of strict periods for factual impossibility, extension or urgent shortening of ordinary periods where necessary, and possible relief from default after extension. | `20160101` / `20160101` |
| C-25.01, art. 85 | Sufficient interest before bringing a judicial application and listed factors for assessing a public-interest applicant. | `20160101` / `20160101` |
| C-25.01, art. 86 | Representation by lawyers, with notaries permitted for applications eligible for non-contentious procedure. | `20231024` / `20231024` |
| C-25.01, art. 87 | Categories requiring professional representation, the group exception, and the distinction between contentious and non-contentious proceedings. | `20221101` / `20221101` |
| C-25.01, art. 88 | Non-lawyer mandatary routes for qualifying small claims and execution proceeds distributions for legal persons or groups. | `20160101` / `20160101` |
| C-25.01, art. 89 | Listed representatives act in their own names and capacities. | `20221101` / `20221101` |

## Remaining work

Assess article 76 coverage, service, waiver, ministerial orders, the shortened deadline and irreparable prejudice. Determine public-interest status, statutory functions, jurisdiction, the application of real-action execution rules, and whether appropriations are available. Apply the Interpretation Act holiday calendar, expropriation provisions, and rules for court recess endpoints. Article 82's French text places the advance availability check on merits trials of other cases during recess, while the English refers to merits trials during the period generally. The check is modeled for cases where it applies. Supply a holiday and working-day calendar and a sufficient search interval for article 83. Determine evidence of impossible or urgent action, standing, classification of proceedings, and any further representation exceptions or conditions. Version applicability and legal review remain pending.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/C-25.01#se:78)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/C-25.01#se:78)
· [Model](../../QuebecLaw/CivilProcedure/PublicProceedingsTimeAndRepresentation.lean)
· [Examples](../../QuebecLaw/CivilProcedure/PublicProceedingsTimeAndRepresentationExamples.lean)
