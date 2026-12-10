# Revalorization, review and recovery

This topic covers the *Automobile Insurance Act* (CQLR, c. A-25), archive positions 136–162 and sections 83.31–83.55 including inserts. Both official archived editions agree on the 27 numbered labels and version dates, and there are no nested or whole-section commencement markers. The models use classified events and monetary units. Legal review remains pending.

- [Lean model](../../QuebecLaw/AutomobileInsurance/CoordinationAndReview.lean)
- [Checked examples](../../QuebecLaw/AutomobileInsurance/CoordinationAndReviewExamples.lean)
- [Official French source](https://www.legisquebec.gouv.qc.ca/fr/document/lc/A-25#se:83_31)
- [Official English source](https://www.legisquebec.gouv.qc.ca/en/document/cs/A-25#se:83_31)

| Provision | Status and modeled scope | XML date-eev (FR / EN) | XML full-id (FR / EN) | Remaining work |
| --- | --- | --- | --- | --- |
| A-25, s. 83.31 | Partial model. Expert report payment capped by regulation following success and qualifying written report filing. | `20220701` / `20220701` | `187647` / `187301` | Verify section 83.8 qualification and prescribed ceiling. |
| A-25, s. 83.32 | Partial model. Interest commencement at adverse decision when review or Tribunal proceeding produces qualifying relief. | `20110401` / `20110401` | `187648` / `187302` | Apply Tax Administration Act interest rate and other prescribed cases. |
| A-25, s. 83.33 | Partial model. Accident-anniversary update of the relevant gross income basis. | `19990401` / `19990401` | `187649` / `187303` | Verify anniversary and income amounts, including employment determined under ss. 45–47. |
| A-25, s. 83.34 | Partial model. January 1 update and exceptions for a regulatory mechanism or external rate. | `20220701` / `20220701` | `187650` / `187304` | Classify each Schedule III, statutory or regulatory amount. |
| A-25, s. 83.35 | Partial model. Revalorization using current-to-prior CPI ratio. | `19990401` / `19990401` | `187651` / `187305` | Verify source series, dates and permitted rounding. |
| A-25, s. 83.36 | Partial model. Arithmetic mean of supplied monthly CPI and rules for incomplete data and statistical method changes. | `19990401` / `19990401` | `187652` / `187306` | Select the legally prescribed twelve-month window, verify missing data as of December 1 and determine precise implementation of changed methods. |
| A-25, s. 83.37 | Partial model. Half-up rounding of yearly CPI to one decimal. | `19990401` / `19990401` | `187653` / `187307` | Verify Statistics Canada values and representation scale. |
| A-25, s. 83.38 | Partial model. Half-up rounding of ratio to three decimals and exclusion of zero denominator. | `19990401` / `19990401` | `187654` / `187308` | Verify common scale, eligible dates and source indices. |
| A-25, s. 83.39 | Partial model. Revalorization rounded to the nearest dollar. | `19990401` / `19990401` | `187655` / `187309` | Verify statutory tie handling where needed; the model rounds exact half dollars upward. |
| A-25, s. 83.40 | Partial model. Protects private insurance pension against reduction due to annual income revalorization. | `19990401` / `19990401` | `187656` / `187310` | Verify causal link and policy. |
| A-25, s. 83.41 | Partial model. Société's exclusive jurisdiction subject to stated exceptions. | `19990401` / `19990401` | `187657` / `187311` | Model designation, delegated powers and immunity, and exclusion of imprisonment. |
| A-25, s. 83.42 | Partial model. Société regulatory power over matters within jurisdiction. | `19990401` / `19990401` | `187658` / `187312` | Verify applicable regulations. |
| A-25, s. 83.43 | Partial model. Written reasoned decision and different review or Tribunal notice duties. | `20060701` / `20060701` | `187659` / `187313` | Apply section 83.49(2) to initial officer's Tribunal notice and verify max or full award classifications. |
| A-25, s. 83.44 | Partial model. New decision after change affecting eligibility or potentially affecting amount. | `19990401` / `19990401` | `187660` / `187314` | Verify relevance of change and decision date. |
| A-25, s. 83.44.1 | Partial model. Reconsideration gate for three legal grounds and no filed review or proceeding. | `19990401` / `19990401` | `187661` / `187315` | Verify individual grounds, procedure, replacement effect and application of Division II. |
| A-25, s. 83.44.2 | Partial model. Reimbursement decision only speaks to its own subject. | `19990701` / `19990701` | `187853` / `187507` | Verify that decision falls under the cited division and identify other claims. |
| A-25, s. 83.45 | Partial model. Sixty-day administrative review, written grounds and maximum or full-award exception. | `19990401` / `19990401` | `187662` / `187316` | Verify notification time, applicant status and valid late permission. |
| A-25, s. 83.46 | Partial model. Late permission where applicant could not act sooner for serious and valid reasons. | `19990701` / `19990701` | `187663` / `187317` | Review evidence and exercise of discretion. |
| A-25, s. 83.47 | Partial model. Catalogues Société dispositions on review including new entitlement and amount determination. | `19990401` / `19990401` | `187664` / `187318` | Verify outcome and amount. |
| A-25, s. 83.48 | Partial model. Written reasons and Tribunal contest notice for officer on review, subject to maximum or full award exception. | `19990401` / `19990401` | `187665` / `187319` | Verify actual delivery and notice. |
| A-25, s. 83.49 | Partial model. Sixty-day direct contest and delayed review route, with separate start event and 90-day extension. | `20060701` / `20060701` | `187666` / `187320` | Verify extension notice, calendar and absence of review decision. |
| A-25, s. 83.50 | Partial model. Overpayment, three-year timing and regulated deductions. | `19990401` / `19990401` | `187667` / `187321` | Confirm amount, effect of proceedings and discretionary cancellation for unrecoverability. |
| A-25, s. 83.51 | Partial model. Prior payments generally protected after reduction or cancellation in review or Tribunal, except fraud or proceedings over s. 83.50. | `19990401` / `19990401` | `187668` / `187322` | Verify nature of original decision, source of payment and scope of exceptions. |
| A-25, s. 83.52 | Partial model. Protection on essential-fact or invalidating-defect reconsideration unless fraud. | `19990401` / `19990401` | `187669` / `187323` | Verify statutory reconsideration ground and fraud proof. |
| A-25, s. 83.53 | Partial model. Three-year recovery from act blocking Société's ability to act as subrogee. | `19990401` / `19990401` | `187670` / `187324` | Verify section 83.59 and discretionary cancellation. |
| A-25, s. 83.54 | Partial model. Decision stating amount and reasons for exigibility puts debtor in default. | `19990401` / `19990401` | `187671` / `187325` | Model interruption of applicable prescription and verify service. |
| A-25, s. 83.55 | Partial model. Certificate eligibility and prescribed content and amount. | `19990401` / `19990401` | `187672` / `187326` | Reconcile historical Commission des affaires sociales wording with Tribunal stage and model evidentiary effect. |
