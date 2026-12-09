# Lost things, ownership and accession

[Property](README.md) · [Coverage home](../../README.md)

These provisions have partial, mechanically checked Lean models. Dates are publisher XML metadata.

| Provision | Modeled scope | Lean definitions and checked examples | Publisher date FR / EN |
|---|---|---|---|
| CCQ-1991, art. 941 | Finder must declare discovery to peace officer, municipality of discovery or person in charge of location for prescription of thing or substituted price. After declaration, may keep, dispose as detainer or entrust to declaration recipient. | `article941PrescriptionDeclarationSatisfied`, `article941OptionsAfterDeclaration`; checked unauthorized recipient and available choices. | `19990401` / `19990401` |
| CCQ-1991, art. 942 | Holder may auction if no claim within 60 days and qualifying local newspaper notice published at least 10 days before auction. Immediate disposition for perishable goods. Alternatives after auction has no bidder, with destruction conditional on impossibility of sale or gift. | `article942AuctionNoticeSatisfied`, `article942AuctionAvailable`, `article942MayDisposeImmediately`, `article942AfterAuctionWithoutBidder`; checked day 9 versus 10 and destruction restriction. | `19990401` / `19990401` |
| CCQ-1991, art. 943 | State or municipality may auction movable with publication where reimbursement fails within 60 days after claim, competing title claims remain unsupported in the allotted period of at least 60 days, or court deposit is unclaimed after 60 days from notice or six months after final judgment or discontinuance if notice impossible. | `article943AuctionAvailable`, checked timely action by a claimant and no-notice court deposit route. | `19990401` / `20160406` |
| CCQ-1991, art. 944 | Entrusted goods become forgotten after 90 days without claim, measured from completion or agreed time. Disposition requires 90-day notice to entrusting person. | `article944EntrustedThingForgotten`, `article944HolderMayDispose`; checked both timing gates. | `19990401` / `19990401` |
| CCQ-1991, art. 945 | Auction or private sale for entrusted but forgotten goods, charitable gift if unsaleable, or discretionary disposition if donation also impossible. | `article945DispositionPermitted`, checked private sale and gift gate. | `19990401` / `19990401` |
| CCQ-1991, art. 946 | Revendication before prescription on offer to cover costs and work, holder's retention until payment, and recovery restricted after alienation to net sale proceeds despite article 1714. | `article946OwnerMayRevendicate`, `article946HolderMayRetainUntilPayment`, `article946NetSaleProceeds`, `article946PostAlienationRecovery`; checked alienation, retention and net recovery. | `19990401` / `19990401` |
| CCQ-1991, art. 947 | Use, enjoyment and disposition subject to law. Ownership admits modalities and dismemberments. | `article947MayExercise`, `article947OwnershipConfigurations`; checked legal restriction and categories. | `19990401` / `20151101` |
| CCQ-1991, art. 948 | Owner's accession right to production and things naturally or artificially united to property from union. | `article948OwnerHasAccessionRight`, checked incomplete union. | `19990401` / `19990401` |
| CCQ-1991, art. 949 | Owner takes fruits and revenues and bears own production costs. | `article949OwnerTakesFruitsAndRevenuesAndBearsOwnProductionCosts`, checked owner rule. | `19990401` / `19990401` |
| CCQ-1991, art. 950 | Owner bears risk of loss. | `article950LossRiskOnOwner`, checked owner rule. | `19990401` / `19990401` |
| CCQ-1991, art. 951 | Soil ownership extends above and below surface, with construction, works and plantings subject to public rights, including mines, hydrocarbons and underground waters. | `article951SoilOwnershipExtends`, `article951OwnerMayConstructWorkOrPlant`; checked below surface and public-rights restriction. | `20180920` / `20180920` |
| CCQ-1991, art. 952 | Compelled transfer requires lawful expropriation for public utility and just prior indemnity. | `article952CompelledTransferPermitted`, checked missing prior indemnity. | `19990401` / `20140501` |
| CCQ-1991, art. 953 | Owner may revendicate against possessor or detainer without right and object to encroachment or use unauthorized by owner or law. | `article953OwnerMayRevendicate`, `article953OwnerMayObject`; checked target and encroachment. | `19990401` / `19990401` |
| CCQ-1991, art. 954 | Accession to immovable is artificial when voluntary and natural when involuntary. | `article954ImmovableAccessionKind`, checked natural accession. | `19990401` / `19990401` |
| CCQ-1991, art. 955 | Constructions, works and plantings presumed made by immovable owner at their expense and belonging to them. | `article955Presumptions`, checked all three presumptions. | `19990401` / `19990401` |

## Remaining work

Determine finder versus holder status, appropriate recipients, legally computed periods and notices, title proof, perishing and disposal constraints, and acquisition by prescription. Assess work value and costs, apply article 1714 and related remedies, and establish ownership and applicable public rights, legal limits, title and adverse possession. Determine just compensation, lawful expropriation, encroachment and remedies, and evidence rebutting accession presumptions. Version applicability and legal review remain pending.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/CCQ-1991#se:941)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:941)
· [Model](../../../QuebecLaw/Property/LostThingsAndOwnership.lean)
· [Examples](../../../QuebecLaw/Property/LostThingsAndOwnershipExamples.lean)
