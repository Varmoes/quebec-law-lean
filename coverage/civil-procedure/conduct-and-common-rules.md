# Conduct of proceedings and common procedural rules

[Civil procedure](README.md) · [Coverage home](../README.md)

These provisions have partial, mechanically checked Lean models. Dates are publisher XML metadata.

| Provision | Modeled scope | Lean definitions and checked examples | Publisher date FR / EN |
|---|---|---|---|
| C-25.01, art. 17 | Hearing or due calling of party affected by court action. Adversarial principle through judgment and execution in contentious matters. Decision grounds must have been open to debate. | `article17MayAffectPartyRights`, `article17CourtMustUpholdAdversarialPrinciple`, `article17MayRelyOnGround`; checked calling, execution and inability to debate. | `20160101` / `20161201` |
| C-25.01, art. 18 | Parties' procedural acts, pleadings, mode of defence and proof proportionate in cost and time to nature, complexity and purpose. Judges apply proportionality in management with proper administration of justice. | `article18PartyStepCompliant`, `article18JudicialManagementCompliant`; checked both duties. | `20160101` / `20160101` |
| C-25.01, art. 19 | Parties control case subject to judicial management and procedural rules and time limits. Required focus on resolving dispute and good-faith conduct. Private settlement, judicial conciliation and other termination routes available during proceeding. | `article19PartyControlWithinRules`, `article19LitigationConductCompliant`, `article19RoutesAvailableDuringProceedings`; checked scope, misconduct and conciliation. | `20160101` / `20161201` |
| C-25.01, art. 20 | Ongoing mutual information for fair debate and preservation of relevant evidence. Timely communication of facts supporting contentions and intended proof. | `article20CooperationCompliant`, `article20TimelyDisclosureCompliant`; checked failed preservation and untimely disclosure. | `20160101` / `20160101` |
| C-25.01, art. 21 | Called witness must appear, testify and tell truth. Caller explains reason, subject and conduct, and promptly advises if no longer needed. | `article21CalledWitnessComplied`, `article21WitnessInformationCompliant`; checked truth and notice. | `20160101` / `20161201` |
| C-25.01, art. 22 | Expert's overriding court mission in contentious and non-contentious matters, for party, joint or court appointment. Requires objectivity, impartiality and thoroughness. | `article22ExpertMissionCompliant`, checked missing priority of court's mission. | `20160101` / `20160101` |
| C-25.01, art. 23 | Natural persons may act in person subject to Code and regulatory procedure. | `article23SelfRepresentationAvailable`, checked compliant self-representation. | `20160101` / `20160101` |
| C-25.01, art. 24 | Oath undertakes truth or impartial, competent performance. Required by law or where court deems necessary in interests of justice, taken before judge, clerk or authorized person. | `article24OathUndertakings`, `article24OathRequired`, `article24ValidRecipient`; checked truth, judicial requirement and unauthorized recipient. | `20160101` / `20160101` |
| C-25.01, art. 25 | Procedural purposes, timely correction of breach of non-public-order rule, and compatible substitute procedure where none specified. | `article25Purposes`, `article25FailureDoesNotBarDecision`, `article25AlternativeProcedurePermitted`; checked dispute resolution, public order exclusion, and incompatibility. | `20160101` / `20160101` |
| C-25.01, art. 26 | Prefer suitable technology available to parties and court. Court may use such means, order parties to use them in interests of justice, or require physical attendance where necessary despite agreement. | `article26PreferTechnology`, `article26CourtMayUseTechnology`, `article26CourtMayOrderTechnology`, `article26CourtMayRequireInPerson`; checked availability, judicial use, necessity and attendance despite agreement. | `20201211` / `20201211` |
| C-25.01, art. 27 | Joint Chief Justice and Justice Minister decision during government-declared emergency or practical impossibility, extending or suspending prescription or procedure period for specified time, or authorizing alternate communication. Immediate effect and prompt Gazette publication required. | `article27MeasureAuthorized`, `article27JointDecisionEffectiveImmediately`, `article27GazetteDutyDischarged`; checked joint decision, alternate communications, effectiveness and publication. | `20160101` / `20160101` |

## Remaining work

Establish proper calling, opportunity for debate and whether rights are affected. Determine proportionality, appropriate disclosure orders and deadlines, good faith and exceptions, evidentiary procedure, qualified oaths, expert duties and representation limits. Determine public-order rules and available cures, suitable technology and procedural safeguards. Resolve emergency instrument applicability, scope and date computations. Legal review remains pending.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/C-25.01#se:17)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/C-25.01#se:17)
· [Model](../../QuebecLaw/CivilProcedure/ConductAndCommonRules.lean)
· [Examples](../../QuebecLaw/CivilProcedure/ConductAndCommonRulesExamples.lean)
