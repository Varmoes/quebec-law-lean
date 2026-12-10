# Swiss and Austrian licence exchange

[Highway safety](README.md) · [Coverage home](../README.md)

Both language editions of each regulation report the same publisher date and contain three numbered sections and one schedule. Neither archive root has an explicit in-force flag or a dated termination marker. Each schedule provides for commencement after internal formalities on a date set by exchange of letters and for termination on the 90th day after written notice is sent. The Austrian clause also refers to related legislation. The archive alone does not establish whether either party sent a termination notice. Applying either Lean exchange rule requires independently verified applicability.

| Provision | Status | Modeled scope | Publisher date FR / EN | XML IDs FR / EN | Remaining work |
| --- | --- | --- | --- | --- | --- |
| C-24.2, r. 15, s. 1 | Partially modeled | `codeAppliesUnderAgreement`. The Code and implementing regulations apply to qualifying Swiss licence holders. | `20120901` / `20120901` | `50624` / `50619` | Verify individual status and applicable version. |
| C-24.2, r. 15, s. 2 | Partially modeled | `codeAppliesUnderAgreement`. Applies the scheduled exchange terms. | `20120901` / `20120901` | `50625` / `50620` | Connect the agreement to particular Code and regulatory requirements. |
| C-24.2, r. 15, s. 3 | Omitted | Both archives carry the omission marker. | `20120901` / `20120901` | `50626` / `50621` | Consult D. 363-2006 / O.C. 363-2006 for the omitted text. |
| C-24.2, r. 15, Schedule | Partially modeled | Swiss reciprocal agreement, `sc-nb:1`. Classes 5, 6A–6C, outbound eye test and incoming Category B, exchange processing, communications and termination. | `20120901` / `20120901` | `50623` / `50618` | Verify the commencement correspondence, any later amendments or notices, and the externally referenced specimens. |
| C-24.2, r. 15.1, s. 1 | Partially modeled | `austrianOrderEffectDate`. Québec order gives the agreement effect on June 1, 2013. | `20130601` / `20130601` | `50614` / `50609` | Verify Austrian formalities and exchange of letters. |
| C-24.2, r. 15.1, s. 2 | Partially modeled | `codeAppliesUnderAgreement`. Applies the Code and implementing regulations under the agreement to qualifying Austrian licence holders. | `20130601` / `20130601` | `50615` / `50610` | Connect the agreement to particular Code and regulatory requirements. |
| C-24.2, r. 15.1, s. 3 | Omitted | Both archives carry the omission marker. | `20130601` / `20130601` | `50616` / `50611` | Consult D. 439-2013 / O.C. 439-2013 for the omitted text. |
| C-24.2, r. 15.1, Schedule | Partially modeled | Austrian reciprocal agreement, `sc-nb:1`, headed Annex in French and Appendix in English. Class 5, outbound minimum age and health form, incoming Category B, exchange processing, communications and termination. | `20130601` / `20130601` | `50613` / `50608` | Verify any later amendments or notices, referenced specimens and the Austrian health form. Compare the equally authentic German agreement. |

## Schedule clauses

| Clause | Formalized scope | Remaining work |
| --- | --- | --- |
| 1.1–1.4 | `licenceValid` models the common grounds that prevent validity. `requiresProbationaryClass5` captures the shared Québec age and experience rule. The Swiss schedule has clause 1.4 for Québec motorcycle classes. | Model the issuing authorities, statutory vehicle privileges and class-specific conditions. |
| 2.1 | `outboundClass`, `outboundSpecialRequirement` and `qualifiesForOutboundExchange` capture class, the twelve-month window, applicable documentation and fees, and the difference between Swiss eye testing and the Austrian age and health-certificate requirements. | Model settlement dates, actual exchange at the competent authority, and the proficiency-examination exemption. |
| 2.2 | `qualifiesForQuebecExchange` models the common Category B pathway with proof of identity, duty and fees, and the bodily-injury insurance contribution. `requiresProbationaryClass5` selects the probationary branch. | Model associated Classes 6D and 8, the exemption from proficiency and eye tests, and the date calculation. |
| 2.3–2.7 | `exchangeProcessingComplies` requires condition carryover, specimens, validity and identity verification, recognition of recorded experience, and return of originals. | Model equivalent codes, the effect of a missing photo and contact with the original authority. |
| 3.1 | `changeCommunicationComplies` models notice of specimen changes and the additional Austrian health-form notice obligation. | Verify specimens and the sample Austrian health form in the originating records. |
| 3.2–3.5 | Read in both archived editions. | Formalize continued foreign-licence rights, amendment rules, responsible authorities, assistance and information-sharing mechanisms. |
| 3.6 | `communicationDeemedSent` models the specified delivery classes and deemed written communication. | Model receipt and address changes, and distinguish the Swiss clause's communications about evolution of the agreement from the broader Austrian wording. |
| 3.7–3.8 | `applies` and `endsByNotice` require verified applicability, formalities and diplomatic date, and distinguish the 90-day notice trigger. | Verify the dates and notice validity and link elapsed days to the effective legal date. |

The Swiss agreement was signed at Québec on April 1, 2004 in French. The Austrian agreement was signed at Vienna on May 5, 2009 and at Québec on July 30, 2009 in French and German, both equally authentic. Each appendix is one numbered archive unit. The licence specimens and Austrian health-form sample referenced in the text have no separate schedule identifiers in these editions.

[Swiss official French text](https://www.legisquebec.gouv.qc.ca/fr/document/rc/C-24.2,%20r.%2015) · [Swiss official English text](https://www.legisquebec.gouv.qc.ca/en/document/cr/C-24.2,%20r.%2015) · [Austrian official French text](https://www.legisquebec.gouv.qc.ca/fr/document/rc/C-24.2,%20r.%2015.1) · [Austrian official English text](https://www.legisquebec.gouv.qc.ca/en/document/cr/C-24.2,%20r.%2015.1) · [Lean model](../../QuebecLaw/HighwaySafety/SwissAndAustrianLicenceExchange.lean) · [Checked examples](../../QuebecLaw/HighwaySafety/SwissAndAustrianLicenceExchangeExamples.lean)

Legal review remains open.
