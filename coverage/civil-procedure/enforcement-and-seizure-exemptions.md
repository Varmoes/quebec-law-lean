# Enforcement, seizure and exemptions

[Civil procedure](README.md) · [Coverage home](../README.md)

Eighteen provisions have partial Lean models and compiler-checked examples.
Dates are publisher XML metadata. Legal review is pending.

| Provision | Modeled scope | Publisher date FR / EN |
|---|---|---|
| C-25.01, art. 687 | Bailiff's simple administration and trust account pending distribution. | `20160101` / `20160101` |
| C-25.01, art. 688 | Examination after enforceability and consent or court authorization for third person. | `20160101` / `20160101` |
| C-25.01, art. 689 | Examination arrangements, five-day subpoena, recording and prompt referral of difficulties. | `20160101` / `20160101` |
| C-25.01, art. 690 | Ten-day delay after service on liquidator where debtor dies before seizure and execution in deceased creditor's name subject to personal obligation exception. | `20160101` / `20160101` |
| C-25.01, art. 691 | Ten-day delay after service on now-capable person and execution in former representative's name. | `20221101` / `20221101` |
| C-25.01, art. 692 | Delivery or surrender default, notice of eviction and excluded days. | `20160101` / `20160101` |
| C-25.01, art. 693 | Abandonment on eviction and sale, donation or other disposal. | `20160101` / `20160101` |
| C-25.01, art. 694 | Household and personal-item allowance, work instruments, creditor exceptions and protected classes. Numbered paragraph 3 is repealed. | `20160101` / `20161201` |
| C-25.01, art. 695 | Necessary passenger vehicle exemption, alternative means and creditor or penal execution exceptions. | `20160101` / `20160101` |
| C-25.01, art. 696 | Both exempt property groups, court leave for later creditor and 50% cap for qualifying family claims. | `20250630` / `20250630` |
| C-25.01, art. 697 | Cultural exhibit exemption under published order and origin or service contract exceptions. | `20160101` / `20160101` |
| C-25.01, art. 698 | Exact numerator of income formula, ordinary and support bases, 30% and special 50% rates, and weekly exemption amounts dated 1 April 2026. | `20260401` / `20260401` |
| C-25.01, art. 699 | Instalment or voluntary deposit undertaking and deduction of expenses in qualifying cases. | `20160101` / `20160101` |
| C-25.01, art. 700 | Principal residence threshold, support and specified security exceptions, and conservatory judgment hypothec below threshold. | `20160101` / `20161201` |
| C-25.01, art. 701 | Judicial review of bailiff's exemption decision on application. | `20160101` / `20160101` |
| C-25.01, art. 702 | Permitted classes of movable or immovable property and judicial control. | `20160101` / `20160101` |
| C-25.01, art. 703 | Place of movable seizure, notification of third-party debtors, and classification of seized fruits and products of soil. | `20160101` / `20160101` |
| C-25.01, art. 704 | Ordinary hours, notice and exceptional hours or holiday branches, including continuation after 9 p.m. in parties' interests. | `20160101` / `20161201` |

## Remaining work

Connect enforceability, notification, deposit and distribution, calendar
calculations and relationships among creditor remedies. Formalize
valuation and ownership presumptions, classification and aggregation of
eligible income, payer-level exemptions, annual government publication
and monetary rounding. The model takes support-debt and special-rate
classifications separately. For article 704 the model treats the holiday
and out-of-hours exceptions as separate conditions and includes the
ordinary 9 p.m. boundary. Confirm these points and model later
continuation and protective measures. Historical applicability
requires separate review.

[Code of Civil Procedure, French, articles 687–704](https://www.legisquebec.gouv.qc.ca/fr/document/lc/C-25.01#se:687)
· [Code of Civil Procedure, English, articles 687–704](https://www.legisquebec.gouv.qc.ca/en/document/cs/C-25.01#se:687)
· [Model](../../QuebecLaw/CivilProcedure/EnforcementAndSeizureExemptions.lean)
· [Examples](../../QuebecLaw/CivilProcedure/EnforcementAndSeizureExemptionsExamples.lean)
