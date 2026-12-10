namespace QuebecLaw.SchoolElections.Provisions361To450

/-- Applicability of the archived rule to the facts is supplied separately. -/
def inApplicableEdition (editionVerified rule : Prop) : Prop :=
  editionVerified ∧ rule

/-- E-2.3, s. 206.50. Pre-filing obligation for uncontested claims received within 60 days. -/
def payTimelyUncontestedClaimBeforeReturn (authorizedCandidate contested : Prop) (daysAfterPolling : Nat) : Prop :=
  authorizedCandidate ∧ daysAfterPolling ≤ 60 ∧ ¬ contested

/-- E-2.3, s. 206.51. Window for claims to director general after candidate's deadline. -/
def directorClaimWindow (daysAfterCandidateClaimDeadline : Nat) : Prop :=
  0 < daysAfterCandidateClaimDeadline ∧ daysAfterCandidateClaimDeadline ≤ 120

/-- E-2.3, s. 206.52. Payment in full if reserve covers claim. -/
def reservedClaimPaidInFull (claim reserved : Nat) : Prop :=
  claim ≤ reserved

/-- E-2.3, s. 206.53. Insufficient or absent reserve triggers notice and invoice forwarding. -/
def underReservedClaimNotice (claim reserved : Nat) : Prop :=
  reserved = 0 ∨ reserved < claim

/-- E-2.3, s. 206.54. Untimely claim sends reserved amount to general fund. -/
def unclaimedReserveGoesToGeneralFund (presentedWithinTime : Prop) : Prop :=
  ¬ presentedWithinTime

/-- E-2.3, s. 206.55. Judgment or authorized good-faith error exception for disputed payment. -/
def contestedClaimMayBePaid (competentJudgmentAfterHearing consentOrSettlement directorAuthorized noCandidateObjects goodFaithError : Prop) : Prop :=
  (competentJudgmentAfterHearing ∧ ¬ consentOrSettlement) ∨
    (directorAuthorized ∧ noCandidateObjects ∧ goodFaithError)

/-- E-2.3, s. 206.56. Year of statutory August 2 debt deadline. -/
def debtClearanceDeadlineYear (pollingYear : Nat) : Nat :=
  pollingYear + 1

/-- E-2.3, s. 207. Election, 15-percent threshold or restart on death. -/
def expenseReimbursementGate (authorizedCandidate elected restartedDueToCandidateDeath compliantReportedExpenses : Prop) (votesFor validVotesCast : Nat) : Prop :=
  authorizedCandidate ∧ compliantReportedExpenses ∧ (elected ∨ restartedDueToCandidateDeath ∨ (0 < validVotesCast ∧ 15 * validVotesCast ≤ 100 * votesFor))

/-- E-2.3, s. 208. Both report and return must precede reimbursement. -/
def reimbursementFilingPrerequisite (financialReportFiled expenseReturnFiled : Prop) : Prop :=
  financialReportFiled ∧ expenseReturnFiled

/-- E-2.3, s. 209. Candidate financial report within 90 days. -/
def financialReportTiming (elapsedDays : Nat) : Prop :=
  elapsedDays ≤ 90

/-- E-2.3, s. 209.1. Small contribution amounts belong in aggregate disclosure. -/
def smallContributionTotalsRequired (amountDollars : Nat) : Prop :=
  amountDollars < 100

/-- E-2.3, s. 209.2. Reporting period endpoint and receipts. -/
def financialReportPeriodAndReceipts (periodEndsDayBeforeFiling includesCopiesOfEveryContributionReceiptInPeriod : Prop) : Prop :=
  periodEndsDayBeforeFiling ∧ includesCopiesOfEveryContributionReceiptInPeriod

/-- E-2.3, s. 209.3. Trigger for further financial reporting. -/
def followupFinancialReportTrigger (debtsOrCampaignPropertyOnFirstFiling dischargeReportAlreadyFiled : Prop) : Prop :=
  debtsOrCampaignPropertyOnFirstFiling ∧ ¬ dischargeReportAlreadyFiled

/-- E-2.3, s. 209.4. Election expense return within 90 days. -/
def expenseReturnTiming (elapsedDays : Nat) : Prop :=
  elapsedDays ≤ 90

