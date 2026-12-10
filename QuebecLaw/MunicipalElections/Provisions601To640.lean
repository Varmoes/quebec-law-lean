import QuebecLaw.MunicipalElections.Provisions361To400

namespace QuebecLaw.MunicipalElections.Provisions601To640


/-- Section 496. Ten-day departing-agent handover with supporting material. -/
def departingAgentTransferCompliant
    (departedBeforeReturn transmittedToLeaderOrIndependent includedTenureReturnVouchersAndAppointmentDocuments : Prop) (elapsedDays : Nat) : Prop :=
  departedBeforeReturn → transmittedToLeaderOrIndependent ∧ includedTenureReturnVouchersAndAppointmentDocuments ∧ elapsedDays ≤ 10

/-- Section 497. Authorized post-filing payment automatically corrects return. -/
def lateAuthorizedExpenseAutomaticallyCorrectsReturn
    (expensePaidAfterFiling underSpecifiedPaymentSubdivision : Prop) : Prop :=
  expensePaidAfterFiling ∧ underSpecifiedPaymentSubdivision

/-- Section 498. Transfer residue to party representative or retain in independent representative capacity. -/
def remainingAuthorizedPartyElectionAssetsTransferred
    (partyAgent filedReturn promptlyRemittedRemainingFundsAndCoveredGoods : Prop) : Prop :=
  partyAgent ∧ filedReturn → promptlyRemittedRemainingFundsAndCoveredGoods

/-- Section 499. Treasurer's newspaper publication within 30 days and public access notice. -/
def expenseReturnSummaryPublicationCompliant
    (allTimelyReturnsSummarized inGeneralCirculationNewspaper includedReceiptDateAndPublicAccessNotice : Prop) (elapsedDaysSinceFilingDeadline : Nat) : Prop :=
  allTimelyReturnsSummarized ∧ inGeneralCirculationNewspaper ∧ includedReceiptDateAndPublicAccessNotice ∧ elapsedDaysSinceFilingDeadline ≤ 30

/-- Section 499.1. Declaration of parties' leadership campaign launch with specified participants, dates and cap. -/
def leadershipCallDeclarationCompliant
    (authorizedPartyCallsCampaign qualifiedLeaderOrWrittenDesignee filedWithChief includesSupervisorKeyDatesAndExpenseCap : Prop) : Prop :=
  authorizedPartyCallsCampaign → qualifiedLeaderOrWrittenDesignee ∧ filedWithChief ∧ includesSupervisorKeyDatesAndExpenseCap

/-- Section 499.2. Written reporting of candidate and financial representative details. -/
def leadershipCandidateAndRepresentativeDetailsReported
    (qualifiedLeaderOrWrittenDesignee reportedCandidateIdentityAddressAndEntryDate reportedRepresentativeIdentityAddressAndCandidate : Prop) : Prop :=
  qualifiedLeaderOrWrittenDesignee ∧ reportedCandidateIdentityAddressAndEntryDate ∧ reportedRepresentativeIdentityAddressAndCandidate

/-- Section 499.3. Chief Electoral Officer maintains public online register with listed contents. -/
def leadershipRegisterCompliant
    (recordsCandidatesRepresentativesSubstitutesSupervisorAndExpenseCap publicOnChiefWebsite : Prop) : Prop :=
  recordsCandidatesRepresentativesSubstitutesSupervisorAndExpenseCap ∧ publicOnChiefWebsite

/-- Section 499.4. Authorized solicitation and collection under financial representative. -/
def leadershipContributionSolicitationAllowed
    (underFinancialRepresentative writtenAuthorization solelyForCandidatesCampaign : Prop) : Prop :=
  underFinancialRepresentative ∧ writtenAuthorization ∧ solelyForCandidatesCampaign

