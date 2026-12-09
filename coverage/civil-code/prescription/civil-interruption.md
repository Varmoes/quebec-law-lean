# Civil interruption of prescription

[Prescription](README.md) · [Coverage home](../../README.md)

These provisions are indexed and have partial, mechanically checked Lean
models. The dates are publisher XML metadata.

| Provision | Modeled scope | Publisher date FR / EN |
|---|---|---|
| CCQ-1991, art. 2892 | Timely judicial application or qualifying equivalent. Service on the intended person no later than 60 days after prescription expires. Arbitration notice must describe the dispute and follow applicable notification rules. | `20160101` / `20160101` |
| CCQ-1991, art. 2893 | Creditor's demand to participate in distribution alongside other creditors. | `19990401` / `20140501` |
| CCQ-1991, art. 2894 | Dismissal, discontinuance or peremption defeats interruption. | `19990401` / `20140501` |
| CCQ-1991, art. 2895 | Separate three-month additional period for qualifying non-merits dispositions where prescription has expired or expires in less than three months, with judicial and arbitral reference events. | `20160101` / `20160101` |
| CCQ-1991, art. 2896 | Interruption until final judgment or transaction, for all parties and rights arising from the same source. | `19990401` / `20160406` |
| CCQ-1991, art. 2897 | Class action interruption benefits group members who did not request exclusion. | `20160101` / `19990401` |
| CCQ-1991, art. 2898 | Right acknowledgement or renunciation of the benefit of elapsed time. | `19990401` / `20151101` |
| CCQ-1991, art. 2899 | Interruption against a principal debtor or surety affects both. | `19990401` / `20151101` |
| CCQ-1991, art. 2900 | Extension to other creditors or debtors of a solidary or indivisible obligation. | `19990401` / `19990401` |
| CCQ-1991, art. 2901 | No extension to other joint creditors or debtors of a divisible obligation. | `19990401` / `19990401` |
| CCQ-1991, art. 2902 | Coheir interruption affects other solidary parties only as to that coheir's portion in the divisible obligation case. | `19990401` / `19990401` |
| CCQ-1991, art. 2903 | Prescription starts anew for the same period after interruption ends. | `19990401` / `20140501` |

## Remaining work

Establish initial period, dates and calendar computation, valid service,
eligible initiating acts and distributions, dispositions, judgment finality,
transactions, and class membership and exclusions. For the award branch of
article 2895, the French text refers to filing of the award and the English
text to when it is made. The model identifies the award event and leaves
the relevant date's interpretation open. Establish acknowledgement,
renunciation, solidarity, indivisibility, coheir shares and the relationship of
rights to their source. Version applicability and legal review remain pending.

[Civil Code, articles 2892–2903](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:2892)
· [Model](../../../QuebecLaw/Prescription/CivilInterruption.lean)
· [Examples](../../../QuebecLaw/Prescription/CivilInterruptionExamples.lean)
