# Preserved evidence, challenges to documents, trial and witnesses

[Civil procedure](README.md) · [Coverage home](../README.md)

Nineteen provisions have partial Lean models and compiler-checked examples.
Dates are publisher XML metadata. Legal review is pending.

| Provision | Modeled scope | Publisher date FR / EN |
|---|---|---|
| C-25.01, art. 256 | Use of retained discovery material in anticipated proceeding with re-examination and objections preserved. | `20160101` / `20160101` |
| C-25.01, art. 257 | Court authorization for preservation before trial, qualifying witness or property risk, and costs where filed. | `20160101` / `20160101` |
| C-25.01, art. 258 | Forgery challenge before judgment, including lack of prior knowledge after evidence closes. | `20160101` / `20160101` |
| C-25.01, art. 259 | Notice, response and exclusion or hearing outcomes, with grounds in a notified affidavit. The 10-day expiry is a supplied fact. | `20160101` / `20160101` |
| C-25.01, art. 260 | Filing order for original or authentic copy on request, including exceptional necessity of original. | `20160101` / `20160101` |
| C-25.01, art. 261 | Challenge to notification certificate and correction by authorization or predecision consent. | `20160101` / `20160101` |
| C-25.01, art. 262 | Document admission challenge and probability-supporting affidavit for origin or integrity challenges. | `20160101` / `20160101` |
| C-25.01, art. 263 | Proponent's proof obligation for semi-authentic act filed as copy, and original or certified-copy filing alternatives. | `20160101` / `20160101` |
| C-25.01, art. 264 | Formal notice and reasoned affidavit deadlines, evidence representation or access, and admission by silence limited to origin and integrity. | `20160101` / `20160101` |
| C-25.01, art. 265 | Ordinary sequence of evidence and argument, leave for further address and power to adjourn. | `20160101` / `20160101` |
| C-25.01, art. 266 | Diligence, necessity and no contrivance for adjournment, and sworn substitute account by consent and admission. | `20160101` / `20160101` |
| C-25.01, art. 267 | Court inspection or bailiff ascertainment during evidence stage. | `20160101` / `20160101` |
| C-25.01, art. 268 | Court may signal and authorize remediation of a deficiency before judgment. | `20160101` / `20161201` |
| C-25.01, art. 269 | Authorized subpoena issuers, ordinary ten-day and shortened 24-hour regimes, and orders to institutional officers. | `20241201` / `20241201` |
| C-25.01, art. 270 | Witness purposes and restrictions for notaries, surveyors and bailiffs. | `20160101` / `20160101` |
| C-25.01, art. 271 | Subpoena particulars and ministerial form classification. | `20160101` / `20160101` |
| C-25.01, art. 272 | Testimony by people at hearing and absence of advance as an insufficient excuse. | `20160101` / `20160101` |
| C-25.01, art. 273 | Prescribed first-day advances for witnesses other than a party, with direct coverage and other compensation exceptions. | `20160101` / `20160101` |
| C-25.01, art. 274 | Compulsion and measures for nonattendance, custody or conditional release, and no delay before examination. | `20160101` / `20200605` |

## Remaining work

Connect authorizations and preservation logistics to discovery history,
derive acts' authenticity and custody, and implement affidavit, notice,
court office and filing rules. Resolve article 262's French formulation
before setting down and the English formulation no later than at setting
down. The model takes timeliness as a supplied legal finding. Build trial
state transitions, including closure of evidence, scheduling after
adjournment and court leave. Connect witness forms and prescribed rates,
compute calendar periods, and model warrant execution and safeguards.
Historical applicability requires separate review.

[Code of Civil Procedure, French, articles 256–274](https://www.legisquebec.gouv.qc.ca/fr/document/lc/C-25.01#se:256)
· [Code of Civil Procedure, English, articles 256–274](https://www.legisquebec.gouv.qc.ca/en/document/cs/C-25.01#se:256)
· [Model](../../QuebecLaw/CivilProcedure/EvidenceChallengesAndWitnesses.lean)
· [Examples](../../QuebecLaw/CivilProcedure/EvidenceChallengesAndWitnessesExamples.lean)