/-- Section 499.5. Separate eligible Québec account with restricted inflows and exclusive expense source. -/
def candidateLeadershipAccountCompliant
    (accountInQuebecBranchOfEligibleInstitution depositsOnlyQualifyingCollectionsOrLoans expensesPaidExclusivelyFromAccount : Prop) : Prop :=
  accountInQuebecBranchOfEligibleInstitution ∧ depositsOnlyQualifyingCollectionsOrLoans ∧ expensesPaidExclusivelyFromAccount

/-- Section 499.6. Party official representative uses statutory party account for loans and expenses. -/
def partyLeadershipAccountCompliant
    (partyAccountUnder439 partyLoansDeposited paidExpensesOnlyFromAccount : Prop) : Prop :=
  partyAccountUnder439 ∧ partyLoansDeposited ∧ paidExpensesOnlyFromAccount

/-- Section 499.7. Eligible contributors, approved recipient, ordinary $200 group-aggregated cap, and candidate's additional $800 route. -/
def leadershipContributionCompliant
    (municipalElector coOwnerOrCoOccupant properlyDesignated paidToRepresentativeOrAuthorizedPerson : Prop) (ordinaryCampaignTotalCents : Nat) : Prop :=
  municipalElector ∧ (coOwnerOrCoOccupant → properlyDesignated) ∧ paidToRepresentativeOrAuthorizedPerson ∧ ordinaryCampaignTotalCents ≤ 20000

/-- Section 499.8. Three-percent threshold and 30-day excess remittance, with amount helper. -/
def rallyCollectionExcessRemittanceCompliant
    (excessRemittedToChief : Prop) (rallyAmountsScaled totalContributionsScaled daysAfterLastRequiredReturn : Nat) : Prop :=
  3 * totalContributionsScaled < 100 * rallyAmountsScaled → excessRemittedToChief ∧ daysAfterLastRequiredReturn ≤ 30

/-- Section 499.9. Seven-day filings before vote and 30-day after vote. -/
def leadershipReceiptsFilingDue
    (beforeVoteReportingDay afterVoteReportingDay : Prop) : Prop :=
  beforeVoteReportingDay ∨ afterVoteReportingDay

/-- Section 499.10. Authorized candidate borrowing and party's separate route. -/
def candidateLeadershipLoanAuthorized
    (loanCompliesWith447AndAdapted447One priorWrittenCandidateAuthorization authorizationContainsRequiredInformation : Prop) : Prop :=
  loanCompliesWith447AndAdapted447One ∧ priorWrittenCandidateAuthorization ∧ authorizationContainsRequiredInformation

/-- Section 499.11. Campaign expenses classified by principal and authorized actor. -/
def leadershipExpenseRecognized
    (incurredForLeadershipCampaign incurredByCandidateFinancialRepresentativeOrDelegateOnBehalf incurredByPartyOfficialRepresentativeOrDelegateOnBehalf : Prop) : Prop :=
  incurredForLeadershipCampaign ∧ (incurredByCandidateFinancialRepresentativeOrDelegateOnBehalf ∨ incurredByPartyOfficialRepresentativeOrDelegateOnBehalf)

/-- Section 499.12. 60-day claim with candidate fallback and prescription upon failure. -/
def candidateExpenseClaimTimely
    (claimDeliveredToFinancialRepresentative representativeUnavailableUnreplaced deliveredToCandidate : Prop) (daysAfterVote : Nat) : Prop :=
  daysAfterVote ≤ 60 ∧ ((¬ representativeUnavailableUnreplaced ∧ claimDeliveredToFinancialRepresentative) ∨ (representativeUnavailableUnreplaced ∧ deliveredToCandidate))

/-- Section 499.13. 60-day party claim with leader fallback and prescription. -/
def partyExpenseClaimTimely
    (claimDeliveredToOfficialRepresentative representativeUnavailableUnreplaced deliveredToLeaderOrInterimLeader : Prop) (daysAfterVote : Nat) : Prop :=
  daysAfterVote ≤ 60 ∧ ((¬ representativeUnavailableUnreplaced ∧ claimDeliveredToOfficialRepresentative) ∨ (representativeUnavailableUnreplaced ∧ deliveredToLeaderOrInterimLeader))

