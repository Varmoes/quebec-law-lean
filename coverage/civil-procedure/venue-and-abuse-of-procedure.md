# Territorial jurisdiction, court powers and abuse of procedure

[Civil procedure](README.md) · [Coverage home](../README.md)

Seventeen provisions have partial Lean models and compiler-checked examples.
The dates are publisher XML metadata. Legal review is pending.

| Provision | Modeled scope | Publisher date FR / EN |
|---|---|---|
| C-25.01, art. 40 | Montréal appeal seat for listed districts and Québec seat for other valid districts. | `20160101` / `20160101` |
| C-25.01, art. 41 | Defendant domicile, fallback places and public-order-limited elected or agreed venue. | `20160101` / `20161201` |
| C-25.01, art. 42 | Additional places for contract performance, extracontractual liability and immovable claims. | `20160101` / `20160101` |
| C-25.01, art. 43 | Protected employment, consumer, insurance and principal-residence hypothec venues and unenforceability of contrary agreement against the protected person. | `20160101` / `20160101` |
| C-25.01, art. 44 | Personal integrity, status and capacity matters, institutional alternatives and qualifying review venue. | `20221101` / `20221101` |
| C-25.01, art. 45 | Family, opposition, adoption and judgment review options, including child's domicile and consent constraints. | `20160101` / `20160101` |
| C-25.01, art. 46 | Québec succession opening, alternative options for opening outside Québec and liquidator domicile in specified matters. | `20160101` / `20160101` |
| C-25.01, art. 47 | Incidental application brought before court of principal application. | `20160101` / `20160101` |
| C-25.01, art. 48 | Exceptional transfer by chief justice or chief judge for party or third-person interests or serious grounds. | `20160101` / `20160101` |
| C-25.01, art. 49 | Categories of general judicial power, including injunctive, protection and safeguard relief. | `20160608` / `20160608` |
| C-25.01, art. 50 | First-instance special procedure, including attendance, evidence and informal hearing with summons when interests may be affected. | `20160101` / `20161201` |
| C-25.01, art. 51 | Enumerated categories of abuse considered regardless of intent. | `20160101` / `20160101` |
| C-25.01, art. 51.1 | Non-exhaustive family-matter abuse review factors including litigation history, impact and power balance. | `20240604` / `20240604` |
| C-25.01, art. 52 | Burden shifting, separate pretrial notification and filing, summary denial, oral steps, additional evidence and priority. | `20240604` / `20240604` |
| C-25.01, art. 53 | Measures after established or apparent abuse, with additional conditions for provision for costs. | `20160101` / `20160101` |
| C-25.01, art. 54 | Reimbursement, damages, mandatory family-matter professional fees and disbursements, and later assessment or appellate remittal. | `20240604` / `20240604` |
| C-25.01, art. 55 | Prior chief justice or chief judge authorization requirement for further proceedings when abuse arises from quarrelsomeness. | `20160101` / `20160101` |

## Remaining work

Compute districts from locations and court records, and resolve precedence
among general, optional and protective venues. Determine the interaction of
child-domicile venue with the continuing-party consent requirement for
family judgment review. Define context-specific injunction standards,
proof, hearing records for oral abuse applications, calculation of deadlines,
available remedies and damages assessment. The facts supplied to the
model include legal findings such as abuse, public order and serious
grounds. Historical applicability requires separate review.

[Code of Civil Procedure, French, articles 40–55](https://www.legisquebec.gouv.qc.ca/fr/document/lc/C-25.01#se:40)
· [Code of Civil Procedure, English, articles 40–55](https://www.legisquebec.gouv.qc.ca/en/document/cs/C-25.01#se:40)
· [Model](../../QuebecLaw/CivilProcedure/VenueAndAbuseOfProcedure.lean)
· [Examples](../../QuebecLaw/CivilProcedure/VenueAndAbuseOfProcedureExamples.lean)
