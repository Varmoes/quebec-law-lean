# Union dues, financial reporting and representation

[Labour Code](README.md) · [Coverage home](../README.md)

Fourteen operative provisions have partial, mechanically checked Lean models. Seven repealed provisions are recorded. Dates are publisher XML metadata, including the 2026 versions of the dues and financial disclosure provisions.

| Provision | Modeled scope and checked examples | Publisher date FR / EN |
|---|---|---|
| C-27, s. 47 | `section47DuesWithheld`, `section47RemittanceCompliant` cover principal and authorized optional dues for members and equivalent deductions for other unit employees, and monthly remittance with breakdown. Checked nonmember and deficient statement. | `20260402` / `20260402` |
| C-27, s. 47.0.1 | `section47_0_1ActivityCovered`, `section47_0_1OnlyOptionalDuesAllowed` cover qualifying legal challenges and specified advertising or social movement categories, exceptions, and optional funding for related expenditure when funded by dues. Checked defence exception and covered advertising. | `20260402` / `20260402` |
| C-27, s. 47.0.2 | `section47_0_2PresentationCompliant`, `section47_0_2VoterInformationRequired` cover annual meeting amounts and allocation, annual availability of summary and voting details, and employee information. Checked missing access. | `20260402` / `20260402` |
| C-27, s. 47.0.3 | `section47_0_3OptionalDuesAuthorized`, `section47_0_3EffectFromPresentationForAllUnitEmployees` cover secret ballot majority of unit employee voters, 30 days, 12 hours, and effect at presentation for all unit employees. Checked boundary and equality failure. | `20260402` / `20260402` |
| C-27, s. 47.0.4 | `section47_0_4PrincipalDuesExpenditureProhibited` covers covered expenditures funded by principal dues by certified association or affiliate. Checked qualifying expenditure. | `20261002` / `20261002` |
| C-27, s. 47.0.5 | `section47_0_5OnlyChapterIXApplies` covers enforcement for ss. 47.0.1–47.0.4. Checked noncompliance. | `20260402` / `20260402` |
| C-27, s. 47.1 | `section47_1AssociationAssurance`, `section47_1AffiliateAssurance`, `section47_1AssociationStatementsCompliance`, `section47_1AffiliateStatementsCompliance` cover annual financial reporting, review or audit thresholds, GAAP and free access. Checked threshold boundary and access. | `20260402` / `20260402` |
| C-27, s. 47.1.1 | `section47_1_1ExpenseMustBeIndividuallyListed`, `section47_1_1AssociationReportCompliant`, `section47_1_1AffiliateReportCompliant` cover prior fiscal year report, detailed uses of resources, expense thresholds and purposes, and free access. Checked tiered thresholds and omitted information. | `20260402` / `20260402` |
| C-27, s. 47.1.2 | `section47_1_2OnlyChapterIXApplies` covers enforcement of financial disclosure provisions. Checked noncompliance. | `20260402` / `20260402` |
| C-27, s. 47.1.3 | `section47_1_3AssociationMustPublish`, `section47_1_3AffiliateMustDecideAnnually` cover publication vote among eligible voting members and annual affiliate decision. Checked tie. | `20260402` / `20260402` |
| C-27, s. 47.2 | `section47_2DutyBreached` covers bad faith, arbitrariness, discrimination and serious negligence toward represented employees regardless of membership. Checked nonmember. | `19990401` / `19990401` |
| C-27, s. 47.2.1 | Repealed. | `20010715` / `20010715` |
| C-27, s. 47.3 | `section47_3TribunalComplaintAndWrittenReferralRequestRequired` covers complaint and written arbitration request for qualifying dismissal, discipline or claimed psychological harassment and suspected related breach. Checked qualifying route. | `20160101` / `20160101` |
| C-27, s. 47.4 | Repealed. | `20021125` / `20021125` |
| C-27, s. 47.5 | `section47_5ComplaintTimely`, `section47_5ReferralAvailable`, `section47_5GrievanceAndCostsRulesApply`, `section47_5OtherOrderAvailable` cover six-month filing, finding-based referral to ministerially appointed arbitrator, adapted grievance rules and costs borne by association, other necessary orders. Checked referral and filing. | `20160101` / `20160101` |
| C-27, s. 47.6 | `section47_6EmployerObjectionBarApplies` covers bar to employer citing association's grievance-procedure or deadline breach on referral. Checked qualifying objection. | `19990401` / `19991022` |
| C-27, s. 48 | Repealed. | `19990401` / `19990401` |
| C-27, s. 49 | Repealed. | `20021125` / `20021125` |
| C-27, s. 50 | Repealed. | `20021125` / `20021125` |
| C-27, s. 50.1 | Repealed. | `20021125` / `20021125` |
| C-27, s. 50.2 | Repealed. | `20021125` / `20021125` |

## Remaining work

Apply version and transition rules to withholding, expenditure and reporting. Establish actual affiliation, unit membership and vote eligibility, applicable expense and activity categorizations, forms, accounting and audit procedures. For s. 47.1.1, establish which body must include each expense in a report and apply reporting thresholds to underlying records. Determine proof, deadlines, Tribunal and arbitrator jurisdiction, remedies, and Chapter IX enforcement. Legal review remains pending.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/C-27#se:47)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/C-27#se:47)
· [Model](../../QuebecLaw/LabourCode/UnionDuesAndRepresentation.lean)
· [Examples](../../QuebecLaw/LabourCode/UnionDuesAndRepresentationExamples.lean)
