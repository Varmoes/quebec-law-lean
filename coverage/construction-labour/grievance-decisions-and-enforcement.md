# Construction grievance decisions and enforcement

[Construction labour](README.md) · [Coverage home](../README.md)

Twenty-two provisions have partial Lean models and checked examples. Two are repealed. Dates are publisher XML metadata. Legal review is pending.

| Provision | Status | Modeled scope | Publisher date FR / EN |
|---|---|---|---|
| R-20, s. 70 | Partially modeled | Inquiry evidence exclusivity and collective agreement exception. | `19990401` / `19990401` |
| R-20, s. 71 | Partially modeled | Disciplinary variation authority subject to the collective agreement. | `19990401` / `19990401` |
| R-20, s. 72 | Partially modeled | Mandatory recording and exclusion from adjudication of an agreed grievance issue. | `19990401` / `19990401` |
| R-20, s. 73 | Partially modeled | Written decision with reasons. | `19990401` / `19990401` |
| R-20, s. 74 | Partially modeled | Agreement deadline or 60 days plus a qualifying written extension. Party motion and expiry gate for a Tribunal order. | `20160101` / `20160101` |
| R-20, s. 75 | Partially modeled | Binding decision without appeal, filing effect, two copies and dispatch at filing, and the Tribunal order gate. | `20160101` / `20160101` |
| R-20, s. 76 | Partially modeled | Commission secretary’s certification power for a properly filed decision. | `19990401` / `19990401` |
| R-20, s. 77 | Partially modeled | Authentic copy, proper office, eligible applicant, statutory court alternatives and expiry of 15 days after judgment. | `20160101` / `20160101` |
| R-20, s. 78 | Partially modeled | Commission’s exclusive authority for covered workforce norm complaints subject to section 107.5. | `20130909` / `20130909` |
| R-20, s. 79 | Repealed | Repealed. | `19990401` / `19990401` |
| R-20, s. 80 | Repealed | Repealed. | `19990401` / `19990401` |
| R-20, s. 80.1 | Partially modeled | Statutory classes of reviewable Commission decisions and employer-only contest rules for the specified classes. | `20160101` / `20160101` |
| R-20, s. 80.2 | Partially modeled | Qualifying conviction, concurrent 30-day filing and notice limits, and alternative proof gates. | `20160101` / `20160101` |
| R-20, s. 80.3 | Partially modeled | Aggrieved person, prescribed regulatory decision and regulation-provided remedy. | `20160101` / `20160101` |
| R-20, s. 81 | Partially modeled | Start and continuation gates for employee claims, report and delayed remittance additions, investigator credentials on request and ten clear days for qualifying written requests. | `20260108` / `20260108` |
| R-20, s. 81.0.1 | Partially modeled | Written request, recipient classes and necessity for Commission duties. Ten clear days are represented by the shared statutory constant. | `19990401` / `19990401` |
| R-20, s. 81.1 | Partially modeled | Probative force of a qualifying certified copy. | `19990401` / `19990401` |
| R-20, s. 81.2 | Partially modeled | Allocation of recovered components to the designated fund, associations or Commission. | `19990401` / `19990401` |
| R-20, s. 82 | Partially modeled | Regulation approval and publication and the ordinary 1% cap. Paragraphs b.1, d and e are repealed. | `20180620` / `20180620` |
| R-20, s. 82.1 | Partially modeled | Employer liability for the compulsory withholding even if no withholding was made. | `19990401` / `19990401` |
| R-20, s. 82.2 | Partially modeled | Interest-bearing classes and non-capitalization. | `20260108` / `20260108` |
| R-20, s. 83 | Partially modeled | Offence actor and conduct classes, and individual and other fine ranges. | `20240528` / `20240528` |
| R-20, s. 83.1 | Partially modeled | Failure to comply with a valid information request by employer or employee and common inspection fine ranges. | `20240528` / `20240528` |
| R-20, s. 83.2 | Partially modeled | Failure to comply with a valid request to a covered person or association and common inspection fine ranges. | `20240528` / `20240528` |

## Remaining work

Inputs supply the applicability of agreement clauses, procedural eligibility,
the section 107.5 exception, regulatory classifications and the contractor’s
proof. The model does not calculate calendar days, service or written
extension validity. Confirm the statutory Labour Court reference and
jurisdiction in section 77 against institutional and transitional legislation.
That section’s costs and finality are outside the execution timing model.

For section 81, model wage liability, directors’ liability, recourse
prerequisite exceptions, underpayment additions, the amount recoverable
and permitted proof, settlements and residual inspection powers. The
written-request constant does not determine the delivery or sending event.
Section 81.2 needs amount computation, distribution percentages and fund
designation. Section 82 needs the individual regulation-making categories,
scope, post-expiry effects, levy bases and minimum exception, the estimate
submission rule, and collection and deposit mechanisms. Section 82.2 needs
the prescribed rate, daily accrual from exigibility and full-payment cutoff.
Sections 83–83.2 need evidentiary predicates for access or valid requests,
and separate per-day accrual and sentencing rules for continuing offences.

[Construction labour Act in French](https://www.legisquebec.gouv.qc.ca/fr/document/lc/R-20#se:70)
· [Construction labour Act in English](https://www.legisquebec.gouv.qc.ca/en/document/cs/R-20#se:70)
· [Model](../../QuebecLaw/ConstructionLabour/GrievanceDecisionsAndEnforcement.lean)
· [Examples](../../QuebecLaw/ConstructionLabour/GrievanceDecisionsAndEnforcementExamples.lean)
