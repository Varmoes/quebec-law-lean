# Election expenses, intervenors, attendance and offences

[School elections coverage](README.md)

Chapter positions 361–450 in both December 1, 2024 XML editions cover sections 206.50–221.2 with decimal inserts. Eighty-six entries have partial models and four are repealed. Dates in the table are publisher metadata.

[Lean models](../../QuebecLaw/SchoolElections/Provisions361To450.lean) · [Checked examples](../../QuebecLaw/SchoolElections/Provisions361To450Examples.lean)

The models require verification of the applicable edition, governing governance regime and transition. Sections 206.56, 209.3, 209.6, 209.33 and 209.34 cross-refer to 2020, c. 1, s. 324. Court orders and later statutory changes need independent legal review. Section 209.29 has different French and English publisher dates.

| Provision | Status and modeled scope | Publisher date FR / EN | XML ID FR / EN | Remaining work |
| --- | --- | --- | --- | --- |
| E-2.3, s. 206.50 | Partial Lean model. Pre-filing obligation for uncontested claims received within 60 days. `payTimelyUncontestedClaimBeforeReturn`. | `20021117` / `20021117` | `199247` / `198722` | Payment evidence and timing definitions. |
| E-2.3, s. 206.51 | Partial Lean model. Window for claims to director general after candidate's deadline. `directorClaimWindow`. | `20200208` / `20200208` | `199248` / `198723` | Funds remitted under §209.5 and §§206.52–206.53. |
| E-2.3, s. 206.52 | Partial Lean model. Payment in full if reserve covers claim. `reservedClaimPaidInFull`. | `20200208` / `20200208` | `199249` / `198724` | Excess deposit after day 180. |
| E-2.3, s. 206.53 | Partial Lean model. Insufficient or absent reserve triggers notice and invoice forwarding. `underReservedClaimNotice`. | `20200208` / `20200208` | `199250` / `198725` | Dispute, supplementary funds and payment. |
| E-2.3, s. 206.54 | Partial Lean model. Untimely claim sends reserved amount to general fund. `unclaimedReserveGoesToGeneralFund`. | `20200208` / `20200208` | `199251` / `198726` | Verify deadlines and disposition facts. |
| E-2.3, s. 206.55 | Partial Lean model. Judgment or authorized good-faith error exception for disputed payment. `contestedClaimMayBePaid`. | `20200208` / `20200208` | `199252` / `198727` | Exclude consent judgments and define entitled objectors. |
| E-2.3, s. 206.56 | Partial Lean model. Year of statutory August 2 debt deadline. `debtClearanceDeadlineYear`. | `20200208` / `20200208` | `199253` / `198728` | Transition 2020 c. 1 s. 324 and proof of payment. |
| E-2.3, s. 207 | Partial Lean model. Election, 15-percent threshold or restart on death. `expenseReimbursementGate`. | `20200208` / `20200208` | `199025` / `198500` | Regulation, reimbursement cap, eligible votes and filing under §208. |
| E-2.3, s. 208 | Partial Lean model. Both report and return must precede reimbursement. `reimbursementFilingPrerequisite`. | `20021117` / `20021117` | `199026` / `198501` | Verify valid filings under §§209 and 209.4. |
| E-2.3, s. 209 | Partial Lean model. Candidate financial report within 90 days. `financialReportTiming`. | `20200208` / `20200208` | `199027` / `198502` | Prescribed form, recipients and $100 contribution aggregation. |
| E-2.3, s. 209.1 | Partial Lean model. Small contribution amounts belong in aggregate disclosure. `smallContributionTotalsRequired`. | `20110501` / `20110501` | `199254` / `198729` | Other entries, including activity fees. Paragraph 1 repealed. |
| E-2.3, s. 209.2 | Partial Lean model. Reporting period endpoint and receipts. `financialReportPeriodAndReceipts`. | `20021117` / `20021117` | `199255` / `198730` | Verify scope and receipt completeness. |
| E-2.3, s. 209.3 | Partial Lean model. Trigger for further financial reporting. `followupFinancialReportTrigger`. | `20200208` / `20200208` | `199256` / `198731` | October 1 deadline, coverage dates and 2020 c. 1 s. 324. |
| E-2.3, s. 209.4 | Partial Lean model. Election expense return within 90 days. `expenseReturnTiming`. | `20200208` / `20200208` | `199257` / `198732` | Form and supporting materials. |
| E-2.3, s. 209.5 | Partial Lean model. Late uncontested claims require itemization and cheque. `lateClaimStatementAndCheque`. | `20200208` / `20200208` | `199258` / `198733` | Statement detail and amount. |
| E-2.3, s. 209.6 | Partial Lean model. Remaining funds remitted to director general. `remainingElectionFundRemittance`. | `20200208` / `20200208` | `199259` / `198734` | Deposit and 2020 c. 1 s. 324 transition. |
| E-2.3, s. 209.7 | Partial Lean model. Duty to send requested documents the chief officer lacks. `reportCopyTransmissionRequired`. | `20200208` / `20200208` | `199260` / `198735` | Proof of request and receipt. |
| E-2.3, s. 209.8 | Partial Lean model. Year of the fifth anniversary of receipt. `documentRetentionAnniversaryYear`. | `20200208` / `20200208` | `199261` / `198736` | Actual dates and destruction or return of vouchers. |
| E-2.3, s. 209.9 | Partial Lean model. Elector or qualifying unincorporated group majority. `privateIntervenorApplicantEligible`. | `20021117` / `20021117` | `199262` / `198737` | Elector proof and organizational classification. |
| E-2.3, s. 209.10 | Partial Lean model. Two individual application declarations. `individualApplicationDeclaration`. | `20021117` / `20021117` | `199263` / `198738` | Remaining prescribed information and representations. |
| E-2.3, s. 209.11 | Partial Lean model. Core organizational and leader details. `groupApplicationIdentity`. | `20021117` / `20021117` | `199264` / `198739` | Remaining group application disclosures. |
| E-2.3, s. 209.12 | Partial Lean model. Application filing window. `authorizationApplicationWindow`. | `20200208` / `20200208` | `199265` / `198740` | Correct returning officer and evidence of filing. |
| E-2.3, s. 209.13 | Partial Lean model. Procedural protections for rejected authorization. `writtenAuthorizationRefusal`. | `20021117` / `20021117` | `199266` / `198741` | Conforming application issuance. |
| E-2.3, s. 209.14 | Partial Lean model. Authorization list transmission by 15th day before polling. `authorizationListDue`. | `20021117` / `20021117` | `199267` / `198742` | Recipients and list particulars. |
| E-2.3, s. 209.15 | Partial Lean model. Single authorization per election period. `intervenorAuthorizationCount`. | `20021117` / `20021117` | `199268` / `198743` | Validity period and representative restrictions. |
| E-2.3, s. 209.16 | Partial Lean model. Five days for resigning representative's expense report. `resigningRepresentativeReportTiming`. | `20021117` / `20021117` | `199269` / `198744` | Written notices, payee and vouchers. |
| E-2.3, s. 209.17 | Partial Lean model. Group leader's substitution and written notice trigger. `groupRepresentativeReplacement`. | `20021117` / `20021117` | `199270` / `198745` | Appointment and immediate notice. |
| E-2.3, s. 209.18 | Partial Lean model. Expense must relate to stated purpose and avoid direct candidate advocacy. `intervenorPurposeRestriction`. | `20021117` / `20021117` | `199271` / `198746` | Classify particular expense. |
| E-2.3, s. 209.19 | Partial Lean model. Prohibition on joint or coordinated expenses. `independentIntervenorExpense`. | `20021117` / `20021117` | `199272` / `198747` | Determine the underlying facts. |
| E-2.3, s. 209.20 | Partial Lean model. Permitted expense funds by type of intervenor. `intervenorFundingSource`. | `20190613` / `20190613` | `199273` / `198748` | Account, payment form and signature. |
| E-2.3, s. 209.21 | Partial Lean model. Only group representative incurs expenses on group's behalf. `groupExpensesIncurredByRepresentative`. | `20021117` / `20021117` | `199274` / `198749` | Related cross-referenced obligations. |
| E-2.3, s. 209.22 | Partial Lean model. Itemized invoice requirement starts at $25. `intervenorInvoiceRequired`. | `20021117` / `20021117` | `199275` / `198750` | Invoice content and evidence of payment. |
| E-2.3, s. 209.23 | Partial Lean model. Thirty-day expense report deadline. `intervenorReturnTiming`. | `20021117` / `20021117` | `199276` / `198751` | Prescribed form and supporting documents. |
| E-2.3, s. 209.24 | Partial Lean model. Cross-reference list for adapted intervenor reporting. `adaptedIntervenorReportRules`. | `20021117` / `20021117` | `199277` / `198752` | Required modifications. |
| E-2.3, s. 209.25 | Partial Lean model. One ground to withdraw authorization. `withdrawalForApplicationInaccuracy`. | `20021117` / `20021117` | `199278` / `198753` | Other grounds and procedural protections. |
| E-2.3, s. 209.26 | Partial Lean model. Contestation itself does not suspend execution. `authorizationChallengeStaysDecision`. | `20200605` / `20200605` | `199279` / `198754` | Service, forum, priority and finality. |
| E-2.3, s. 209.27 | Partial Lean model. Attendance suspended from day ten until filing subject to extension. `boardAttendanceSuspendedForMissingReturn`. | `20200208` / `20200208` | `199280` / `198755` | Scope of §§209.28–209.29. |
| E-2.3, s. 209.28 | Partial Lean model. Derivative attendance restrictions. `relatedBodyAttendanceSuspended`. | `20200208` / `20200208` | `199281` / `198756` | Verify membership and type of body. |
| E-2.3, s. 209.29 | Partial Lean model. Order may extend attendance up to 30 days if requested before loss. `judicialAttendanceExtension`. | `20021117` / `20200208` | `199282` / `198757` | FR/EN dates differ. Verify judicial order and duration. |
| E-2.3, s. 209.30 | Partial Lean model. Excusable failure permits judicial order. `judicialReliefForFilingFailure`. | `20021117` / `20021117` | `199283` / `198758` | Discretion, applicant and terms. |
| E-2.3, s. 209.31 | Partial Lean model. Correction after deadline requires judicial permission. `correctionRequiresPermission`. | `20021117` / `20021117` | `199284` / `198759` | Procedure and error proof. |
| E-2.3, s. 209.32 | Partial Lean model. Court of Québec district nexus. `competentJudgeForFilingRelief`. | `20200208` / `20200208` | `199285` / `198760` | Territorial and procedural verification. |
| E-2.3, s. 209.33 | Partial Lean model. Attendance suspension until payment and reporting. `debtBasedAttendanceSuspension`. | `20200208` / `20200208` | `199286` / `198761` | Derivative restrictions and 2020 c. 1 s. 324. |
| E-2.3, s. 209.34 | Partial Lean model. Trigger for written warning of failure and effects. `missingReportWrittenNotice`. | `20200208` / `20200208` | `199287` / `198762` | Promptness, scope and transition. |
| E-2.3, s. 209.35 | Partial Lean model. Director general's board-notification trigger. `notifyBoardOfAttendanceLoss`. | `20200208` / `20200208` | `199288` / `198763` | Other recipients and promptness. |
| E-2.3, s. 209.36 | Partial Lean model. Period-linked loss of allowance or reimbursement. `allowanceLostDuringSuspension`. | `20200208` / `20200208` | `199289` / `198764` | Identify covered benefits and dates. |
| E-2.3, s. 210 | Partial Lean model. Government must make fixing rules for reimbursable election expenses. `reimbursementRulesByRegulation`. | `20200208` / `20200208` | `199028` / `198503` | Locate regulation and applicable limits. |
| E-2.3, s. 211 | Partial Lean model. Newspaper distribution territory by election type. `noticeGeographicScope`. | `20200208` / `20200208` | `199029` / `198504` | Timing and content. |
| E-2.3, s. 212 | Partial Lean model. One offence branch for list preparation or revision. `knowingElectorListOmission`. | `20021117` / `20021117` | `199030` / `198505` | Additional offence branches. |
| E-2.3, s. 212.1 | Partial Lean model. One offence branch for obstructing lawful application. `revisorRefusesApplication`. | `20021117` / `20021117` | `199290` / `198765` | Other offence branches. |
| E-2.3, s. 213 | Partial Lean model. One knowing candidacy offence branch. `knowinglyUnqualifiedCandidacy`. | `20200208` / `20200208` | `199031` / `198506` | Other branches and §221 bilingual cross-reference. |
| E-2.3, s. 213.1 | Partial Lean model. Employer offence for §112 breach. `employerContravenesVotingLeave`. | `20061214` / `20061214` | `199325` / `198800` | Cross-reference leave rules and §221.0.1. |
| E-2.3, s. 214 | Partial Lean model. One offence branch for excess votes. `repeatVotingOffence`. | `20140101` / `20140101` | `199032` / `198507` | Other branches and §§220–221. |
| E-2.3, s. 215 | Partial Lean model. One offence branch for knowing premature destruction. `knowinglyDestroysBallotEarly`. | `20021117` / `20021117` | `199033` / `198508` | Other branches. |
| E-2.3, s. 216 | Partial Lean model. Common offence branch for fraudulent refusal or failure to act. `fraudulentOfficerFailure`. | `19990401` / `19990401` | `199034` / `198509` | Contravention branch and scope of fraud prerequisite. |
| E-2.3, s. 217 | Partial Lean model. One offence branch for voting secrecy. `votingSecrecyViolation`. | `19990401` / `19990401` | `199035` / `198510` | Other forms of interference. |
| E-2.3, s. 218 | Partial Lean model. Employer offence branch for statutory leave violations. `employerElectionLeaveOffence`. | `19990401` / `19990401` | `199036` / `198511` | Other misconduct and sections 201–204. |
| E-2.3, s. 219 | Partial Lean model. One benefit-based influence offence branch. `candidateBenefitInducement`. | `19990401` / `19990401` | `199037` / `198512` | Other branch and proof. |
| E-2.3, s. 219.1 | Partial Lean model. Partisan work prohibited for specified election officer after oath. `partisanElectionOfficerOffence`. | `20200208` / `20200208` | `199291` / `198766` | Employee provisions and exceptions. |
| E-2.3, s. 219.2 | Partial Lean model. Election expense ceiling violation. `excessElectionExpenseOffence`. | `20021117` / `20021117` | `199292` / `198767` | Other branches and §206.47. |
| E-2.3, s. 219.3 | Partial Lean model. False or falsified supporting records. `falseElectionVoucherOffence`. | `20110501` / `20110501` | `199293` / `198768` | Paragraph 1 repealed. |
| E-2.3, s. 219.4 | Partial Lean model. One unauthorized candidate financing offence branch. `unauthorizedCandidateFinancingOffence`. | `20021117` / `20021117` | `199294` / `198769` | Deemed permission and other actors. |
| E-2.3, s. 219.5 | Partial Lean model. Offence for filing before paying timely uncontested claim. `failureToPayClaimsOffence`. | `20021117` / `20021117` | `199295` / `198770` | Interpret with §206.50 and verify receipt date. |
| E-2.3, s. 219.6 | Partial Lean model. Offence for unauthorized or premature reimbursement. `improperExpenseReimbursementOffence`. | `20200208` / `20200208` | `199296` / `198771` | Establish statutory circumstances and filing chronology. |
| E-2.3, s. 219.7 | Partial Lean model. One post-event financing offence branch. `postElectionFundraisingOffence`. | `20021117` / `20021117` | `199297` / `198772` | Statutory exceptions. |
| E-2.3, s. 219.8 | Partial Lean model. One knowing improper contribution collection branch. `knowingImproperContributionCollection`. | `20200208` / `20200208` | `199298` / `198773` | Defects and other branches. |
| E-2.3, s. 219.9 | Partial Lean model. Offence branch for failure to issue contribution receipt. `unreceiptedContributionOffence`. | `20110501` / `20110501` | `199299` / `198774` | Independent monetary threshold and source restrictions. |
| E-2.3, s. 219.10 | Partial Lean model. Free media access offence branch for unequal offers. `unequalFreeElectionMediaOffence`. | `20021117` / `20021117` | `199300` / `198775` | Other technologies and equitable quality and quantity. |
| E-2.3, s. 219.11 | Partial Lean model. One offence branch for noncompliant loan writing. `undocumentedCandidateLoanOffence`. | `20021117` / `20021117` | `199301` / `198776` | Surety and other branches. |
| E-2.3, s. 219.12 | Partial Lean model. One offence branch for depositing noncompliant funds. `improperDepositOffence`. | `20021117` / `20021117` | `199302` / `198777` | Payment source and other branches. |
| E-2.3, s. 219.13 | Partial Lean model. Offence gate for unauthorized statutory election expense conduct. `unauthorizedExpenseOffence`. | `20110501` / `20110501` | `199303` / `198778` | Map authorized actors and conduct. |
| E-2.3, s. 219.14 | Partial Lean model. One offence branch for unauthorized order. `unauthorizedElectionOrderOffence`. | `20110501` / `20110501` | `199304` / `198779` | Price and other branches. |
| E-2.3, s. 219.15 | Partial Lean model. One election advertising attribution offence branch. `unattributedElectionPrintOffence`. | `20021117` / `20021117` | `199305` / `198780` | Other media and statutory extended meaning of candidate. |
| E-2.3, s. 219.16 | Partial Lean model. Exact cross-referenced offences. `privateInterventionCrossReferenceOffence`. | `20021117` / `20021117` | `199306` / `198781` | Actual proof of statutory contravention. |
| E-2.3, s. 219.17 | Partial Lean model. Payment without required invoice. `unsupportedElectionPaymentOffence`. | `20021117` / `20021117` | `199307` / `198782` | Verify particulars under §206.48. |
| E-2.3, s. 219.18 | Partial Lean model. Intervenor or representative reporting offence. `privateIntervenorReportOffence`. | `20021117` / `20021117` | `199308` / `198783` | Proof of filer capacity and timeliness. |
| E-2.3, s. 219.19 | Partial Lean model. Knowing attendance after statutory loss of right. `knowingAttendanceOffence`. | `20021117` / `20021117` | `199309` / `198784` | Relevant body and actual loss. |
| E-2.3, s. 219.20 | Partial Lean model. Residual offence applies when no other chapter offence covers breach. `residualOffence`. | `20061214` / `20061214` | `199326` / `198801` | Establish applicable provision. |
| E-2.3, s. 219.21 | Partial Lean model. Attempt offence for listed acts. `attemptOffence`. | `20110501` / `20110501` | `199330` / `198805` | Whether the attempt and covered branch are proven. |
| E-2.3, s. 220 | Partial Lean model. Fine endpoints by offender type and recidivism. `electionFineSection220Base`. | `20021117` / `20021117` | `199038` / `198513` | Map exact predicate offences. |
| E-2.3, s. 221 | Partial Lean model. Fine endpoints by offender type and recidivism. `electionFineSection221Base`. | `20110501` / `20110501` | `199039` / `198514` | Unresolved cross-reference. FR first cites §212, EN first cites §213. |
| E-2.3, s. 221.0.1 | Partial Lean model. French §213.1 fine endpoints. `section221_0_1FrenchFineRange`. | `20061214` / `20061214` | `199327` / `198802` | EN uses “or more than” in threshold wording. Review bilingual construction before applying. |
| E-2.3, s. 221.1 | Partial Lean model. Fine endpoints by offender type. `section221_1FineRange`. | `20111209` / `20111209` | `199310` / `198785` | Map covered offence branches. |
| E-2.3, s. 221.1.0.1 | Partial Lean model. Fine endpoints for §219.2. `section219_2FineRange`. | `20111209` / `20111209` | `199336` / `198811` | Proof and sentence. |
| E-2.3, s. 221.1.1 | Partial Lean model. Additional discretionary fine based on twice the illegal contribution. `additionalIllegalContributionFine`. | `20110501` / `20110501` | `199331` / `198806` | Prosecutor application, conviction under specified branches and standard fine schedule. |
| E-2.3, s. 221.1.2 | Repealed in both editions. | `20150401` / `20150401` | `199332` / `198807` | Verify earlier operative text if needed. |
| E-2.3, s. 221.1.3 | Repealed in both editions. | `20150401` / `20150401` | `199333` / `198808` | Verify earlier operative text if needed. |
| E-2.3, s. 221.1.4 | Repealed in both editions. | `20150401` / `20150401` | `199334` / `198809` | Verify earlier operative text if needed. |
| E-2.3, s. 221.1.5 | Repealed in both editions. | `20150401` / `20150401` | `199335` / `198810` | Verify earlier operative text if needed. |
| E-2.3, s. 221.2 | Partial Lean model. Fifty dollars per day for missing Chapter XI filing. `dailyLateFilingFine`. | `20021117` / `20021117` | `199311` / `198786` | Compute applicable delay and confirm offence. |

[Official French consolidation](https://www.legisquebec.gouv.qc.ca/fr/document/lc/E-2.3) · [Official English consolidation](https://www.legisquebec.gouv.qc.ca/en/document/cs/E-2.3)
