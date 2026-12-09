# Judicial review, special Court of Québec procedure, and small claims

[Code of Civil Procedure](README.md) · [Coverage home](../README.md)

These provisions have partial, mechanically checked Lean models. Dates are publisher XML metadata.

| Provision | Modeled scope | Publisher date FR / EN |
|---|---|---|
| C-25.01, art. 530 | Superior Court presentation at least 15 days after service, default absence of stay, sending exhibits, and service of qualifying favourable review judgments. | `20160101` / `20161201` |
| C-25.01, art. 531 | Appellate judge may stay proceedings or execution after notice of appeal, where the appeal has not already done so. | `20160101` / `20160101` |
| C-25.01, art. 532 | Court may confer office after removal upon application and supporting entitlement facts, and may award punitive damages. | `20160101` / `20160101` |
| C-25.01, art. 533 | Immediate enforceability on possible-indictable-offence ground, finality and benefits rules, and separate municipal council execution regime. | `20160101` / `20160101` |
| C-25.01, art. 534 | Office exercise after oath and suretyship, and bailiff recovery on refusal to hand over related property. | `20160101` / `20160101` |
| C-25.01, art. 535 | Covered municipal election challenge under this chapter limited to lack of qualification. | `20160101` / `20160101` |
| C-25.01, art. 535.1 | Special Court of Québec procedure under article 35 for qualifying applications below $100,000 exclusive of interest, and ancillary applications. | `20230630` / `20230630` |
| C-25.01, art. 535.2 | No case protocol required. | `20230630` / `20230630` |
| C-25.01, art. 535.3 | Five-page originating application, subject to exceptional supplementary pages for serious reasons. | `20230630` / `20230630` |
| C-25.01, art. 535.4 | Plaintiff's exhibit disclosure and planned-evidence notice within 20 days of summons service. | `20230630` / `20230630` |
| C-25.01, art. 535.5 | Written preliminary disclosure, 45-day filing and ten-day representations periods, prompt late presenting route and narrow record-disposition options. | `20230630` / `20230630` |
| C-25.01, art. 535.6 | Defence outline, evidence notice and exhibits within 95 days, with two-page or seven-page limit and exceptional supplement. | `20230630` / `20230630` |
| C-25.01, art. 535.7 | Intervention or impleaded-party filing within ordinary 95-day period or special 45-day period for late notification. | `20230630` / `20230630` |
| C-25.01, art. 535.8 | Case-management conference by day 110 where required, remote default and court-controlled attendance. | `20230630` / `20230630` |
| C-25.01, art. 535.9 | Three-page written pretrial examination and default single oral examination at or above $50,000, subject to court order. | `20230630` / `20230630` |
| C-25.01, art. 535.10 | Presumption of admission of filed evidence origin or information integrity absent objection. | `20230630` / `20230630` |
| C-25.01, art. 535.11 | Particulars or striking immaterial allegations only exceptionally on serious grounds. | `20230630` / `20230630` |
| C-25.01, art. 535.12 | Settlement conference from day 130 through day 160, conversion to pretrial conference and qualifying replacement routes. | `20230630` / `20230630` |
| C-25.01, art. 535.13 | Clerk sets down on court order or by six months from summons service. | `20230630` / `20230630` |
| C-25.01, art. 535.14 | Notified witness written evidence in place of testimony, five-page limit and exceptional supplement. | `20230630` / `20230630` |
| C-25.01, art. 535.15 | Joint expert evidence below $50,000 unless court authorizes separate opinion. | `20230630` / `20230630` |
| C-25.01, art. 536 | Small-claims monetary and plaintiff-capacity gates, including ancillary revendication and entity employee limit. | `20230630` / `20230630` |
| C-25.01, art. 537 | Excludes residential lease, support, defamation and claims acquired for payment. | `20160101` / `20160101` |
| C-25.01, art. 538 | Voluntary reduction distinguished from prohibited splitting, with qualifying instalment or successive-performance exception. | `20160101` / `20160101` |
| C-25.01, art. 539 | Joinder by creditors using shared legal basis or issues when every claim is within the limit. | `20160101` / `20160101` |
| C-25.01, art. 539.1 | $1,000 increase trigger based on cumulative Québec CPI, effective and notice dates, and preservation of prior rules for pending matters. | `20230630` / `20230630` |
| C-25.01, art. 539.2 | Written incidental application, ten-day representations and decision on the record unless the parties are heard. | `20230630` / `20230630` |
| C-25.01, art. 540 | Case-management, joint expertise and conciliation routes, including settlement homologation and judicial limits after unsuccessful settlement conference. | `20210311` / `20210311` |
| C-25.01, art. 541 | Transfer to competent court or specific procedure if a rule of law is challenged. | `20230630` / `20230630` |
| C-25.01, art. 542 | Self-representation and qualifying gratuitous mandates, entity representation, limited professional exception and exceptional representation by lawyers. | `20160101` / `20160101` |
| C-25.01, art. 543 | Clerk may inform and assist with pleadings and forms but cannot give legal advice. | `20160101` / `20160101` |
| C-25.01, art. 544 | Small-claims application contents, declarations and address details, nearest filing office and routing to territorial court. | `20160101` / `20160101` |
| C-25.01, art. 545 | Clerk admissibility, 15-day review and ten-day exhibit deposit, with originals possible at trial. | `20210311` / `20210311` |
| C-25.01, art. 546 | Clerk’s notice and exhibit list, ministerial model warning, and possible default judgment after twenty days. | `20160101` / `20160101` |

## Remaining work

Determine court jurisdiction, court leave, removal and holding of office, which execution regime applies, and notice and service. Apply time computation and case management across the special rules, including the anchor for the late-notification period under article 535.7 and applicable limits and permissions for evidence. Article 535.14 uses “affidavit” in English and « déclaration écrite » in French. The model checks notification and page limits, leaving the evidentiary form for review. Determine the inflation-adjusted monetary limit and its notice from the official Québec CPI and Gazette sources. The money predicates accept the legally applicable limit for articles 536–539. Determine representative and party status, prescribed court forms, admissibility and procedural rights. Version applicability and legal review remain pending.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/C-25.01#se:530)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/C-25.01#se:530)
· [Model](../../QuebecLaw/CivilProcedure/JudicialReviewAndSmallClaims.lean)
· [Examples](../../QuebecLaw/CivilProcedure/JudicialReviewAndSmallClaimsExamples.lean)
