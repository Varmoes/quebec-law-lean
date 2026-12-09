# Commission and Tribunal transitions

[Administrative Labour Tribunal](README.md) · [Coverage home](../README.md)

Twenty historical transition provisions have partial Lean models. There are no inserted provisions or status markers in this range of the archived bilingual XML. Dates are section-level publisher version markers.

| Provision | Modeled scope and Lean declarations | Publisher date FR / EN | Remaining work |
| --- | --- | --- | --- |
| T-15.1, s. 240 | Labour standards surplus paid to consolidated revenue and credited to the Generations Fund. `compliantSurplusDisposition` | `20160101` / `20160101` | Establish qualifying balances and actual entries under R-2.2.0.1. |
| T-15.1, s. 241 | Earlier occupational health and safety calls for tenders retain the rules applicable at initiation. `tenderContinuesUnderInitiationRules` | `20160101` / `20160101` | Establish tender dates and historical rules. |
| T-15.1, s. 242 | Contract continuation at 1 January 2016 and priority of CNESST rules on conflict. `contractContinuesUnderCNESSTRules`, `cnesstRulePrevailsOverContract` | `20160101` / `20160101` | Determine contract status, subject matter and incompatibility. |
| T-15.1, s. 243 | Continuation of pending pay equity matters before CNESST. `matterContinuesBeforeCNESST` | `20160101` / `20160101` | Establish pendency and transition procedure. |
| T-15.1, s. 244 | Automatic CNESST substitution in proceedings involving former pay equity or labour standards commissions. `cnesstSubstitutesAsParty` | `20160101` / `20160101` | Identify proceedings, parties and the effect in the applicable procedural rules. |
| T-15.1, s. 245 | Deemed authorship of applicable regulations and bylaws, excluding internal bylaws. `instrumentDeemedMadeByCNESST` | `20160101` / `20160101` | Classify instruments and determine historical text and force. |
| T-15.1, s. 246 | Former occupational health and safety directors’ terms end on 31 December 2015. `commissionTermEndsOn` | `20160101` / `20160101` | Confirm role and incumbency. |
| T-15.1, s. 247 | Former occupational health and safety chair and CEO’s termination and appointment allowance. `commissionTermEndsOn`, `commissionDepartureTerms` | `20160101` / `20160101` | Resolve allowance terms and actual compensation. |
| T-15.1, s. 248 | Former occupational health and safety vice-chairs’ termination, allowance, and public service return. `commissionDepartureTerms`, `reintegratedUnderAppointmentInstrument` | `20160101` / `20160101` | Resolve allowance and instrument-specific return conditions. |
| T-15.1, s. 249 | Exception to S-2.1, s. 141, second paragraph, for CNESST chair taking office on 1 January 2016. `appointmentExceptedFromSection141SecondParagraph` | `20160101` / `20160101` | Verify appointment and integrate the cross-referenced rule. |
| T-15.1, s. 250 | Former labour standards directors’ terms end on 31 December 2015. `commissionTermEndsOn` | `20160101` / `20160101` | Confirm role and incumbency. |
| T-15.1, s. 251 | Former labour standards chair and director general’s termination under the appointment instrument. `commissionDepartureTerms` | `20160101` / `20160101` | Resolve actual appointment terms. |
| T-15.1, s. 252 | Former labour standards vice-chairs’ termination with appointment allowance as sole compensation. `commissionDepartureTerms` | `20160101` / `20160101` | Resolve actual allowance. |
| T-15.1, s. 253 | Former pay equity president’s termination and instrument-governed public service return. `reintegratedUnderAppointmentInstrument` | `20160101` / `20160101` | Resolve instrument conditions and administrative steps. |
| T-15.1, s. 254 | Former pay equity members other than the president terminate with appointment allowance as sole compensation. `commissionDepartureTerms` | `20160101` / `20160101` | Confirm membership and actual allowance. |
| T-15.1, s. 255 | Tribunal substitutes for both predecessors and succeeds to rights and obligations. `tribunalSuccessorEffects` | `20160101` / `20160101` | Determine the concrete rights, obligations and successor procedure. |
| T-15.1, s. 256 | Both legacy funds’ assets and liabilities transfer to the section 97 Fund. `legacyComponentsTransferredToSection97Fund` | `20160101` / `20160101` | Identify actual assets and liabilities using historical fund provisions. |
| T-15.1, s. 257 | First-year estimates sum each balance unless Parliament already approved estimates. `transitionalApprovedEstimates` | `20160101` / `20160101` | Determine the fiscal year, approved balances and amounts. |
| T-15.1, s. 258 | Unexpired terms and continuing qualification exemptions, including OHS professional status for former employment injuries commissioners. `continuingMemberTerm`, `ordinaryMemberQualificationsExcused`, `ohsAdvocateOrNotaryQualificationExcused` | `20160101` / `20160101` | Compute remaining terms and verify uninterrupted membership and role. |
| T-15.1, s. 259 | Both predecessor tribunals’ presidents’ and vice-presidents’ administrative roles terminate on 31 December 2015. `administrativeOfficeEndsOn` | `20160101` / `20160101` | Confirm the person held the classified administrative role. |

## Verification

[Lean model](../../QuebecLaw/AdministrativeLabourTribunal/CommissionAndTribunalTransitions.lean) · [Checked examples](../../QuebecLaw/AdministrativeLabourTribunal/CommissionAndTribunalTransitionsExamples.lean)

The examples check commencement boundaries, the internal bylaw exclusion, different departure entitlements, the parliamentary approval exception, and the predecessor-specific professional qualification exemption. The model uses classified officeholders, instruments, historical facts and civil dates. Legal review is pending.

[Official French consolidation](https://www.legisquebec.gouv.qc.ca/fr/document/lc/T-15.1#se:240) · [Official English consolidation](https://www.legisquebec.gouv.qc.ca/en/document/cs/T-15.1#se:240)