/-- E-2.3, s. 209.5. Late uncontested claims require itemization and cheque. -/
def lateClaimStatementAndCheque (omittedWithinSixtyDays candidateIntendsToContest : Prop) : Prop :=
  omittedWithinSixtyDays ∧ ¬ candidateIntendsToContest

/-- E-2.3, s. 209.6. Remaining funds remitted to director general. -/
def remainingElectionFundRemittance (august2FollowingPollingYear positiveBalance : Prop) : Prop :=
  august2FollowingPollingYear ∧ positiveBalance

/-- E-2.3, s. 209.7. Duty to send requested documents the chief officer lacks. -/
def reportCopyTransmissionRequired (chiefOfficerRequested requiredChapterDocument chiefLacksCopy : Prop) : Prop :=
  chiefOfficerRequested ∧ requiredChapterDocument ∧ chiefLacksCopy

/-- E-2.3, s. 209.8. Year of the fifth anniversary of receipt. -/
def documentRetentionAnniversaryYear (receiptYear : Nat) : Nat :=
  receiptYear + 5

/-- E-2.3, s. 209.9. Elector or qualifying unincorporated group majority. -/
def privateIntervenorApplicantEligible (individualElector unincorporatedGroup : Prop) (naturalElectors groupMembers : Nat) : Prop :=
  individualElector ∨ (unincorporatedGroup ∧ groupMembers < 2 * naturalElectors ∧ naturalElectors ≤ groupMembers)

/-- E-2.3, s. 209.10. Two individual application declarations. -/
def individualApplicationDeclaration (declaresQualifiedElector declaresNoDirectCandidatePromotionOrOpposition : Prop) : Prop :=
  declaresQualifiedElector ∧ declaresNoDirectCandidatePromotionOrOpposition

/-- E-2.3, s. 209.11. Core organizational and leader details. -/
def groupApplicationIdentity (includesNameAddressPhoneFormationAndObjects includesLeaderContactInformation : Prop) : Prop :=
  includesNameAddressPhoneFormationAndObjects ∧ includesLeaderContactInformation

/-- E-2.3, s. 209.12. Application filing window. -/
def authorizationApplicationWindow (daysBeforePoll : Nat) : Prop :=
  20 ≤ daysBeforePoll ∧ daysBeforePoll ≤ 44

/-- E-2.3, s. 209.13. Procedural protections for rejected authorization. -/
def writtenAuthorizationRefusal (hadOpportunityForObservationsOrCorrection written reasoned : Prop) : Prop :=
  hadOpportunityForObservationsOrCorrection ∧ written ∧ reasoned

/-- E-2.3, s. 209.14. Authorization list transmission by 15th day before polling. -/
def authorizationListDue (daysBeforePoll : Nat) : Prop :=
  15 ≤ daysBeforePoll

/-- E-2.3, s. 209.15. Single authorization per election period. -/
def intervenorAuthorizationCount (countDuringElectionPeriod : Nat) : Prop :=
  countDuringElectionPeriod ≤ 1

/-- E-2.3, s. 209.16. Five days for resigning representative's expense report. -/
def resigningRepresentativeReportTiming (daysSinceResignation : Nat) : Prop :=
  daysSinceResignation ≤ 5

/-- E-2.3, s. 209.17. Group leader's substitution and written notice trigger. -/
def groupRepresentativeReplacement (died resigned dismissed unableToAct : Prop) : Prop :=
  died ∨ resigned ∨ dismissed ∨ unableToAct

/-- E-2.3, s. 209.18. Expense must relate to stated purpose and avoid direct candidate advocacy. -/
def intervenorPurposeRestriction (withinStatedPurpose directlyPromotesOrOpposesCandidate : Prop) : Prop :=
  withinStatedPurpose ∧ ¬ directlyPromotesOrOpposesCandidate

/-- E-2.3, s. 209.19. Prohibition on joint or coordinated expenses. -/
def independentIntervenorExpense (jointExpense agreementCollusionOrAssociation : Prop) : Prop :=
  ¬ jointExpense ∧ ¬ agreementCollusionOrAssociation