/-- Section 499.14. 12-month payment, excluding contested claims and subject to extension regime. -/
def candidateLeadershipPaymentCompliant
    (coveredClaimsExceptContestedAndAllLoansPaid section499FifteenExtensionApplies : Prop) (monthsAfterVote : Nat) : Prop :=
  section499FifteenExtensionApplies ∨ (coveredClaimsExceptContestedAndAllLoansPaid ∧ monthsAfterVote ≤ 12)

/-- Section 499.15. Initial 12-month continuation and up to two further authorized windows, with 36-month deemed contribution. -/
def leadershipShortfallContributionCollectionAllowed
    (insufficientAccount solePurposePaysOutstandingClaimsAndLoans firstExtensionAuthorized secondExtensionAuthorized : Prop) (monthsAfterVote : Nat) : Prop :=
  insufficientAccount ∧ solePurposePaysOutstandingClaimsAndLoans ∧ (monthsAfterVote < 12 ∨ (firstExtensionAuthorized ∧ (monthsAfterVote < 24 ∨ (secondExtensionAuthorized ∧ monthsAfterVote < 36))))

/-- Section 499.16. Candidate return due within 90 days regardless of race status, and seven-year vouchers. -/
def candidateLeadershipReturnCompliant
    (filedWithPartyRepresentative chiefPrescribedForm relevantVouchersAndRequiredDocumentsAttached : Prop) (daysAfterVote : Nat) : Prop :=
  filedWithPartyRepresentative ∧ chiefPrescribedForm ∧ relevantVouchersAndRequiredDocumentsAttached ∧ daysAfterVote ≤ 90

/-- Section 499.16.1. Signature and two prescribed declarations. -/
def candidateLeadershipReturnDeclarationsCompliant
    (candidateSigned prescribedCandidateDeclaration prescribedFinancialRepresentativeDeclaration : Prop) : Prop :=
  candidateSigned ∧ prescribedCandidateDeclaration ∧ prescribedFinancialRepresentativeDeclaration

/-- Section 499.17. Quarterly complementary returns until full payment or expiry. -/
def complementaryCandidateReturnCompliant
    (unpaidAtInitialFiling stillOutstandingWithinApplicablePeriod filedToPartyRepresentativeOnQuarterlyDeadline prescribedFormAndVouchers : Prop) : Prop :=
  unpaidAtInitialFiling ∧ stillOutstandingWithinApplicablePeriod → filedToPartyRepresentativeOnQuarterlyDeadline ∧ prescribedFormAndVouchers

/-- Section 499.18. Residual funds sent with initial or final return and deposited in party account. -/
def leadershipResidueRemittanceCompliant
    (remainingAfterAllClaimsAndLoans remittedWithInitialOrFinalReturn depositedInPartyAccountUnder439 : Prop) : Prop :=
  remainingAfterAllClaimsAndLoans → remittedWithInitialOrFinalReturn ∧ depositedInPartyAccountUnder439

/-- Section 499.19. Party return within 120 days, attached candidate returns and seven-year supporting records. -/
def partyLeadershipReturnCompliant
    (filedWithChief chiefPrescribedForm includesCandidateReturnsReceivedUnder499Sixteen : Prop) (daysAfterVote : Nat) : Prop :=
  filedWithChief ∧ chiefPrescribedForm ∧ includesCandidateReturnsReceivedUnder499Sixteen ∧ daysAfterVote ≤ 120

/-- Section 499.19.1. Polling-day leader signature and two declarations. -/
def partyLeadershipReturnDeclarationsCompliant
    (signedByPollingDayLeaderOrInterim prescribedLeaderDeclaration prescribedOfficialRepresentativeDeclaration : Prop) : Prop :=
  signedByPollingDayLeaderOrInterim ∧ prescribedLeaderDeclaration ∧ prescribedOfficialRepresentativeDeclaration

