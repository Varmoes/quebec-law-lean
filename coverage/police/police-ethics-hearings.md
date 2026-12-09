# Police ethics hearings

[Police Act](README.md) · [Coverage home](../README.md)

Twenty-one provisions have partial Lean models. The archived bilingual XML and inventory provide section-level publisher dates and IDs.

| Provision | Modeled scope and Lean declarations | Publisher date FR / EN | XML IDs FR / EN | Remaining work |
| --- | --- | --- | --- | --- |
| P-13.1, s. 210 | Four-month reporting and 30-day tabling depending on whether the Assembly is in session. `financialAndActivitySubmissionCompliant`, `timelyTabling` | `20231005` / `20231005` | `206457` / `205978` | Resolve actual dates, calendar rules and report contents. |
| P-13.1, s. 211 | Auditor General audits the Tribunal books and accounts. `tribunalAuditCompliant` | `20231005` / `20231005` | `206458` / `205979` | Verify account scope and audit. |
| P-13.1, s. 212 | Authenticity of Tribunal documents and record copies certified by a chair, vice-chair or clerk. `tribunalDocumentAuthentic` | `20231005` / `20231005` | `206459` / `205980` | Verify role, provenance and certification. |
| P-13.1, s. 213 | Sections 135, 139, 151 and 193 apply with adaptations. `adaptedProvisionsApply` | `20231005` / `20231005` | `206460` / `205981` | Resolve each cross-reference and necessary adaptations. |
| P-13.1, s. 214 | Citation filed at the Tribunal office institutes the matter. `tribunalSeized` | `20231005` / `20231005` | `206461` / `205982` | Verify citation and filing validity. |
| P-13.1, s. 215 | Commissioner may file and then acts as complainant. `commissionerMayFileCitation`, `commissionerActsAsComplainant` | `20000616` / `20000616` | `206462` / `205983` | Establish filing actor and actual procedural role. |
| P-13.1, s. 216 | One count per alleged transgression, with conduct, ethics provision, time and place. `citationCompliant` | `20231005` / `20231005` | `206463` / `205984` | Assess contents and correspondence of counts to distinct acts. |
| P-13.1, s. 217 | Clerk notifies the officer with provable date and sends a copy to the complainant. `compliantCitationNotice` | `20231005` / `20231005` | `206464` / `205985` | Resolve actual notification and transmission. |
| P-13.1, s. 218 | Seven-day declaration filing and presumed denial in default. `compliantDeclarationFiling`, `recordedOrPresumedPlea` | `20160101` / `20160101` | `206465` / `205986` | Determine service, declaration contents and applicable deadline calculation. |
| P-13.1, s. 219 | Commissioner and cited officer are parties. `ethicsCaseParties` | `20000616` / `20000616` | `206466` / `205987` | Identify the actual Commissioner and officer. |
| P-13.1, s. 220 | Hearing designation after declaration or expiry, plus clerk notice at least 30 days before hearing. `chairMustFixHearing`, `compliantHearingNotice` | `20231005` / `20231005` | `206467` / `205988` | Resolve notice facts, modalities and calendar computation. |
| P-13.1, s. 221 | Full defence and ability to proceed upon refusal or duly notified unexcused absence. `defenceOpportunityCompliant`, `mayProceedWithoutOfficer` | `20231005` / `20231005` | `206468` / `205989` | Assess defence opportunity, notice, refusal and sufficiency of excuse. |
| P-13.1, s. 222 | Adjournment only if the Tribunal finds neither unreasonable delay nor miscarriage. `mayAdjourn` | `20231005` / `20231005` | `206469` / `205990` | Review the statutory negative formulation and determine both consequences. |
| P-13.1, s. 223 | Lawful ascertainment and discretionary admission from outside the hearing with consent. `mayAscertainFacts`, `mayAdmitOutsideHearingEvidence` | `20231005` / `20231005` | `206470` / `205991` | Establish admissibility and consent. |
| P-13.1, s. 224 | Useful witnesses, document production and officer status as witness. `usefulWitnessMustBeSummoned`, `mayRequireDocument`, `treatedAsWitnessUnder224` | `20000616` / `20000616` | `206471` / `205992` | Resolve summons, usefulness, relevance and applicable procedural limits. |
| P-13.1, s. 225 | Inquiry powers and immunity except imprisonment. `tribunalMemberHasInquiryEntitlement` | `20231005` / `20231005` | `206472` / `205993` | Integrate the referenced inquiry legislation and scope of immunity. |
| P-13.1, s. 226 | Recorded depositions. `depositionRecordingCompliant` | `20000616` / `20000616` | `206473` / `205994` | Verify record existence and integrity. |
| P-13.1, s. 227 | Expense indemnities under the government tariff. `mayAwardWitnessIndemnity` | `20231005` / `20231005` | `206474` / `205995` | Determine eligible expenses and amounts. |
| P-13.1, s. 228 | Advocate or designated person for anyone appearing. `assistanceOrRepresentationAvailable` | `20231005` / `20231005` | `206475` / `205996` | Establish designation and appearance. |
| P-13.1, s. 229 | Public hearings, permissible restrictions, and contempt for breaches by act or omission. `restrictionOrderAllowed`, `hearingMustBePublic`, `restrictionBreachIsContempt` | `20231005` / `20231005` | `206476` / `205997` | Establish public-order or morality grounds, order scope and enforceability. |
| P-13.1, s. 230 | Domestic and qualifying foreign conviction referrals, dismissal exception and proof by certified copy. `mustReferConviction`, `mustAcceptJudicialDecisionAsProofOfGuilt` | `20231005` / `20231005` | `206477` / `205998` | Verify finality and qualifying criminal conduct, foreign equivalence, certification and section 119 sanction. |

## Verification

[Lean model](../../QuebecLaw/Police/PoliceEthicsHearings.lean) · [Checked examples](../../QuebecLaw/Police/PoliceEthicsHearingsExamples.lean)

The examples check tabling dates, declaration deadlines, the default denial, absence and refusal, consent for evidence, inquiry power exclusions and the dismissal exception. The model uses classified dates, procedural acts, findings and cross-references. Legal review is pending.

[Official French consolidation](https://www.legisquebec.gouv.qc.ca/fr/document/lc/P-13.1#se:210) · [Official English consolidation](https://www.legisquebec.gouv.qc.ca/en/document/cs/P-13.1#se:210)
