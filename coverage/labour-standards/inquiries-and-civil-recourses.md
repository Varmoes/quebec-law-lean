# Commission inquiries and civil and prohibited-distinction recourses

[Act respecting labour standards](README.md) · [Coverage home](../README.md)

The active provisions have partial, mechanically checked Lean models. Dates are publisher XML metadata. Legal review remains open.

| Provision | Modeled scope | Publisher date FR / EN |
|---|---|---|
| N-1.1, s. 105 | Commission-initiated inquiry. | `19990401` / `19990401` |
| N-1.1, s. 106 | Refusal for frivolous or bad-faith complaint. | `19990401` / `19990401` |
| N-1.1, s. 107 | Registered notice of refusal or unfounded complaint, with reasons and review rights. | `20160101` / `20230608` |
| N-1.1, s. 107.1 | Written review request and final decision, with distinct 30-day periods and registered delivery. | `20160101` / `20160101` |
| N-1.1, s. 108 | Public inquiry powers and immunity except imprisonment, and certificate of designation on request. | `19990401` / `19990401` |
| N-1.1, s. 109 | Reasonable-time workplace inspection and relevant information and record production. | `19990401` / `19990401` |
| N-1.1, s. 110 | Copying and admissibility and probative force of certified copies. | `19990401` / `19990401` |
| N-1.1, s. 111 | Written payment demand and simultaneous notice to employee, with 20-day period from sending. | `20230608` / `20230608` |
| N-1.1, s. 112 | Commission payment on default in prescribed cases and subrogation limited to payment. | `20230608` / `19990401` |
| N-1.1, s. 113 | Post-deadline employee recourse and director recourses. | `20230608` / `19990401` |
| N-1.1, s. 114 | Twenty per cent Commission amount and interest rate and demand date. | `20230608` / `20110401` |
| N-1.1, s. 115 | One-year civil prescription and special logging start date. | `20230608` / `19990401` |
| N-1.1, s. 116 | Six-month registered-inquiry suspension for all employees of the employer. | `20230608` / `20160101` |
| N-1.1, s. 117 | Repealed, excluded from active modeling. | `19990401` / `19990401` |
| N-1.1, s. 118 | Commission prescription commences upon knowledge of qualifying fraud. | `19990401` / `19990401` |
| N-1.1, s. 119 | Joinder and aggregate jurisdiction amount in first instance and appeal. | `20230608` / `19990401` |
| N-1.1, s. 119.1 | Preferential hearing and decision of civil proceedings. | `19990401` / `19990401` |
| N-1.1, s. 120 | Payment through Commission after demand receipt and exception for employee’s own action. | `20230608` / `20230608` |
| N-1.1, s. 121 | Remittance after collection, with repayment deduction and transfer on ministerial request. | `20230608` / `20230608` |
| N-1.1, s. 121.1 | Written prohibited-distinction complaint, 12-month deadline, authorized nonprofit filing and timely Tribunal alternative. | `20230608` / `20230608` |
| N-1.1, s. 121.2 | Proof of no agreement or decree recourse, or discontinuance before final decision. | `20230608` / `20230608` |
| N-1.1, s. 121.3 | Diligent inquiry and adapted procedural cross-references. | `20180612` / `20180612` |
| N-1.1, s. 121.4 | Written request for referral within 30 days of Commission refusal. | `20230608` / `20180612` |
| N-1.1, s. 121.5 | Prompt referral after unsuccessful settlement when Commission pursues complaint. | `20180612` / `20180612` |
| N-1.1, s. 121.6 | Commission representation before the Tribunal. | `20230608` / `20180612` |
| N-1.1, s. 121.7 | Adapted Tribunal Act and Labour Code rules. | `20180612` / `20180612` |
| N-1.1, s. 121.8 | Fair and reasonable Tribunal remedies following prohibited distinction. | `20230608` / `20180612` |

## Remaining work

Integrate public inquiry powers, proof and certification, registered notices, and rules for payment, subrogation, prescription and interest computation. The model uses an exact proportional relation for the Commission’s twenty per cent amount and leaves fractional amounts and rounding for review. Determine the operation of the logging rule and suspension, tribunal and civil jurisdiction, and remedies and procedure in prohibited-distinction cases. Section 107’s English text names the employee as the recipient of review information while French refers back to the complainant. The modeled notice states the review right, and the addressee distinction remains for review. Examples check the deadline limits, scope of inquiry powers, destination of payments and selected referral requirements.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/N-1.1#se:105)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/N-1.1#se:105)
· [Model](../../QuebecLaw/LabourStandards/InquiriesAndCivilRecourses.lean)
· [Examples](../../QuebecLaw/LabourStandards/InquiriesAndCivilRecoursesExamples.lean)
