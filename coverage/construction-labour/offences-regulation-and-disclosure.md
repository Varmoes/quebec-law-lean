# Construction offences, regulation and disclosure

[Construction labour](README.md) · [Coverage home](../README.md)

Eighteen provisions have partial Lean models and checked examples. Two are repealed. Dates are publisher XML metadata. Legal review is pending.

| Provision | Status | Modeled scope | Publisher date FR / EN |
|---|---|---|---|
| R-20, s. 120 | Partially modeled | Residual fine, other-penalty gate and carve-outs for specified agreement matters. Paragraphs c and d repealed. | `20240528` / `20240528` |
| R-20, s. 121 | Partially modeled | Written Act-infringement complaint triggers a Commission inquiry. | `20051213` / `20051213` |
| R-20, s. 121.1 | Repealed | Repealed. | `19990401` / `19990401` |
| R-20, s. 122 | Partially modeled | Civil prescription periods, retaliatory offence gate, punitive wage months, director liability cap and Commission reimbursement trigger. Paragraphs 4(c) and 4(d) repealed. | `20240528` / `20240528` |
| R-20, s. 122.1 | Repealed | Repealed. | `20240528` / `20240528` |
| R-20, s. 122.2 | Partially modeled | Fine ranges double for the second conviction and triple thereafter. | `20240528` / `20240528` |
| R-20, s. 123 | Partially modeled | Arbitrator pay regulation consultation and mobility regulation exemptions from Regulations Act sections 8 and 17. Paragraphs 1–7 and 8.4 repealed. | `20240717` / `20240717` |
| R-20, s. 123.1 | Partially modeled | Five-year report cycle for regulations under the first paragraph, subparagraph 2. | `20240528` / `20240528` |
| R-20, s. 123.2 | Partially modeled | Government substitute regulation power on failure to act within a reasonable time and ministerial recommendation. | `19990401` / `19990401` |
| R-20, s. 123.3 | Partially modeled | Vocational training committee submission and expiry of the 30-day comment period before adoption. | `20111202` / `20111202` |
| R-20, s. 123.4 | Partially modeled | Construction information or document transfer from a covered body subject to the access statute. | `19990401` / `19990401` |
| R-20, s. 123.4.1 | Partially modeled | Lawful intergovernmental agreement may authorize personal information exchange for enforcement. | `20060614` / `20060614` |
| R-20, s. 123.4.2 | Partially modeled | Commission duty to collect and update data needed for the cited regimes. | `20121207` / `20121207` |
| R-20, s. 123.4.3 | Partially modeled | Prosecutor’s communication duty for relevant construction offence convictions. | `20070315` / `20070315` |
| R-20, s. 123.4.4 | Partially modeled | Commission duty to communicate necessary contractor and associated person information. | `20220602` / `20220602` |
| R-20, s. 123.4.5 | Partially modeled | Covered bodies report work-connected violence, threats or intimidation brought to their attention. | `20260401` / `20260401` |
| R-20, s. 123.5 | Partially modeled | Disclosure of a suspected violation subject to the two preserved restrictions. | `20180620` / `20180620` |
| R-20, s. 123.6 | Partially modeled | Civil immunity for qualifying good faith communication to the Commission. | `20180620` / `20180620` |
| R-20, s. 123.7 | Partially modeled | Prohibitions on retaliation and deterrent threats, and presumption for specified employment measures. | `20180620` / `20180620` |
| R-20, s. 123.8 | Partially modeled | Protection of communicated information and source identity, and statutory access and rectification bar. | `20180620` / `20180620` |

## Remaining work

Derive the agreement exclusions under sections 62 and 81. For section 122,
model prescription trigger dates, the special maturity schedule, proof of
knowledge and registered-mail interruption by claim amount. The current
period function takes the legally effective interruption as an input. Add
the record-falsification and prohibited rebate offences, evidentiary and
burden-of-proof rules, director liability grounds and one-year deadlines,
and the deduction and remittance for wage reimbursement. Determine from
applicable law which convictions count for section 122.2.

For sections 123 and 123.1, model the catalog of powers, uses and conditions,
regulation-specific variants, and the report contents. Add the ordinary
transmission, amendment and approval process in section 123.2 and the
committee comment duty in section 123.3. Sections 123.4 through 123.4.5
use supplied facts for the scope and necessity of information, covered
recipients or reporting bodies, and related laws. Add the recipient
taxonomy, document contents and cross-statute authority. Sections 123.5
through 123.8 use supplied legal classifications for the communication,
motive and measures. Apply the privacy, professional secrecy and access
laws to concrete records, and model how the reprisal presumption operates.

[R-20 in French](https://www.legisquebec.gouv.qc.ca/fr/document/lc/R-20#se:120)
· [R-20 in English](https://www.legisquebec.gouv.qc.ca/en/document/cs/R-20#se:120)
· [Model](../../QuebecLaw/ConstructionLabour/OffencesRegulationAndDisclosure.lean)
· [Examples](../../QuebecLaw/ConstructionLabour/OffencesRegulationAndDisclosureExamples.lean)
