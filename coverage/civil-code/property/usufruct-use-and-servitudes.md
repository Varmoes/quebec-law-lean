# Usufruct renunciation, use and servitudes

[Property](README.md) · [Coverage home](../../README.md)

These provisions have partial, mechanically checked Lean models. Dates are publisher XML metadata.

| Provision | Modeled scope | Lean definitions and checked examples | Publisher date FR / EN |
|---|---|---|---|
| CCQ-1991, art. 1169 | Usufructuary can renounce whole or part. Court fixes new obligations after partial renunciation absent agreement, considering scope, duration, fruits and revenues. | `article1169MayRenounce`, `article1169CourtSetsNewObligations`, `article1169NewObligationsFactors`; checked complete renunciation and lack of agreement or consideration. | `19990401` / `19990401` |
| CCQ-1991, art. 1170 | Total renunciation opposable to bare owner on service. Partial renunciation opposable from application or agreement. | `article1170OpposableFrom`, checked distinct events. | `19990401` / `20151101` |
| CCQ-1991, art. 1171 | Serious difficulty allows conversion demand against bare owner or joint or successive usufructuary. Absent agreement court fixes annuity when it confirms entitlement, considering scope, duration, fruits and revenues. | `article1171MayRequireAnnuity`, `article1171CourtDeterminesAnnuity`, `article1171AnnuityFactors`; checked respondent, court conditions and factors. | `19990401` / `19990401` |
| CCQ-1991, art. 1172 | Temporary use and fruits or income of another's property within needs of user and cohabitants or dependants. | `article1172UseWithinScope`, checked need restriction. | `19990401` / `20160406` |
| CCQ-1991, art. 1173 | Assignment and seizure require constituting authority or where silent a court order in user's interest and without owner injury. | `article1173OperationPermitted`, checked injury bar and express permission. | `19990401` / `20140501` |
| CCQ-1991, art. 1174 | User with right over part can use facilities intended for common use. | `article1174MayUseCommonFacility`, checked qualifying use. | `19990401` / `19990401` |
| CCQ-1991, art. 1175 | Entire production costs incurred, maintenance repairs and charges if all fruits and revenues taken or entire property used. Proportional contribution in partial case. | `article1175ProductionRepairAndChargesShare`, checked both branches. | `19990401` / `20140501` |
| CCQ-1991, art. 1176 | Other usufruct rules apply with adaptations. Conversion into annuity requires both assignability and seizability. | `article1176AdaptedUsufructRuleApplies`, checked both required characteristics. | `19990401` / `19990401` |
| CCQ-1991, art. 1177 | Servient immovable charged for dominant immovable of different owner, to tolerate use or abstain from acts of ownership. Extends to what is needed to exercise it. | `article1177ServitudeStructure`, `article1177ExtendsTo`; checked different owners and necessary exercise. | `19990401` / `19990401` |
| CCQ-1991, art. 1178 | Accessory affirmative obligation imposed for service or exploitation of immovable. | `article1178AffirmativeObligationPermitted`, checked service requirement. | `19990401` / `20140501` |
| CCQ-1991, art. 1179 | Continuous or discontinuous classification by actual intervention of holder. | `article1179Classification`, checked discontinuous case. | `19990401` / `20140501` |
| CCQ-1991, art. 1180 | Apparent or unapparent classification by external sign. | `article1180Classification`, checked unapparent case. | `19990401` / `19990401` |
| CCQ-1991, art. 1181 | Title from contract, will, owner's destination or law establishes servitude; possession alone cannot. | `article1181Established`, checked law and insufficient possession. | `19990401` / `20140501` |
| CCQ-1991, art. 1182 | Servitude follows both lands on transfer, subject to publication rules. | `article1182ServitudeRemainsAttached`, checked servient transfer. | `19990401` / `19990401` |
| CCQ-1991, art. 1183 | Owner's written destination anticipates division and immediately establishes nature, scope and situation on one part in favour of others. | `article1183WritingRequirementsMet`, checked missing determination. | `19990401` / `20140501` |
| CCQ-1991, art. 1184 | Default right to take necessary preservation or exercise measures at own expense, subject to title. Former condition restored on request when servitude ends. | `article1184DominantOwnerMayUndertakeAtOwnExpense`, `article1184MustRestoreFormerCondition`; checked title and restoration. | `19990401` / `19990401` |
| CCQ-1991, art. 1185 | Servient owner charged with works can be released by abandoning whole or sufficient part to dominant owner. | `article1185ReleasedFromWorks`, checked entirety and insufficient portion. | `19990401` / `19990401` |
| CCQ-1991, art. 1186 | Dominant owner may not aggravate burden, servient owner may not diminish exercise or convenience. Servient relocation requires interest, own expense and at least equivalent convenience. | `article1186DominantChangeBarApplies`, `article1186ServientChangeBarApplies`, `article1186ServientOwnerMayRelocate`; checked all branches. | `19990401` / `19990401` |
| CCQ-1991, art. 1187 | Dominant division preserves servitude for each portion without aggravation. All resulting lots use same place for right of way. | `article1187ContinuesForEachDominantPortion`, `article1187ExerciseAfterDominantDivisionPermitted`; checked continuity and location requirement. | `19990401` / `19990401` |
| CCQ-1991, art. 1188 | Servient division does not impair dominant owner's rights. | `article1188DominantRightsUnaffectedByServientDivision`, checked continuity. | `19990401` / `19990401` |
| CCQ-1991, art. 1189 | Right-of-way redemption for disproportionality of utility versus burden or depreciation, except enclosed land. Absent agreement court sets price when granting redemption, considering age and both lands' changes in value. | `article1189RedemptionAvailable`, `article1189CourtFixesPrice`, `article1189PriceFactors`; checked enclosure exception, court and valuation factors. | `19990401` / `19990401` |
| CCQ-1991, art. 1190 | Written agreement may exclude redemption for up to 30 years. | `article1190ExclusionPermitted`, checked 30- and 31-year terms. | `19990401` / `19990401` |

## Remaining work

Establish parties, notice, title, use, actual costs and needs, and court and agreement requirements. Compute appropriate obligations, annuity value and proportional contributions, and determine adaptations of usufruct rules to use. Establish servitude scope, land and title identity, ownership transfer and publication, relief from works, relocation convenience, and what constitutes aggravation or impairment on the facts. Evaluate enclosure, comparative burden and price of redemption, and determine the effects of written exclusion. Version applicability and legal review remain pending.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/CCQ-1991#se:1169)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1169)
· [Model](../../../QuebecLaw/Property/UsufructUseAndServitudes.lean)
· [Examples](../../../QuebecLaw/Property/UsufructUseAndServitudesExamples.lean)
