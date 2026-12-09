# Dissolution and liquidation of legal persons

[Persons](README.md) · [Coverage home](../../README.md)

These provisions have partial, mechanically checked Lean models. Dates are publisher XML metadata.

| Provision | Modeled scope | Lean definitions and checked examples | Publisher date FR / EN |
|---|---|---|---|
| CCQ-1991, art. 355 | Annulment or cause provided by constituting act or law. Court confirmation of fulfilled condition, achieved or impossible object, or other legitimate cause. | `article355Dissolved`, checked annulment and absence of confirmation for impossibility. | `19990401` / `20151101` |
| CCQ-1991, art. 356 | Two-thirds of votes cast at meeting expressly convened for dissolution. Notice sent 30–45 days beforehand at a suitable time. | `article356NoticeCompliant`, `article356MeetingConsent`; checked both endpoints, late notice, insufficient support and no votes. | `19990401` / `20140501` |
| CCQ-1991, art. 357 | Continued juridical personality for liquidation purposes. | `article357PersonalityContinues`, checked liquidation purpose. | `19990401` / `19990401` |
| CCQ-1991, art. 358 | Directors' enterprise declaration, land-register application for co-owners' syndicate, and bylaw appointment. Liquidator must begin immediately. Directors' default can bring liability and permits an interested person to apply for appointment. | `article358DirectorsDutiesDischarged`, `article358LiquidatorCommencementCompliant`, `article358DirectorsPotentiallyLiable`, `article358InterestedPersonMayApply`; checked syndicate requirement and default implications. | `20110214` / `20110214` |
| CCQ-1991, art. 359 | Appointment and revocation notices filed in same place and manner as dissolution. Opposability from filing in enterprise register. | `article359NoticeFilingCompliant`, `article359OpposableToThirdPersons`; checked filing manner and revocation opposability. | `20110214` / `20110214` |
| CCQ-1991, art. 360 | Liquidator has seisin and full administration, and may demand documents and explanations about rights and obligations from directors or members. | `article360LiquidatorPowers`, `article360MayRequireDocumentOrExplanation`; checked powers and request scope. | `19990401` / `20151101` |
| CCQ-1991, art. 361 | Debts, contribution reimbursement, member partition in proportion to rights or equally, and State residue. Applies undivided-partition rules as needed. Third-party contributions go to a similarly purposed legal person or trust if possible, otherwise to the State or equally to members if of little value. | `article361OrdinarySequence`, `article361MemberPartition`, `article361UseUndividedPartitionRules`, `article361ThirdPersonContributionDestinations`; checked order and destination routes. | `19990401` / `19990401` |
| CCQ-1991, art. 362 | Retain books and records five years from closure, and longer if required as evidence. Discretionary disposal thereafter. | `article362MustRetainRecords`, `article362MayDisposeOfRecords`; checked retention, evidentiary extension and disposal. | `19990401` / `20140501` |
| CCQ-1991, art. 363 | Revenue Minister undertakes or continues liquidation with liquidator rights and obligations if incomplete after five years from filing dissolution notice, absent a court extension. | `article363RevenueMinisterTakesOverWithLiquidatorRightsAndObligations`, checked default and extension. | `20060401` / `20060401` |
| CCQ-1991, art. 364 | Compliant closure notice filed in same place and manner as dissolution notice closes liquidation. Register filing cancels other registrations concerning the person. | `article364LiquidationClosed`, `article364OtherRegistrationsCancelled`; checked filing compliance and scope of cancellation. | `20110214` / `20110214` |

## Remaining work

Determine and prove grounds for dissolution, validity of meeting votes and notice timing, and the scope of continued personality. Integrate special statutes, bylaws, registry and court procedure, liability standards and the applicable rules on administration of another's property. Determine how distribution interacts with insolvency, verify member entitlements and separate third-party property, assess comparable objectives, and resolve selection of a fallback destination for low-value property. Prove the relevant notice and closure dates, compute periods, and establish evidentiary needs and the effect of extensions. Version applicability and legal review remain pending.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/CCQ-1991#se:355)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:355)
· [Model](../../../QuebecLaw/Persons/LegalPersonDissolution.lean)
· [Examples](../../../QuebecLaw/Persons/LegalPersonDissolutionExamples.lean)