/-- E-2.3, s. 209.20. Permitted expense funds by type of intervenor. -/
def intervenorFundingSource (individualIntervenor ownFunds electorMemberFunds : Prop) : Prop :=
  (individualIntervenor ∧ ownFunds) ∨ (¬ individualIntervenor ∧ electorMemberFunds)

/-- E-2.3, s. 209.21. Only group representative incurs expenses on group's behalf. -/
def groupExpensesIncurredByRepresentative (actorIsGroupRepresentative : Prop) : Prop :=
  actorIsGroupRepresentative

/-- E-2.3, s. 209.22. Itemized invoice requirement starts at $25. -/
def intervenorInvoiceRequired (amountCents : Nat) : Prop :=
  2500 ≤ amountCents

/-- E-2.3, s. 209.23. Thirty-day expense report deadline. -/
def intervenorReturnTiming (daysSincePoll : Nat) : Prop :=
  daysSincePoll ≤ 30

/-- E-2.3, s. 209.24. Cross-reference list for adapted intervenor reporting. -/
def adaptedIntervenorReportRules (sourceSection : String) : Prop :=
  sourceSection ∈ ["209.7", "209.8", "209.30"]

/-- E-2.3, s. 209.25. One ground to withdraw authorization. -/
def withdrawalForApplicationInaccuracy (applicationContainsFalseOrInaccurateInformation : Prop) : Prop :=
  applicationContainsFalseOrInaccurateInformation

/-- E-2.3, s. 209.26. Contestation itself does not suspend execution. -/
def authorizationChallengeStaysDecision (courtOrdersStay : Prop) : Prop :=
  courtOrdersStay

/-- E-2.3, s. 209.27. Attendance suspended from day ten until filing subject to extension. -/
def boardAttendanceSuspendedForMissingReturn (electedCandidate overdueUnfiledReportOrReturn extensionCoversDay : Prop) (daysSinceDeadline : Nat) : Prop :=
  electedCandidate ∧ overdueUnfiledReportOrReturn ∧ 10 ≤ daysSinceDeadline ∧ ¬ extensionCoversDay

/-- E-2.3, s. 209.28. Derivative attendance restrictions. -/
def relatedBodyAttendanceSuspended (boardAttendanceSuspended serviceCentreCommitteeOrCommission memberByReasonOfBoardSeat : Prop) : Prop :=
  boardAttendanceSuspended ∧ (serviceCentreCommitteeOrCommission ∨ memberByReasonOfBoardSeat)

/-- E-2.3, s. 209.29. Order may extend attendance up to 30 days if requested before loss. -/
def judicialAttendanceExtension (applicationBeforeLoss : Prop) (additionalDays : Nat) : Prop :=
  applicationBeforeLoss ∧ additionalDays ≤ 30

/-- E-2.3, s. 209.30. Excusable failure permits judicial order. -/
def judicialReliefForFilingFailure (absenceDeathIllnessOrOtherReasonableCauseProved : Prop) : Prop :=
  absenceDeathIllnessOrOtherReasonableCauseProved

/-- E-2.3, s. 209.31. Correction after deadline requires judicial permission. -/
def correctionRequiresPermission (afterFilingPeriodExpired : Prop) : Prop :=
  afterFilingPeriodExpired

/-- E-2.3, s. 209.32. Court of Québec district nexus. -/
def competentJudgeForFilingRelief (quebecCourtJudge districtCoversAnyPartOfServiceTerritory : Prop) : Prop :=
  quebecCourtJudge ∧ districtCoversAnyPartOfServiceTerritory

/-- E-2.3, s. 209.33. Attendance suspension until payment and reporting. -/
def debtBasedAttendanceSuspension (elected unpaidOnAugust2FollowingPollingYear dateOnOrAfterTrigger debtsNowPaid proofReportFiled : Prop) : Prop :=
  elected ∧ unpaidOnAugust2FollowingPollingYear ∧ dateOnOrAfterTrigger ∧ ¬ (debtsNowPaid ∧ proofReportFiled)

/-- E-2.3, s. 209.34. Trigger for written warning of failure and effects. -/
def missingReportWrittenNotice (missingAtPrescribedDeadline missingDischargeReportAtAugust2 : Prop) : Prop :=
  missingAtPrescribedDeadline ∨ missingDischargeReportAtAugust2

