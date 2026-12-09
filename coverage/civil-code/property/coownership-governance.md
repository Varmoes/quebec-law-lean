# Divided co-ownership governance, meetings and votes

[Property](README.md) · [Coverage home](../../README.md)

Twenty-six provisions have partial Lean models and compiler-checked examples.
Dates are publisher XML metadata. Legal review is pending.

| Provision | Modeled scope | Publisher date FR / EN |
|---|---|---|
| CCQ-1991, art. 1080 | Injunction for declaration noncompliance causing serious and irreparable injury. Fraction sale possible following noncompliance with injunction. | `20160101` / `20160101` |
| CCQ-1991, art. 1081 | Defect action grounds, authorization for private portions, and election-based diligence reference date in latent-defect actions. | `19990401` / `20140501` |
| CCQ-1991, art. 1082 | Six-month preference after notice and six-month acquisition from third person after learning of unnotified transfer, with price and costs. | `19990401` / `20140501` |
| CCQ-1991, art. 1083 | Association membership for qualifying common services or interests. | `19990401` / `20151101` |
| CCQ-1991, art. 1083.1 | Syndicate access at its expense to plans and specifications held by architect or engineer. | `20200110` / `20200110` |
| CCQ-1991, art. 1084 | By-laws governing board appointments and terms, with judicial appointment or replacement if silent or impracticable. | `19990401` / `20151101` |
| CCQ-1991, art. 1084.1 | Remote board participation, vote verification and ballot secrecy when requested. | `20211209` / `20211209` |
| CCQ-1991, art. 1085 | Delegation of day-to-day management under simple administration. | `19990401` / `20140501` |
| CCQ-1991, art. 1086 | Director disqualification after more than three months in arrears, cure and separate replacement power. | `20200110` / `20200110` |
| CCQ-1991, art. 1086.1 | Board decision minutes or written resolutions sent to co-owners within 30 days. | `20200110` / `20200110` |
| CCQ-1991, art. 1086.2 | Grounds, standing and 90-day cutoff for annulment or exceptional amendment. | `20200110` / `20200110` |
| CCQ-1991, art. 1086.3 | Judicial relief for qualifying board blockage on application by director or co-owner. | `20200110` / `20200110` |
| CCQ-1991, art. 1086.4 | Provisional administrator replacement where warranted. | `20200110` / `20200110` |
| CCQ-1991, art. 1087 | Annual notice financial and applicable proposal attachments. | `19990401` / `20160406` |
| CCQ-1991, art. 1088 | Agenda addition within five days and written notice before meeting. | `19990401` / `20140501` |
| CCQ-1991, art. 1088.1 | Remote meeting allowed with direct and immediate communication. | `20211209` / `20211209` |
| CCQ-1991, art. 1089 | Initial majority-vote quorum, reconvened quorum by headcount threshold and stricter threshold for article 1097 matters. Adjournment conditions. | `20200110` / `20200110` |
| CCQ-1991, art. 1089.1 | Remote voting with verifiability and requested secrecy. | `20211209` / `20211209` |
| CCQ-1991, art. 1090 | Proportional vote allocation and absent indivisary representation presumption and exceptions. | `20200110` / `20200110` |
| CCQ-1991, art. 1091 | Majority holder's vote reduction when fewer than five fractions. | `19990401` / `19990401` |
| CCQ-1991, art. 1092 | Developer vote caps at 60% and 25% after applicable anniversaries, plus occupied-fraction votes. | `20200110` / `20200110` |
| CCQ-1991, art. 1093 | Developer classification and exception for qualifying acquirer. | `20200110` / `20200110` |
| CCQ-1991, art. 1094 | Co-owner loses vote after more than three months of unpaid expenses and regains it upon full payment. | `20200110` / `20200110` |
| CCQ-1991, art. 1095 | Voting assignment opposable to syndicate on declaration. | `19990401` / `20140501` |
| CCQ-1991, art. 1096 | Majority of votes of owners present or represented, including by-law amendment and clerical correction. | `20200110` / `20200110` |
| CCQ-1991, art. 1097 | Three-quarters threshold for specified acquisitions, dispositions, common works, new fractions and constituent or descriptive amendments. | `20200317` / `20200317` |

## Remaining work

Connect procedural rules for injunctions, sale, appointments, defects
and review. Interpret the headcount wording in the reconvened-quorum
rule and verify which vote-weight denominator applies after exclusions,
restrictions or assignments. The model checks the threshold on supplied
counts and does not infer the counted class or meeting timeline. Verify
developer anniversary boundaries, relative fraction and indivisary
weights, mandate, and allocation across several owners. Calculate time
intervals and compose the quorum, remote participation, resolution and
attendance checks across complete meeting histories.

[Civil Code, French, articles 1080–1097](https://www.legisquebec.gouv.qc.ca/fr/document/lc/CCQ-1991#se:1080)
· [Civil Code, English, articles 1080–1097](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1080)
· [Model](../../../QuebecLaw/Property/CoownershipGovernance.lean)
· [Examples](../../../QuebecLaw/Property/CoownershipGovernanceExamples.lean)
