import Std

namespace QuebecLaw.HistoricalPoliticalFinancing.Provisions099To146

/-- F-2, s. 90.1. -/
def independentPostpollAnnualReturn (verifiedHistoricalApplicability : Prop)
    (independent postpollContributionsOrRemainingElectionFunds filedByNextApril1 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (independent → postpollContributionsOrRemainingElectionFunds → filedByNextApril1)

/-- F-2, s. 91. -/
def publicInspectionOfFinancingReturns (verifiedHistoricalApplicability : Prop)
    (coveredDocument available : Prop) (daysAfterReceipt : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredDocument → 14 ≤ daysAfterReceipt → available)

/-- F-2, s. 94. -/
def nonfilerDisqualification (verifiedHistoricalApplicability : Prop)
    (coveredAssemblyMember overdueReturnOutstanding judicialReliefApplies : Prop) (daysAfterDeadline : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredAssemblyMember ∧ overdueReturnOutstanding ∧ ¬ judicialReliefApplies ∧ 10 ≤ daysAfterDeadline)

/-- F-2, s. 95. -/
def sittingWhileFinancingDisqualified (verifiedHistoricalApplicability : Prop)
    (violatedSection94 : Prop) (days fineCents : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (violatedSection94 ∧ fineCents = 50000 * days)

/-- F-2, s. 96. -/
def divisionContraventionFine (verifiedHistoricalApplicability : Prop)
    (divisionOffence otherThanSection95 : Prop) (fineDollars : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (divisionOffence ∧ otherThanSection95 ∧ 100 ≤ fineDollars ∧ fineDollars ≤ 1000)

/-- F-2, s. 97. -/
def specifiedChapterOffenceFine (verifiedHistoricalApplicability : Prop)
    (firstGroupOffence : Prop) (isElector : Bool) (fineDollars : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (firstGroupOffence ∧ (if isElector then 100 ≤ fineDollars else 1000 ≤ fineDollars) ∧ fineDollars ≤ 25000)

/-- F-2, s. 98. -/
def chapterProsecutionAuthority (verifiedHistoricalApplicability : Prop)
    (directorGeneral hasAuthorizationFromDirectorGeneral : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (directorGeneral ∨ hasAuthorizationFromDirectorGeneral)

/-- F-2, s. 99. -/
def pre1978FundsTransfer (verifiedHistoricalApplicability : Prop)
    (fundsHeldOnApril1_1978 byExistingPartyOrAgent remittedAndSeparatelyDeposited : Prop) (daysAfterApril1 : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (fundsHeldOnApril1_1978 → byExistingPartyOrAgent → remittedAndSeparatelyDeposited ∧ daysAfterApril1 ≤ 90)

/-- F-2, s. 101. -/
def historicalElectionExpenseDefinition (verifiedHistoricalApplicability : Prop)
    (incurredDuringElectionPeriod servesEnumeratedPoliticalPurpose statutoryExclusion : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (incurredDuringElectionPeriod ∧ servesEnumeratedPoliticalPurpose ∧ ¬ statutoryExclusion)

/-- F-2, s. 102. -/
def partyOfficialAgent (verifiedHistoricalApplicability : Prop)
    (partyIncursExpenses agentAppointed : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (partyIncursExpenses → agentAppointed)

/-- F-2, s. 102.1. -/
def deputyElectionSpendingCap (verifiedHistoricalApplicability : Prop)
    (leaderApproved validAppointment : Prop) (spending authorizedLimit : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (leaderApproved ∧ validAppointment ∧ spending ≤ authorizedLimit)

/-- F-2, s. 103. -/
def candidateOfficialAgent (verifiedHistoricalApplicability : Prop)
    (candidate officialAgentAppointed : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (candidate → officialAgentAppointed)

/-- F-2, s. 104. -/
def officialAgentQualification (verifiedHistoricalApplicability : Prop)
    (elector candidateOrElectionOfficerOrEmployeeOfOfficer : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (elector ∧ ¬ candidateOrElectionOfficerOrEmployeeOfOfficer)

/-- F-2, s. 104.1. -/
def payElectionExpenseOutOfFund (verifiedHistoricalApplicability : Prop)
    (agentOrDeputy electionExpense paidFromFund : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (agentOrDeputy → electionExpense → paidFromFund)

/-- F-2, s. 104.2. -/
def lawfulElectionFundDeposit (verifiedHistoricalApplicability : Prop)
    (heldUnderChapterOne authorizedPartyAssociationOrIndependent : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (heldUnderChapterOne ∧ authorizedPartyAssociationOrIndependent)

/-- F-2, s. 105. -/
def generalExpensesAuthorization (verifiedHistoricalApplicability : Prop)
    (duringElectionPeriod incursOrAuthorizes qualifiedAgentOrDeputy : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (duringElectionPeriod → incursOrAuthorizes → qualifiedAgentOrDeputy)

/-- F-2, s. 106. -/
def printedElectionAttribution (verifiedHistoricalApplicability : Prop)
    (printedElectionMaterial identifiesPrinter identifiesResponsiblePersonOrAgent : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (printedElectionMaterial → identifiesPrinter ∧ identifiesResponsiblePersonOrAgent)

/-- F-2, s. 106.1. -/
def freeEquitableCampaignMedia (verifiedHistoricalApplicability : Prop)
    (free airtimeOrSpace equitableQualityAndQuantityForRelevantPartiesOrCandidates : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (free ∧ airtimeOrSpace ∧ equitableQualityAndQuantityForRelevantPartiesOrCandidates)

/-- F-2, s. 107. -/
def notifyPublicityAgencyUse (verifiedHistoricalApplicability : Prop)
    (agentPlansToOrderExpensesThroughAgency notifiedDirectorGeneralInWriting : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (agentPlansToOrderExpensesThroughAgency → notifiedDirectorGeneralInWriting)

/-- F-2, s. 108. -/
def itemizedElectionExpenseInvoice (verifiedHistoricalApplicability : Prop)
    (itemizedVoucher : Prop) (amountCents : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (2500 ≤ amountCents → itemizedVoucher)

/-- F-2, s. 109. -/
def candidateElectionExpenseLimit (verifiedHistoricalApplicability : Prop)
    (byElection : Bool) (electors specialSupplementCents expensesCents : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (expensesCents ≤ electors * ((if byElection then 95 else 70) + specialSupplementCents))

/-- F-2, s. 110. -/
def candidateExpenseReimbursementEligibility (verifiedHistoricalApplicability : Prop)
    (elected previouslyElected qualifyingPartyAtLastElection electoralRecommendationEntitlement : Prop) (votes validVotes : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (elected ∨ previouslyElected ∨ qualifyingPartyAtLastElection ∨ electoralRecommendationEntitlement ∨ (0 < validVotes ∧ 20 * validVotes ≤ 100 * votes))

/-- F-2, s. 110.1. -/
def reimbursementSupportingDocuments (verifiedHistoricalApplicability : Prop)
    (prescribedStatement swornOrAffirmedSupport vouchers : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (prescribedStatement ∧ swornOrAffirmedSupport ∧ vouchers)

/-- F-2, s. 111. -/
def measureElectionElectorCount (verifiedHistoricalApplicability : Prop)
    (revised secondRevisionCount electors : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (electors = max revised secondRevisionCount)

/-- F-2, s. 112. -/
def candidateElectionExpenseReturn (verifiedHistoricalApplicability : Prop)
    (deliveredToAuthorizedLocation prescribedReturnAndSupportingDocuments : Prop) (daysAfterPoll : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (deliveredToAuthorizedLocation ∧ prescribedReturnAndSupportingDocuments ∧ daysAfterPoll ≤ 90)

/-- F-2, s. 112.1. -/
def publishCandidateExpenseSummary (verifiedHistoricalApplicability : Prop)
    (newspaperInDivision published : Prop) (daysAfterFilingDeadline : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (newspaperInDivision ∧ published ∧ daysAfterFilingDeadline ≤ 30)

/-- F-2, s. 112.2. -/
def localExpenseReturnCopies (verifiedHistoricalApplicability : Prop)
    (returningOfficerMadeCopies electorRequestsInspection documentsNotDestroyedOrReturned allowedInspectionAndCopies : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ ((electorRequestsInspection ∧ documentsNotDestroyedOrReturned → allowedInspectionAndCopies) ∧ returningOfficerMadeCopies)

/-- F-2, s. 113. -/
def partyElectionExpenseReturn (verifiedHistoricalApplicability : Prop)
    (recognizedParty filedPrescribedReturnWithDirectorGeneral : Prop) (daysAfterPoll : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (recognizedParty → filedPrescribedReturnWithDirectorGeneral ∧ daysAfterPoll ≤ 120)

/-- F-2, s. 113.1. -/
def expenseReturnElectionFundSource (verifiedHistoricalApplicability : Prop)
    (filedUnder112Or113 sourceOfSumsIndicated : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (filedUnder112Or113 → sourceOfSumsIndicated)

/-- F-2, s. 113.2. -/
def partyElectionFundResidualRemittance (verifiedHistoricalApplicability : Prop)
    (partyOrPartyCandidate filedReturn remittedRemainderToProperRepresentative : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (partyOrPartyCandidate → filedReturn → remittedRemainderToProperRepresentative)

/-- F-2, s. 113.3. -/
def independentAssetsPurposeRestriction (verifiedHistoricalApplicability : Prop)
    (assetsReceivedByAuthorizedIndependent politicalReligiousScientificOrCharitableUse : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (assetsReceivedByAuthorizedIndependent → politicalReligiousScientificOrCharitableUse)

/-- F-2, s. 114. -/
def lateExpenseReturnDisqualification (verifiedHistoricalApplicability : Prop)
    (returnAndStatementOutstanding judicialReliefInEffect : Prop) (daysAfterDeadline : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (returnAndStatementOutstanding ∧ ¬ judicialReliefInEffect ∧ 10 ≤ daysAfterDeadline)

/-- F-2, s. 115. -/
def expenseReturnCorrection (verifiedHistoricalApplicability : Prop)
    (inadvertentError judicialPermission directorGeneralPermission noContestation : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (inadvertentError ∧ (judicialPermission ∨ (directorGeneralPermission ∧ noContestation)))

/-- F-2, s. 116. -/
def timelyElectionClaimPaidOrContested (verifiedHistoricalApplicability : Prop)
    (timelyClaim paidBeforeFiling contestedAndListed : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (timelyClaim → paidBeforeFiling ∨ contestedAndListed)

/-- F-2, s. 116.1. -/
def contestedClaimPriority (verifiedHistoricalApplicability : Prop)
    (agentContested directorGeneralReferredToJudge heardAndDecidedByPreference : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (agentContested → directorGeneralReferredToJudge → heardAndDecidedByPreference)

/-- F-2, s. 117. -/
def electionExpenseMotionNotice (verifiedHistoricalApplicability : Prop)
    (properRecipientsNotified : Prop) (clearDays : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (properRecipientsNotified ∧ 3 ≤ clearDays)

/-- F-2, s. 118. -/
def lateReturnSittingFine (verifiedHistoricalApplicability : Prop)
    (violatedSection114 : Prop) (days fineCents : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (violatedSection114 ∧ fineCents = 50000 * days)

/-- F-2, s. 119. -/
def agentElectoralSpendingOffence (verifiedHistoricalApplicability : Prop)
    (officialAgent capExceeded falsifiedReturnsOrVouchers impermissiblePostReturnPayment : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (officialAgent ∧ (capExceeded ∨ falsifiedReturnsOrVouchers ∨ impermissiblePostReturnPayment))

/-- F-2, s. 119.1. -/
def offenceUnder119CorruptElectoralPractice (verifiedHistoricalApplicability : Prop)
    (offenceUnder119 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (offenceUnder119)

/-- F-2, s. 120. -/
def otherElectionSpendingOffenceFine (verifiedHistoricalApplicability : Prop)
    (chapterOffence offenceUnder119 : Prop) (fineDollars : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (chapterOffence ∧ ¬ offenceUnder119 ∧ 100 ≤ fineDollars ∧ fineDollars ≤ 1000)

/-- F-2, s. 121. -/
def historicalFinanceProsecutionLimitation (verifiedHistoricalApplicability : Prop)
    (directorGeneralOrDesignee requiredDocumentFiled disclosedOffence inYearAfterFiling : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (directorGeneralOrDesignee ∧ requiredDocumentFiled ∧ disclosedOffence ∧ inYearAfterFiling)

/-- F-2, s. 125. -/
def historicalDeclarationEnumeratedCharterSections (verifiedHistoricalApplicability : Prop)
    (sectionNumber : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (sectionNumber = 2 ∨ (7 ≤ sectionNumber ∧ sectionNumber ≤ 15))

end QuebecLaw.HistoricalPoliticalFinancing.Provisions099To146
