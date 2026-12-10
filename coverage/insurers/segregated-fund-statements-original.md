# Original segregated fund statement regulation

[Insurers](README.md) · [Coverage home](../README.md)

Ministerial Order 2025-01 of January 8, 2025 approved without amendment the regulation made by AMF Decision 2024-PDG-0052 on December 20, 2024. The French and English texts appeared in Part 2 of the Gazette officielle du Québec on January 22, 2025, vol. 157, no. 4. Section 5 set commencement on January 1, 2026. The AMF identifies the regulation as A-32.1, r. 1.2. These models cover the original text. The AMF's October 23, 2025 bulletin lists a draft amendment. Verification of any subsequent enactment and the current consolidated text remains open. [French Gazette, pp. 718–723](https://lautorite.qc.ca/fileadmin/lautorite/reglementation/assurances-inst-depot/r-renseignements-fonds-distincts/2025-01-23/2025janv23-r-rens-fonds-distincts-final-fr.PDF) · [English Gazette, pp. 493–498](https://lautorite.qc.ca/fileadmin/lautorite/reglementation/assurances-inst-depot/r-renseignements-fonds-distincts/2025-01-23/2025janv23-r-rens-fonds-distincts-final-en.PDF)

[Lean definitions](../../QuebecLaw/Insurers/SegregatedFundStatementsOriginal.lean) · [Checked examples](../../QuebecLaw/Insurers/SegregatedFundStatementsOriginalExamples.lean)

| Provision | Status | Gazette FR / EN pages | Modeled scope and remaining work |
| --- | --- | --- | --- |
| M.D. 2025-01, s. 1 | Partially modeled | 718 / 493 | `regulationApplies` covers authorized insurers and the two contract routes. Model annuities, allocation of invested amounts and dividend provisions. |
| M.D. 2025-01, s. 2 | Partially modeled | 719 / 494 | `annualStatementComplies` captures the recipient, four-month limit, presentation and minimum content. Calculate deadlines for multiple fiscal years and link Schedule 1 data fields and section 4 exceptions. |
| M.D. 2025-01, s. 3 | Partially modeled | 719 / 494 | `penaltyGrounds` and `penaltyDollars` capture three failures and the $250 and $1,000 penalty levels. Model administrative process, discretion and the interaction with section 4. |
| M.D. 2025-01, s. 4 | Partially modeled | 719 / 494 | `TransitionalMetric`, `qualifyingDataHistory` and `transitionalPresentationComplies` cover the four eligible metrics, qualifying transfer histories, substitute information and notice. Compute windows after the transfer date and test whether the statement’s notice is substantially similar. |
| M.D. 2025-01, s. 5 | Partially modeled | 719 / 494 | `originalCommencementYYYYMMDD` records original commencement. Link version selection to applicable reporting periods. |
| M.D. 2025-01, Schedule 1 | Partially modeled | 719–723 / 494–498 | `scheduleContentComplies` captures general, performance, charges, individual fund, maturity and death benefit, and conditional withdrawal benefit phases. Verify the item-level fees and returns formulas, permitted approximations, required narratives, contract-holder and registered-plan change rules, and phase definitions. |

Independent legal review remains open.
