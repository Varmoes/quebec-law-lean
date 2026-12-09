# Administration powers, duties and liability

[Property](README.md) · [Coverage home](../../README.md)

These provisions have partial, mechanically checked Lean models. Dates are publisher XML metadata.

| Provision | Modeled scope | Lean definitions and checked examples | Publisher date FR / EN |
|---|---|---|---|
| CCQ-1991, art. 1303 | Continue operation or use of productive property. Change of destination requires beneficiary authorization or court authorization in case of impediment. | `article1303MustContinueUseOrOperation`, `article1303ChangeDestinationPermitted`; checked operation and missing impediment. | `19990401` / `20140501` |
| CCQ-1991, art. 1304 | Invest administered money under rules for investments presumed sound. May change existing and self-made investments. | `article1304InvestmentCompliant`, `article1304ChangeableInvestments`; checked noncompliance and both investment origins. | `19990401` / `20140501` |
| CCQ-1991, art. 1305 | Necessary onerous alienation or hypothec with qualified authorization for debts, ordinary use or value preservation. Administrator can alienate perishable or rapidly depreciating property alone. | `article1305TransactionPermitted`, checked unapproved alienation and hypothec for perishable property. | `19990401` / `19990401` |
| CCQ-1991, art. 1306 | Full administration objectives to preserve and make productive, increase patrimony or secure appropriation as required by beneficiary interest or trust purpose. | `article1306ObjectiveRequired`, checked increase of patrimony. | `19990401` / `20160406` |
| CCQ-1991, art. 1307 | Full administrator may alienate by onerous title, charge with real right, change destination, invest or act as necessary or useful to discharge duties. | `article1307ActPermitted`, checked investment unrelated to duties. | `19990401` / `19990401` |
| CCQ-1991, art. 1308 | Compliance with law, constituting act and powers. Exemption for loss due to superior force, age, perishability or normal authorized use. | `article1308DutiesAndPowersRespected`, `article1308ExemptFromLiabilityForLoss`; checked lack of power and authorized use. | `19990401` / `20160406` |
| CCQ-1991, art. 1309 | Prudence, diligence, honesty and fidelity in best interest of beneficiary or purpose. | `article1309ConductCompliant`, checked missing honesty. | `19990401` / `19990401` |
| CCQ-1991, art. 1310 | Bars acting in personal or third person's interest and personal conflicts. Administrator who is also beneficiary acts in common interest with equal consideration. | `article1310ConductCompliant`, checked ordinary and beneficiary cases. | `19990401` / `19990401` |
| CCQ-1991, art. 1311 | Prompt disclosure of conflicting enterprise interests or rights against beneficiary or in administered property, with applicable nature and value. Constituting-act interests and rights excluded. Special recipient for supervised trust property. | `article1311DisclosureRequired`, `article1311DisclosureCompliant`; checked supervisor, exception and delay. | `19990401` / `20140501` |
| CCQ-1991, art. 1312 | Bar on self-contracting and non-successoral acquisition of rights absent express beneficiary or qualifying court authorization. | `article1312TransactionPermitted`, checked succession and court-authorization limit. | `19990401` / `20140501` |
| CCQ-1991, art. 1313 | Prohibits mixing administered and own property. | `article1313PropertySeparationCompliant`, checked mixing. | `19990401` / `19990401` |
| CCQ-1991, art. 1314 | Personal use of property or administrative information needs beneficiary consent or authority by law or constituting act. | `article1314UseForOwnBenefitPermitted`, checked consent. | `19990401` / `19990401` |
| CCQ-1991, art. 1315 | Gratuitous disposition only where inherent or for low-value property serving beneficiary or purpose. Renunciation of right needs valuable consideration. | `article1315GratuitousDispositionPermitted`, `article1315MayRenounceBeneficiaryOrPatrimonyRight`; checked beneficiary-interest and consideration gates. | `19990401` / `20020613` |
| CCQ-1991, art. 1316 | Standing to sue or be sued concerning administration and intervene in action regarding administered property. | `article1316ProceedingAvailable`, checked intervention scope. | `19990401` / `20140501` |
| CCQ-1991, art. 1317 | Impartiality among concurrent or successive beneficiaries taking account of respective rights. | `article1317ImpartialityDutyDischarged`, checked missing consideration. | `19990401` / `19990401` |
| CCQ-1991, art. 1318 | Possible judicial reduction of liability or damages given circumstances of assuming office, gratuitous administration, minority, or adult status under tutorship or protection mandate. | `article1318CourtMayReduce`, checked protective-status ground. | `20221101` / `20221101` |
| CCQ-1991, art. 1319 | Within powers, signing in beneficiary or trust patrimony's name excludes personal liability. Signing in own name entails liability subject to contracting third person's other rights. | `article1319PersonalLiability`, checked trust and own-name routes. | `19990401` / `20140501` |
| CCQ-1991, art. 1320 | Excess-of-powers liability absent sufficiently aware contracting third person or express or tacit beneficiary ratification. | `article1320ExcessPowersLiability`, checked ratification and resulting liability. | `19990401` / `20140501` |

## Remaining work

Determine administrative regime and powers, assess proper authorization and interests, apply the detailed investment rules, and establish loss causation, knowledge and ratification. Determine how conflicts are classified, disclosures are proved and the common interests of beneficiaries are assessed. Evaluate capacity, acts in one's own or another's name, litigation rules, exceptions and damages. Version applicability and legal review remain pending.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/CCQ-1991#se:1303)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1303)
· [Model](../../../QuebecLaw/Property/AdministrationPowersAndDuties.lean)
· [Examples](../../../QuebecLaw/Property/AdministrationPowersAndDutiesExamples.lean)