/-- E-2.3, s. 209.35. Director general's board-notification trigger. -/
def notifyBoardOfAttendanceLoss (personLostAttendanceRight : Prop) : Prop :=
  personLostAttendanceRight

/-- E-2.3, s. 209.36. Period-linked loss of allowance or reimbursement. -/
def allowanceLostDuringSuspension (attendanceRightLostForPeriod : Prop) : Prop :=
  attendanceRightLostForPeriod

/-- E-2.3, s. 210. Government must make fixing rules for reimbursable election expenses. -/
def reimbursementRulesByRegulation (governmentRegulationSetsFixingRules : Prop) : Prop :=
  governmentRegulationSetsFixingRules

/-- E-2.3, s. 211. Newspaper distribution territory by election type. -/
def noticeGeographicScope (parentSeatByElection coversElectoralDivision coversServiceCentre : Prop) : Prop :=
  (parentSeatByElection ∧ coversElectoralDivision) ∨ (¬ parentSeatByElection ∧ coversServiceCentre)

/-- E-2.3, s. 212. One offence branch for list preparation or revision. -/
def knowingElectorListOmission (preparationOrRevision knowinglyOmitsEligiblePerson : Prop) : Prop :=
  preparationOrRevision ∧ knowinglyOmitsEligiblePerson

/-- E-2.3, s. 212.1. One offence branch for obstructing lawful application. -/
def revisorRefusesApplication (revisor lawfulListAmendmentApplication refusedToAllow : Prop) : Prop :=
  revisor ∧ lawfulListAmendmentApplication ∧ refusedToAllow

/-- E-2.3, s. 213. One knowing candidacy offence branch. -/
def knowinglyUnqualifiedCandidacy (offersCandidacy knowsRequiredQualificationsMissing : Prop) : Prop :=
  offersCandidacy ∧ knowsRequiredQualificationsMissing

/-- E-2.3, s. 213.1. Employer offence for §112 breach. -/
def employerContravenesVotingLeave (isEmployer contravenesSection112 : Prop) : Prop :=
  isEmployer ∧ contravenesSection112

/-- E-2.3, s. 214. One offence branch for excess votes. -/
def repeatVotingOffence (votesCast votesEntitled : Nat) : Prop :=
  votesEntitled < votesCast

/-- E-2.3, s. 215. One offence branch for knowing premature destruction. -/
def knowinglyDestroysBallotEarly (knowingDestruction beforeElectionContestPeriodEnds : Prop) : Prop :=
  knowingDestruction ∧ beforeElectionContestPeriodEnds

/-- E-2.3, s. 216. Common offence branch for fraudulent refusal or failure to act. -/
def fraudulentOfficerFailure (returningOrElectionOfficer fraudulentlyNeglectsOrRefusesToAct : Prop) : Prop :=
  returningOrElectionOfficer ∧ fraudulentlyNeglectsOrRefusesToAct

/-- E-2.3, s. 217. One offence branch for voting secrecy. -/
def votingSecrecyViolation (knowingly violatesOrAttemptsToViolateSecrecy : Prop) : Prop :=
  knowingly ∧ violatesOrAttemptsToViolateSecrecy

/-- E-2.3, s. 218. Employer offence branch for statutory leave violations. -/
def employerElectionLeaveOffence (employer contravenesSections201To204 : Prop) : Prop :=
  employer ∧ contravenesSections201To204

/-- E-2.3, s. 219. One benefit-based influence offence branch. -/
def candidateBenefitInducement (candidateOrCandidateConsent benefitPromisedOrGiven attemptsVoteInfluenceOrAbstention : Prop) : Prop :=
  candidateOrCandidateConsent ∧ benefitPromisedOrGiven ∧ attemptsVoteInfluenceOrAbstention

/-- E-2.3, s. 219.1. Partisan work prohibited for specified election officer after oath. -/
def partisanElectionOfficerOffence (nonEmployeeElectionOfficer oathTaken engagesInPartisanWork : Prop) : Prop :=
  nonEmployeeElectionOfficer ∧ oathTaken ∧ engagesInPartisanWork

/-- E-2.3, s. 219.2. Election expense ceiling violation. -/
def excessElectionExpenseOffence (candidate incursOrAuthorizesExpenses : Prop) (expenses maximum : Nat) : Prop :=
  candidate ∧ incursOrAuthorizesExpenses ∧ maximum < expenses

