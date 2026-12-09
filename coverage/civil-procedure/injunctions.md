# Injunctions and originating application service

[Code of Civil Procedure](README.md) · [Coverage home](../README.md)

These provisions have partial, mechanically checked Lean models. Dates are publisher XML metadata.

| Provision | Modeled scope | Publisher date FR / EN | Remaining work |
|---|---|---|---|
| C-25.01, art. 509 | Superior Court order, categories of addressee, directions to refrain, cease or act, and service on parties and identified persons. | `20250604` / `20250604` | Determine covered organizations, officer or representative status, and how identified persons receive service. |
| C-25.01, art. 510 | Application before or during proceedings, urgent provisional relief before service, and ten-day limit absent consent. | `20160101` / `20160101` | Compute exact time, evaluate urgency and inability to file in time, and model service with presentation notice. |
| C-25.01, art. 511 | Apparent right and alternative necessity grounds for interlocutory relief. | `20160101` / `20160101` | Model evidence, discretion, suretyship, suspension and renewal. |
| C-25.01, art. 512 | Service route for the originating application according to filing and prior service. | `20160101` / `20160101` | Model actual service, recipient lists and the court-set deadline. |
| C-25.01, art. 513 | Prohibitions on restraining judicial proceedings or exercise of office and the Civil Code article 329 exception for exercise of office. | `20160101` / `20160101` | Apply the [Civil Code article 329 model](../civil-code/persons/directors-and-retroactive-personality.md) and substantiate the scope of the proposed injunction. |

Version applicability and legal review remain open.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/C-25.01#se:509)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/C-25.01#se:509)
· [Model](../../QuebecLaw/CivilProcedure/Injunctions.lean)
· [Examples](../../QuebecLaw/CivilProcedure/InjunctionsExamples.lean)
