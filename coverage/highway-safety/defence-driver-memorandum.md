# Canadian Forces Europe driver’s licence memorandum

This topic accounts for both numbered provisions and the single schedule of CQLR, c. C-24.2, r. 21. Both archived editions carry a chapter version date of September 1, 2012 and contain no chapter repeal notice or explicit commencement attributes. The archive shows blank signature dates and no evidence of actual implementation or withdrawal. The Lean model therefore requires verified applicability, including the date of last signature, implementation no earlier than October 1, 1988, and whether withdrawal has taken effect. The regulation’s second provision is omitted in both editions. Legal review remains pending.

- [Lean model](../../QuebecLaw/HighwaySafety/DefenceDriverMemorandum.lean)
- [Checked examples](../../QuebecLaw/HighwaySafety/DefenceDriverMemorandumExamples.lean)
- [Official French source](https://www.legisquebec.gouv.qc.ca/fr/document/rc/C-24.2,%20r.%2021)
- [Official English source](https://www.legisquebec.gouv.qc.ca/en/document/cr/C-24.2,%20r.%2021)

| Provision | Status and modeled scope | XML date-eev (FR / EN) | XML full-id (FR / EN) | Remaining work |
| --- | --- | --- | --- | --- |
| C-24.2, r. 21, s. 1 | Partial model. Incorporates the memorandum for licences from the Société or Commander, Canadian Forces Europe. | `20120901` / `20120901` | `50727` / `50723` | Verify governing memorandum and issuer. |
| C-24.2, r. 21, s. 2 | Omitted. Both archived editions identify the provision as omitted. | `20120901` / `20120901` | `50728` / `50724` | Consult O.C. 1398-88 for original content if needed. |
| C-24.2, r. 21, Schedule | Partial model. Definitions, mutual exchanges, reciprocal suspensions and notices, administration, other laws, disputes, applicability and administrative sanction appendix. | `20120901` / `20120901` | `50726` / `50722` | Verify signed memorandum, implementation, designated counterparts, historical offences and sanction context. |

The bilingual schedule is the sole XML element with code `sc-nb:1`. The seven memorandum articles, their decimal clauses and the nested appendix are part of that element’s body and have no separate XML codes, IDs or version dates. References below apply to that body only.

| Schedule part | Modeled scope | Remaining work |
| --- | --- | --- |
| I, 1.1 | Class 42 vehicle classification with gross mass under 11,000 kg, and alternative motorcycle classes 54–56. | Verify the exclusion of a public commercial vehicle and inclusion of specified farm tractors and the historical class mapping. The English paragraph has a duplicated phrase. |
| I, 1.2–1.3 | Validity separate from expiry, revocation and suspension; private-vehicle licence within Commander authority excludes moped-only and mofa-only licences. | Verify provisional and temporary licences under the original authority. |
| II, 2.1–2.2 | Comparable class exchanges on settlement in Québec or qualifying posting to the Federal Republic of Germany. The latter requires European driving examinations. | Identify legally equivalent classes, prescribed fees and charges. |
| II, 2.3–2.5 | Return of exchanged licence, originating authority validity verification, transfer of available required information and inclusion in the new driver record. | Check the specified identity, licence, restrictions, experience and sanction or conviction record fields and privacy authority. |
| II, 2.6 | Subsequent revision or examination where qualifying exchanged information establishes need. | Verify order, individualized grounds and licence effect. |
| III, 3.1–3.2 | Named historical conviction categories and written reporting to Québec within 30 days of departure, with driving and conviction records. | Verify historical Criminal Code numbering and source documents. |
| III, 3.3 | Remaining period in Québec and restriction on CFE issuance until qualifying Québec suspension or revocation expires. | Verify calendar normalization and actual Québec record integration. |
| III, 3.4–3.6 | Reciprocal reports for temporary presence with a valid other-party licence and competent tribunal conviction. Includes particulars and 30-day period. | French expressly starts the period at conviction; English says after the event. The model uses conviction as the trigger. |
| IV, 4.1–4.2 | Joint authority to establish implementation measures and exchange necessary information. | Verify the designated offices and which changes to laws or orders must be transmitted. |
| IV, 4.3–4.4 | Designated counterpart and compliance with applicable access and privacy law. | Verify the historical address before reliance. The English Québec address includes room 6.80; the French does not specify the room. |
| V | Licence laws and prior reciprocal arrangements are preserved. | Verify the other applicable legal instruments. |
| VI | Disputes resolved between parties without third-party referral under the agreement. | Verify that the matter qualifies as a dispute under the memorandum. |
| VII | Verified last signature, October 1, 1988 earliest implementation, and 90-day withdrawal waiting period. | French measures from written denunciation, while English expressly starts at receipt. Determine the legally applicable trigger and verify any withdrawal. |
| Appendix, first and second levels | Both jurisdictions use one year and two years, respectively. | For Québec, classify the offence within the specified five-year period. |
| Appendix, third level | Québec uses three years and CFE uses five. | English explicitly labels third or subsequent; French labels third. Verify coverage of later offences and CFE Order 25-10. |
| Appendix, footnotes | Québec duration must be at least the historical Criminal Code section 242 prohibition. The five-year Québec window is a classification input. | Verify the court order, actual dates, CFE Order 25-10 and precise method of counting offences. |