/-- E-2.3, s. 219.3. False or falsified supporting records. -/
def falseElectionVoucherOffence (makesFalseInvoiceReceiptOrVoucher falsifiesInvoiceReceiptOrVoucher : Prop) : Prop :=
  makesFalseInvoiceReceiptOrVoucher ∨ falsifiesInvoiceReceiptOrVoucher

/-- E-2.3, s. 219.4. One unauthorized candidate financing offence branch. -/
def unauthorizedCandidateFinancingOffence (unauthorizedCandidate solicitsOrCollectsContributions incursExpenses contractsLoans : Prop) : Prop :=
  unauthorizedCandidate ∧ (solicitsOrCollectsContributions ∨ incursExpenses ∨ contractsLoans)

/-- E-2.3, s. 219.5. Offence for filing before paying timely uncontested claim. -/
def failureToPayClaimsOffence (authorizedCandidate returnFiled timelyUncontestedClaimRemainsUnpaidAtFiling : Prop) : Prop :=
  authorizedCandidate ∧ returnFiled ∧ timelyUncontestedClaimRemainsUnpaidAtFiling

/-- E-2.3, s. 219.6. Offence for unauthorized or premature reimbursement. -/
def improperExpenseReimbursementOffence (directorGeneral reimbursesAuthorizedCandidate section207Circumstances returnAlreadyFiled : Prop) : Prop :=
  directorGeneral ∧ reimbursesAuthorizedCandidate ∧ (¬ section207Circumstances ∨ ¬ returnAlreadyFiled)

/-- E-2.3, s. 219.7. One post-event financing offence branch. -/
def postElectionFundraisingOffence (authorizedCandidate afterRelevantElectionEvent disallowedSolicitationCollectionOrPermission : Prop) : Prop :=
  authorizedCandidate ∧ afterRelevantElectionEvent ∧ disallowedSolicitationCollectionOrPermission

/-- E-2.3, s. 219.8. One knowing improper contribution collection branch. -/
def knowingImproperContributionCollection (authorizedCandidateOrDesignatedCollector collectsContribution knowsStatutoryDefect : Prop) : Prop :=
  authorizedCandidateOrDesignatedCollector ∧ collectsContribution ∧ knowsStatutoryDefect

/-- E-2.3, s. 219.9. Offence branch for failure to issue contribution receipt. -/
def unreceiptedContributionOffence (candidateOrDesignatedCollector collectsContribution issuesReceipt : Prop) : Prop :=
  candidateOrDesignatedCollector ∧ collectsContribution ∧ ¬ issuesReceipt

/-- E-2.3, s. 219.10. Free media access offence branch for unequal offers. -/
def unequalFreeElectionMediaOffence (coveredMediaActor freeSpaceOrAirtimeDuringElection equityOfferedToSameOfficeCandidates : Prop) : Prop :=
  coveredMediaActor ∧ freeSpaceOrAirtimeDuringElection ∧ ¬ equityOfferedToSameOfficeCandidates

/-- E-2.3, s. 219.11. One offence branch for noncompliant loan writing. -/
def undocumentedCandidateLoanOffence (candidate contractedLoan hasSection206_29Writing : Prop) : Prop :=
  candidate ∧ contractedLoan ∧ ¬ hasSection206_29Writing

/-- E-2.3, s. 219.12. One offence branch for depositing noncompliant funds. -/
def improperDepositOffence (authorizedCandidate depositsIntoElectionFund fundsCollectedUnderChapter11 : Prop) : Prop :=
  authorizedCandidate ∧ depositsIntoElectionFund ∧ ¬ fundsCollectedUnderChapter11

/-- E-2.3, s. 219.13. Offence gate for unauthorized statutory election expense conduct. -/
def unauthorizedExpenseOffence (coveredExpenseOrUse lacksRequiredAuthority : Prop) : Prop :=
  coveredExpenseOrUse ∧ lacksRequiredAuthority

/-- E-2.3, s. 219.14. One offence branch for unauthorized order. -/
def unauthorizedElectionOrderOffence (acceptsOrExecutesElectionExpenseOrder authorizedCandidateAuthorizedOrder : Prop) : Prop :=
  acceptsOrExecutesElectionExpenseOrder ∧ ¬ authorizedCandidateAuthorizedOrder

