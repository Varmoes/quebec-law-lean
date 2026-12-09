# Work resumption and Commission reporting

[Construction labour](README.md) · [Coverage home](../README.md)

All 22 sections in this range have partial Lean models. The dates and IDs come from the archived official bilingual XML.

| Provision | Modeled scope and Lean declarations | Publisher date FR / EN | XML IDs FR / EN | Remaining work |
| --- | --- | --- | --- | --- |
| R-20, s. 7.5 | Resumption after proof of personal and workforce credentials and applicable public-contract authorization. `mayAuthorizeResumption` | `20220602` / `20220602` | `31657` / `31291` | Verify issued credentials, applicability, assignments, authorization and permission. |
| R-20, s. 7.5.1 | An established section 123 regulatory exemption is deemed proof for sections 7.3 and 7.5. `deemedProofOfExemptionFor7_3And7_5` | `19990401` / `19990401` | `31658` / `31292` | Identify applicable regulation and facts. |
| R-20, s. 7.6 | Authorized personnel exercise delegated powers and present identity and certificate when asked. `mayExerciseDelegatedSuspensionPowers`, `compliantDelegatedIdentification` | `19990401` / `19990401` | `31659` / `31293` | Verify delegation, identity, request and certificate. |
| R-20, s. 7.7 | Ten-day Tribunal review application and priority disposition. `mayRequestReview`, `priorityHearingAndDecisionRequired` | `20160101` / `20160101` | `31660` / `31294` | Verify section 7.4 decision, notification and procedural rules. |
| R-20, s. 7.8 | Filing in the correct Superior Court district and effect as final judgment. `mayFileTrueCopy`, `enforceableAsFinalSuperiorCourtJudgment` | `20160101` / `20160101` | `31661` / `31295` | Establish review outcome, date, true copy and territorial jurisdiction. |
| R-20, s. 7.9 | Commission reports to the Minister on request in the specified time and form. `compliantMinisterialTransmission` | `19990401` / `19990401` | `31662` / `31296` | Identify information, request and actual transmission. |
| R-20, s. 7.10 | Immunity for protected actors' good-faith official conduct. `judicialProceedingBarred` | `19990401` / `19990401` | `31663` / `31297` | Determine office, conduct, duties and good faith. |
| R-20, s. 8 | Calendar fiscal year and administrative expenses charged to the Commission. `fiscalYearInMonths`, `administrationExpenseChargedToCommission` | `19990401` / `19990401` | `31664` / `31298` | Determine the fiscal date boundaries and classify expenses. |
| R-20, s. 8.1 | Tribunal Fund contribution for expenses on covered matters on Government terms. `tribunalFundContributionRequired`, `compliantTribunalFundContribution` | `20160101` / `20160101` | `31925` / `31559` | Resolve the Government-set amounts and terms. |
| R-20, s. 9 | Annual submission, training-fund reporting, optional skills proposals and 15-day tabling. `compliantAnnualSubmission`, `compliantTrainingFundReporting`, `permissibleWorkforceProposal`, `compliantTabling` | `20220603` / `20220603` | `31665` / `31299` | Verify submission date, reporting contents and Assembly sitting status. |
| R-20, s. 9.1 | Summaries of governance, audit and HR committee reports. `hasRequiredCommitteeSummaries` | `20220603` / `20220603` | `258621` / `258639` | Check actual committee submissions and summaries. |
| R-20, s. 9.2 | Public employee code of ethics. `compliantEmployeeEthicsDisclosure` | `20220603` / `20220603` | `258622` / `258640` | Check the publication and applicable code. |
| R-20, s. 9.3 | Board governance disclosures and explanations of composition deficiencies. `completeGovernanceDisclosure` | `20230531` / `20230531` | `258623` / `258641` | Verify status, independence, representation, age at appointment and year-end compliance. |
| R-20, s. 9.4 | Director and officer disclosure, strict comparison for additional managers and compensation sums. `remunerationValue`, `officerWithinTopFive`, `discloseAdditionalManager`, `completeCompensationDisclosure` | `20220603` / `20220603` | `258624` / `258642` | Resolve ranking, ties, required information and payroll facts. |
| R-20, s. 9.5 | Actual and annualized disclosures for qualifying part-period officers. `disclosePartPeriodOfficer`, `completePartPeriodDisclosure` | `20220603` / `20220603` | `258625` / `258643` | Resolve annualization, rankings and the combined population. |
| R-20, s. 9.6 | Full severance disclosure in the departure report even if deferred. `severanceRequiredInReport` | `20220603` / `20220603` | `258626` / `258644` | Verify departure date and full amounts in reports. |
| R-20, s. 9.7 | Adapted G-1.02 specifications and reporting form. `compliantSpecifiedDisclosure` | `20220603` / `20220603` | `258627` / `258645` | Identify and integrate the actual specifications. |
| R-20, s. 10 | Budget preparation, prior-month submission to both committees and automatic January 1 commencement. `compliantBudgetProcess`, `budgetAutomaticallyOperativeJanuary1` | `20111202` / `20111202` | `31666` / `31300` | Establish calendar deadlines, submission and both approvals. |
| R-20, s. 11 | Annual and requested audits, plus account-book access for covered plans. `compliantAudits`, `auditorGeneralBookAccessRequired` | `19990401` / `19990401` | `31667` / `31301` | Verify government requests, administration and account classification. |
| R-20, s. 12 | Competent parliamentary committee hearing on administrative management at least every four years. `compliantParliamentaryHearing` | `20260402` / `20260402` | `31668` / `31302` | Determine the first and successive hearing clocks and committee competence. |
| R-20, s. 13 | Security by insurance for entrusted funds and transmission to the Minister. `compliantSecurityForEntrustedFunds` | `19991022` / `19991022` | `31669` / `31303` | Verify policy, entrusted funds and actual delivery. |
| R-20, s. 14 | Required regional offices and review of written employer or employee complaints. `regionalOfficeRequired`, `mustConsiderWrittenComplaint` | `19990401` / `19990401` | `31670` / `31304` | Verify necessity determination, complaint provenance and subject matter. |

## Verification

[Lean model](../../QuebecLaw/ConstructionLabour/WorkResumptionAndReporting.lean) · [Checked examples](../../QuebecLaw/ConstructionLabour/WorkResumptionAndReportingExamples.lean)

The examples cover permission to continue a public contract, the 10-day review boundary, the distinction between an original and reviewed decision, report tabling, remuneration totals, part-period officer disclosure, budget default, and the four-year parliamentary hearing period. The model classifies dates, administration facts and linked statute requirements. Legal review remains pending.

[Official French consolidation](https://www.legisquebec.gouv.qc.ca/fr/document/lc/R-20#se:7_5) · [Official English consolidation](https://www.legisquebec.gouv.qc.ca/en/document/cs/R-20#se:7_5)