/-- Section 499.20. Free correction in filing period, and leave for inadvertence afterward. -/
def leadershipReturnCorrectionAllowed
    (authorizedRepresentative withinFilingPeriod inadvertentError chiefLeaveGranted : Prop) : Prop :=
  authorizedRepresentative ∧ (withinFilingPeriod ∨ (inadvertentError ∧ chiefLeaveGranted))

/-- Section 499.21. Reasonable-cause extension of no more than 30 days. -/
def leadershipFilingExtensionAllowed
    (partyLeaderOrCandidateShowing reasonableCausePreventedPreparationAndFiling chiefGranted : Prop) (extensionDays : Nat) : Prop :=
  partyLeaderOrCandidateShowing ∧ reasonableCausePreventedPreparationAndFiling ∧ chiefGranted ∧ extensionDays ≤ 30

/-- Section 500. On-request copies excluding receipts for contributions of $50 or less. -/
def treasurerCopyTransmissionDue
    (chiefRequested notAlreadyHeldByChief contributionReceipt : Prop) (contributionCents : Nat) : Prop :=
  chiefRequested ∧ notAlreadyHeldByChief ∧ ¬ (contributionReceipt ∧ contributionCents ≤ 5000)

/-- Section 501. Seven-year retention and discretionary disposition of vouchers. -/
def treasurerRecordsRetentionDue
    (coveredRecords sevenYearsExpired : Prop) : Prop :=
  coveredRecords ∧ ¬ sevenYearsExpired

/-- Section 502. Party filing default, selection order, resignation exception and judicial continuation. -/
def partyDefaultAttendanceLost
    (identifiedPartyCouncilMember requiredReturnOrReportStillUnfiled qualifiedResignationException authorizedContinuation : Prop) (daysAfterDeadline : Nat) : Prop :=
  identifiedPartyCouncilMember ∧ requiredReturnOrReportStillUnfiled ∧ ¬ qualifiedResignationException ∧ ¬ authorizedContinuation ∧ 10 ≤ daysAfterDeadline

/-- Section 503. Independent's exclusion begins day ten and lasts until filing, subject to order. -/
def independentDefaultAttendanceLost
    (electedIndependent requiredReturnOrReportStillUnfiled authorizedContinuation : Prop) (daysAfterDeadline : Nat) : Prop :=
  electedIndependent ∧ requiredReturnOrReportStillUnfiled ∧ ¬ authorizedContinuation ∧ 10 ≤ daysAfterDeadline

/-- Section 504. Consequential attendance losses on statutory related bodies. -/
def derivedBodyAttendanceLost
    (councilAttendanceLost coveredRelatedBodySitting : Prop) : Prop :=
  councilAttendanceLost ∧ coveredRelatedBodySitting

/-- Section 505. Prior application and court continuation up to 30 days. -/
def judgeAttendanceContinuationAvailable
    (priorApplication orderMade : Prop) (extraDays : Nat) : Prop :=
  priorApplication ∧ orderMade ∧ extraDays ≤ 30

/-- Section 506. Additional filing time where qualifying cause proved. -/
def chiefElectoralFilingExtensionAvailable
    (provedSpecifiedOrOtherReasonableCause chiefElectoralOfficerGranted : Prop) : Prop :=
  provedSpecifiedOrOtherReasonableCause ∧ chiefElectoralOfficerGranted

/-- Section 507. Postdeadline correction through chief or judge depending on opposition, with within-period correction route. -/
def postDeadlineCorrectionAllowed
    (leaderOrIndependent inadvertentError chiefAllows judgeGrantsLeave justifiedOpposition : Prop) : Prop :=
  leaderOrIndependent ∧ inadvertentError ∧ ((¬ justifiedOpposition ∧ chiefAllows) ∨ (justifiedOpposition ∧ judgeGrantsLeave))

