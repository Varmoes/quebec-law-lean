# Death and replacement civil-status records

[Persons](README.md) · [Coverage home](../../README.md)

These provisions have partial, mechanically checked Lean models. Dates are
publisher metadata from the bilingual XML export. Exact version applicability
and legal review remain pending.

| Provision | Modeled scope | Publisher date FR / EN | Remaining work |
|---|---|---|---|
| CCQ-1991, art. 122 | Physician or nurse who establishes death draws the attestation. Checks copies to declarant and registrar, eligible sender, prompt dispatch and concurrent declaration when possible. | `20230607` / `20230607` | Establish authority, actual transmission timing, and impossibility of concurrent delivery. |
| CCQ-1991, art. 123 | Two peace officers may attest obvious death if doctor or nurse attestation is impossible within reasonable time, with the same obligations. | `20230607` / `20230607` | Verify professional availability, officer status and attestation proof. |
| CCQ-1991, art. 124 | Attestation fields for name, sex and birth date and death place, date and time. | `20260611` / `20260611` | Verify actual particulars and integrate the unknown-identity and death-timing rules. |
| CCQ-1991, art. 125 | Qualifying declarant, contingent fallback to an identifying person, prompt declaration, and the funeral business’s declaration of disposition. | `20190101` / `20190101` | Establish relationships, inability of preferred declarants, identity and transmission timing. |
| CCQ-1991, art. 126 | Death declaration fields, including sex designation from the birth act and body disposition details. | `20220617` / `20220617` | Verify civil status, kinship and other underlying records, and reconcile missing or inaccurate details. |
| CCQ-1991, art. 127 | Unknown timing determined from coroner report and circumstances; unknown place presumed to be discovery place. | `19990401` / `20140501` | Determine timing from evidence, handle partially unknown timing, and consider rebuttal of the place presumption. |
| CCQ-1991, art. 128 | Unknown identity requires body description and discovery circumstances in the attestation. | `19990401` / `20140501` | Verify sufficiency and preservation of the description and other evidence. |
| CCQ-1991, art. 129 | Clerk notice on finality of modifying judgment, adoption certificate notice in 30 days, immediate notice of joint civil-union dissolution by notary, and registrar entries. | `20180616` / `20180616` | Establish the event, finality, notice and exact dates. |
| CCQ-1991, art. 129.1 | Choice of parent or designation matching applicant’s own act; child aged at least 14 receives notice and objection assigns parent for a father or mother change, with post-change information through parental authority under 14. | `20220617` / `20220617` | Verify eligibility, current and requested designations, objections, regulation, fees and notification. |
| CCQ-1991, art. 130 | Summary investigation for an omitted, inaccurate, or tardy record of a covered Québec event. Supplemental declaration uses prior declarant consent; filiation adds child consent at 14, absence of conflicting established bond and prescribed notice without objection in 20 days. | `20230606` / `20230606` | Classify covered events, consent, conflicts and established bonds, and derive exact notice validity and timing. |
| CCQ-1991, art. 131 | A conflict over essential particulars requires court authorization on application of the registrar or an interested person. | `19990401` / `19990401` | Establish essential contradictory particulars and obtain and verify authorization. |
| CCQ-1991, art. 132 | New act on interested application and specified basis; qualified signatures, substitution and unchanged particulars, recognized pre-existing filiation and continuing customary adoption ties if applicable. | `20180616` / `20180616` | Establish qualifying judgments or decisions and finality, legal effects, required contents and procedural steps. |
| CCQ-1991, art. 132.0.1 | Customary adoption certificate checks child and party particulars, conformity to custom, applicable preserved filiation and ties, and the author and signature. | `20220608` / `20220608` | Verify evidence, applicable custom, authority and recognition or continuing obligations. |
| CCQ-1991, art. 132.1 | Foreign-domicile child adopted by Québec-domiciled person, qualifying judgment or act, clerk notice and attachments, ministerial notices with statutory exception, and 30-day customary recognition notice with act. | `20180616` / `20180616` | Verify status and notified evidence, apply convention statute and exception, and calculate notice dates. |
| CCQ-1991, art. 132.2 | Clerk notifies final qualifying foreign recognition judgment. Registrar inserts recognized foreign act, or draws up from the recognized decision and any required supplemental judgment. | `20230606` / `20230606` | Establish eligibility under foreign-domicile parental project rules, judgment finality, and the art. 541.34 supplemental decision and particulars. |
| CCQ-1991, art. 133 | Registrar draws up death act from notified declaratory judgment. | `19990401` / `19990401` | Verify notice and correspondence of particulars to judgment. |
| CCQ-1991, art. 133.1 | Interested declarant uses qualifying final guilty judgment with attached copy. Registrar determines unknown particulars from judgment and circumstances, and the act has declaratory judgment effects. | `20131206` / `20131206` | Check judgment, causation, declarant standing and unknown particulars, and apply effects in context. |

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/CCQ-1991#se:122)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:122)
· [Model](../../../QuebecLaw/Persons/DeathAndReplacementRecords.lean)
· [Examples](../../../QuebecLaw/Persons/DeathAndReplacementRecordsExamples.lean)