/-- E-2.3, s. 219.15. One election advertising attribution offence branch. -/
def unattributedElectionPrintOffence (printerOrManufacturer knowsMaterialElectionRelated identifiesPrinterOrManufacturer identifiesResponsibleCandidate : Prop) : Prop :=
  printerOrManufacturer ∧ knowsMaterialElectionRelated ∧ (¬ identifiesPrinterOrManufacturer ∨ ¬ identifiesResponsibleCandidate)

/-- E-2.3, s. 219.16. Exact cross-referenced offences. -/
def privateInterventionCrossReferenceOffence (breachedProvision : String) : Prop :=
  breachedProvision ∈ ["206.45", "209.15", "209.17", "209.18", "209.19", "209.20", "209.21", "209.22"]

/-- E-2.3, s. 219.17. Payment without required invoice. -/
def unsupportedElectionPaymentOffence (authorizedExpenseActor paidElectionExpense invoiceCompliesWithSection206_48 : Prop) : Prop :=
  authorizedExpenseActor ∧ paidElectionExpense ∧ ¬ invoiceCompliesWithSection206_48

/-- E-2.3, s. 219.18. Intervenor or representative reporting offence. -/
def privateIntervenorReportOffence (requiredFiler failsToFileSection209_23Report : Prop) : Prop :=
  requiredFiler ∧ failsToFileSection209_23Report

/-- E-2.3, s. 219.19. Knowing attendance after statutory loss of right. -/
def knowingAttendanceOffence (attendsAsMember knowsRightToAttendLost : Prop) : Prop :=
  attendsAsMember ∧ knowsRightToAttendLost

/-- E-2.3, s. 219.20. Residual offence applies when no other chapter offence covers breach. -/
def residualOffence (contravenesActOrRegulation anotherChapterOffenceCovers : Prop) : Prop :=
  contravenesActOrRegulation ∧ ¬ anotherChapterOffenceCovers

/-- E-2.3, s. 219.21. Attempt offence for listed acts. -/
def attemptOffence (attempt section219_4Contribution section219_8Or219_12Or219_13 : Prop) : Prop :=
  attempt ∧ (section219_4Contribution ∨ section219_8Or219_12Or219_13)

/-- E-2.3, s. 220. Fine endpoints by offender type and recidivism. -/
def electionFineSection220Base (naturalPerson subsequent : Bool) : Nat × Nat :=
  if subsequent then (if naturalPerson then (200, 2000) else (600, 6000)) else (if naturalPerson then (100, 1000) else (300, 3000))

/-- E-2.3, s. 221. Fine endpoints by offender type and recidivism. -/
def electionFineSection221Base (naturalPerson subsequent : Bool) : Nat × Nat :=
  if subsequent then (if naturalPerson then (1000, 10000) else (3000, 30000)) else (if naturalPerson then (500, 5000) else (1500, 15000))

/-- E-2.3, s. 221.0.1. French §213.1 fine endpoints. -/
def section221_0_1FrenchFineRange (naturalPerson subsequent : Bool) : Nat × Nat :=
  electionFineSection220Base naturalPerson subsequent

/-- E-2.3, s. 221.1. Fine endpoints by offender type. -/
def section221_1FineRange (naturalPerson : Bool) : Nat × Nat :=
  if naturalPerson then (1000, 10000) else (3000, 30000)

/-- E-2.3, s. 221.1.0.1. Fine endpoints for §219.2. -/
def section219_2FineRange (fineDollars : Nat) : Prop :=
  5000 ≤ fineDollars ∧ fineDollars ≤ 20000

/-- E-2.3, s. 221.1.1. Additional discretionary fine based on twice the illegal contribution. -/
def additionalIllegalContributionFine (illegalContributionCents : Nat) : Nat :=
  2 * illegalContributionCents

/-- E-2.3, s. 221.2. Fifty dollars per day for missing Chapter XI filing. -/
def dailyLateFilingFine (daysOfDelay : Nat) : Nat :=
  50 * daysOfDelay

end QuebecLaw.SchoolElections.Provisions361To450