/-- Section 508. Three clear days' notice for sections 505–507 and judicial territorial venue for listed applications. -/
def coveredApplicationNoticeCompliant
    (treasurerNotified allLastElectionCandidatesNotified partyLeaderApplicant otherAuthorizedPartyLeadersNotified : Prop) (clearDays : Nat) : Prop :=
  treasurerNotified ∧ allLastElectionCandidatesNotified ∧ (partyLeaderApplicant → otherAuthorizedPartyLeadersNotified) ∧ 3 ≤ clearDays

/-- Section 509. Year-two December 31 debt trigger, lasting until repayment and report. -/
def independentDebtDefaultAttendanceLost
    (electedIndependent statutoryCutoffReached debtUnpaidAtCutoff debtsPaidAndProofReportFiled : Prop) : Prop :=
  electedIndependent ∧ statutoryCutoffReached ∧ debtUnpaidAtCutoff ∧ ¬ debtsPaidAndProofReportFiled

/-- Section 510. Prompt written notice to affected member of default and effects. -/
def treasurerDefaultNoticeCompliant
    (filingDeadlineMissedOrDebtProofAbsentAtCutoff writtenNoticePromptlyExplainsDefaultAndEffects : Prop) : Prop :=
  filingDeadlineMissedOrDebtProofAbsentAtCutoff → writtenNoticePromptlyExplainsDefaultAndEffects

/-- Section 511. Treasurer promptly notifies affected bodies of loss or recovery. -/
def attendanceStatusNoticeCompliant
    (lostOrRecoveredRightToAttend affectedBodiesPromptlyNotified : Prop) : Prop :=
  lostOrRecoveredRightToAttend → affectedBodiesPromptlyNotified

/-- Section 512. Per-sitting payment lost and annualized 1 percent per excluded sitting. -/
def perSittingRemunerationLost
    (notAuthorizedToAttend remunerationOrAllowanceSetPerSitting : Prop) : Prop :=
  notAuthorizedToAttend ∧ remunerationOrAllowanceSetPerSitting

/-- Section 499.7. The additional candidate contribution is for that candidate's own benefit. -/
def additionalSelfContributionAllowed (candidate contributesForOwnBenefit : Prop)
    (additionalTotalCents : Nat) : Prop :=
  candidate ∧ contributesForOwnBenefit ∧ additionalTotalCents ≤ 80000

/-- Section 499.8. Amount in hundredths of the input unit, before rounding. -/
def leadershipRallyExcessHundredths (rallyAmount totalContributions : Nat) : Nat :=
  100 * rallyAmount - 3 * totalContributions

/-- Section 499.15. The remaining loan or claim becomes the candidate's contribution. -/
def outstandingBalanceDeemedContribution (unpaidBalance thirtySixMonthsExpired : Prop) : Prop :=
  unpaidBalance ∧ thirtySixMonthsExpired

/-- Section 502. Council membership and prior electoral rank determine who is affected. -/
inductive PartyDefaultTarget where
  | leader | lastMayoralCandidate | highestVoteElectedPartyCandidate
  deriving DecidableEq

def partyDefaultTarget (leaderOnCouncil lastMayoralCandidateOnCouncil : Bool) :
    PartyDefaultTarget :=
  if leaderOnCouncil then .leader
  else if lastMayoralCandidateOnCouncil then .lastMayoralCandidate
  else .highestVoteElectedPartyCandidate

/-- Section 507. Within the filing period, the agent or representative may correct. -/
def electoralReturnCorrectionWithinPeriodAllowed (officialAgentOrRepresentative
    stillWithinFilingPeriod : Prop) : Prop :=
  officialAgentOrRepresentative ∧ stillWithinFilingPeriod

/-- Section 512. Reuses the annual-amount fraction specified in section 297. -/
def annualizedAttendanceDeduction (sittings annualAmount deduction : Nat) : Prop :=
  QuebecLaw.MunicipalElections.Provisions361To400.provisionalAttendanceDeduction sittings
    annualAmount deduction

end QuebecLaw.MunicipalElections.Provisions601To640
