import Std

namespace QuebecLaw.HistoricalMunicipalElections.Provisions145To191

/-- E-2.1, s. 93. -/
def legacyElectoralFundSeparateAccount (verifiedHistoricalApplicability : Prop)
    (heldByExistingPartyOrAgentAtChapterApplication transferredToOfficialRepresentative depositedSeparately : Prop) (daysAfterApplication : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (heldByExistingPartyOrAgentAtChapterApplication → transferredToOfficialRepresentative ∧ depositedSeparately ∧ daysAfterApplication ≤ 90)

/-- E-2.1, s. 94. -/
def historicalElectionExpenseScope (verifiedHistoricalApplicability : Prop)
    (withinElectionPeriod servesListedElectoralPurpose : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (withinElectionPeriod ∧ servesListedElectoralPurpose)

/-- E-2.1, s. 95. -/
def partyOfficialAgent (verifiedHistoricalApplicability : Prop)
    (representativeActs leaderDesignatedAnotherInWriting designatedPersonActs : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ ((representativeActs ∧ ¬ leaderDesignatedAnotherInWriting) ∨ (leaderDesignatedAnotherInWriting ∧ designatedPersonActs))

/-- E-2.1, s. 95.1. -/
def deputyElectionExpenseAuthorization (verifiedHistoricalApplicability : Prop)
    (leaderApproved deputyAppointed : Prop) (expenseCents deedLimitCents : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (leaderApproved ∧ deputyAppointed ∧ expenseCents ≤ deedLimitCents)

/-- E-2.1, s. 96. -/
def unauthorizedIndependentAgentDesignation (verifiedHistoricalApplicability : Prop)
    (unauthorizedIndependent filedWrittenDesignationWithNomination : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (unauthorizedIndependent → filedWrittenDesignationWithNomination)

/-- E-2.1, s. 96.1. -/
def authorizedIndependentOfficialAgent (verifiedHistoricalApplicability : Prop)
    (officialRepresentativeOfAuthorizedIndependent : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (officialRepresentativeOfAuthorizedIndependent)

/-- E-2.1, s. 97. -/
def officialAgentMinimumEligibility (verifiedHistoricalApplicability : Prop)
    (municipalElector candidateOfficerOfficerEmployeeOrMunicipalEmployee : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (municipalElector ∧ ¬ candidateOfficerOfficerEmployeeOrMunicipalEmployee)

/-- E-2.1, s. 97.1. -/
def electionExpensesPaidFromFund (verifiedHistoricalApplicability : Prop)
    (officialAgentOrDeputy paysElectionExpense outOfElectionFund : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (officialAgentOrDeputy → paysElectionExpense → outOfElectionFund)

/-- E-2.1, s. 97.2. -/
def electionFundPermissibleSources (verifiedHistoricalApplicability : Prop)
    (fundsHeldUnderDivisionOne authorizedPartyOrIndependent : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (fundsHeldUnderDivisionOne ∧ authorizedPartyOrIndependent)

/-- E-2.1, s. 98. -/
def electionPeriodExpenseAuthorization (verifiedHistoricalApplicability : Prop)
    (duringElectionPeriod incursOrAuthorizesExpense officialAgentOrDeputyOfAuthorizedCandidateOrParty : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (duringElectionPeriod → incursOrAuthorizesExpense → officialAgentOrDeputyOfAuthorizedCandidateOrParty)

/-- E-2.1, s. 99. -/
def printedElectionAdvertisementAttribution (verifiedHistoricalApplicability : Prop)
    (coveredPrintedMaterial printerNameAndAddress responsiblePersonNameAndAddress : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredPrintedMaterial → printerNameAndAddress ∧ responsiblePersonNameAndAddress)

/-- E-2.1, s. 100. -/
def advanceNoticeOfPublicityAgency (verifiedHistoricalApplicability : Prop)
    (usesAgencyToOrderElectionExpenses treasurerNotifiedInWriting : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (usesAgencyToOrderElectionExpenses → treasurerNotifiedInWriting)

/-- E-2.1, s. 101. -/
def itemizedElectionInvoice (verifiedHistoricalApplicability : Prop)
    (itemizedInvoice : Prop) (amountCents : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (3500 ≤ amountCents → itemizedInvoice)

/-- E-2.1, s. 102. -/
def mayorElectionExpenseCeiling (verifiedHistoricalApplicability : Prop)
    (electors expenseCents : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (expenseCents ≤ 450000 + 35 * (min electors 20000 - 1000) + 60 * (min electors 100000 - 20000) + 45 * (electors - 100000))

/-- E-2.1, s. 103. -/
def independentExpenseReimbursementEligibility (verifiedHistoricalApplicability : Prop)
    (elected : Prop) (votes validVotes paymentCents electionDebtCents : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ ( (elected ∨ (0 < validVotes ∧ 20 * validVotes ≤ 100 * votes)) ∧ paymentCents ≤ electionDebtCents)

/-- E-2.1, s. 103.1. -/
def electionExpenseReimbursementDocuments (verifiedHistoricalApplicability : Prop)
    (prescribedStatement oathOrAffirmation vouchers returnDeliveredOrJudiciallyExcused : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (prescribedStatement ∧ oathOrAffirmation ∧ vouchers ∧ returnDeliveredOrJudiciallyExcused)

/-- E-2.1, s. 104. -/
def electionExpenseReturnDeadline (verifiedHistoricalApplicability : Prop)
    (deliveredOrLeftAtTreasurerDomicile prescribedFormWithSupportingDocuments : Prop) (daysAfterPolling : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (deliveredOrLeftAtTreasurerDomicile ∧ prescribedFormWithSupportingDocuments ∧ daysAfterPolling ≤ 90)

/-- E-2.1, s. 104.1. -/
def treasurerPublishesExpenseReturnSummary (verifiedHistoricalApplicability : Prop)
    (publishedInMunicipalNewspaper : Prop) (daysAfterFilingPeriodExpiry : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (publishedInMunicipalNewspaper ∧ daysAfterFilingPeriodExpiry ≤ 30)

/-- E-2.1, s. 104.2. -/
def electionReturnDisclosesFundingSource (verifiedHistoricalApplicability : Prop)
    (reportsExpenses identifiesSourcesPaidIntoElectionFund : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (reportsExpenses ∧ identifiesSourcesPaidIntoElectionFund)

/-- E-2.1, s. 104.3. -/
def partyElectionFundRemnant (verifiedHistoricalApplicability : Prop)
    (partyReturnFiled remainderRemittedToOfficialRepresentative : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (partyReturnFiled → remainderRemittedToOfficialRepresentative)

/-- E-2.1, s. 104.4. -/
def independentElectionRemnantPurpose (verifiedHistoricalApplicability : Prop)
    (receivedFundsOrGoods usedForListedPurpose : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (receivedFundsOrGoods → usedForListedPurpose)

/-- E-2.1, s. 105. -/
def lateExpenseReturnDisqualificationDefault (verifiedHistoricalApplicability : Prop)
    (returnAndStatementOutstanding judicialReliefInEffect : Prop) (daysSinceFilingDeadline : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (returnAndStatementOutstanding ∧ ¬ judicialReliefInEffect ∧ 10 ≤ daysSinceFilingDeadline)

/-- E-2.1, s. 106. -/
def correctExpenseReturnError (verifiedHistoricalApplicability : Prop)
    (inadvertentError judgePermits treasurerPermits uncontested : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (inadvertentError ∧ (judgePermits ∨ (treasurerPermits ∧ uncontested)))

/-- E-2.1, s. 107. -/
def payTimelyExpenseClaimsBeforeFiling (verifiedHistoricalApplicability : Prop)
    (timelyClaim settledBeforeFiling contestedAndDisclosed : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (timelyClaim → settledBeforeFiling ∨ contestedAndDisclosed)

/-- E-2.1, s. 107.1. -/
def priorityExpenseClaimReferral (verifiedHistoricalApplicability : Prop)
    (officialAgentContestsClaim directorGeneralRefersToJudge priorityHearingAndDecision : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (officialAgentContestsClaim ∧ directorGeneralRefersToJudge ∧ priorityHearingAndDecision)

/-- E-2.1, s. 108. -/
def expenseMotionJudge (verifiedHistoricalApplicability : Prop)
    (judgeWhoWouldHearRecount : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (judgeWhoWouldHearRecount)

/-- E-2.1, s. 109. -/
def sitOrVoteWhileDisqualified (verifiedHistoricalApplicability : Prop)
    (sitsOrVotesContraryTo105 : Prop) (days fineCents : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (sitsOrVotesContraryTo105 ∧ fineCents = 50000 * days)

/-- E-2.1, s. 110. -/
def officialAgentElectionExpenseOffence (verifiedHistoricalApplicability : Prop)
    (officialAgent exceedsCap falseReturnOrVouchers improperlyPaysAfterReturn : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (officialAgent ∧ (exceedsCap ∨ falseReturnOrVouchers ∨ improperlyPaysAfterReturn))

/-- E-2.1, s. 110.1. -/
def expenseOffenceCorruptPractice (verifiedHistoricalApplicability : Prop)
    (offenceUnder110 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (offenceUnder110)

/-- E-2.1, s. 111. -/
def otherDivisionOffenceFine (verifiedHistoricalApplicability : Prop)
    (divisionOffence offenceUnder110 : Prop) (fineCents : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (divisionOffence ∧ ¬ offenceUnder110 ∧ 10000 ≤ fineCents ∧ fineCents ≤ 100000)

/-- E-2.1, s. 111.1. -/
def documentDisclosedOffenceProceeding (verifiedHistoricalApplicability : Prop)
    (requiredDocumentFiled disclosedOffence withinOneYearAfterFiling : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (requiredDocumentFiled ∧ disclosedOffence ∧ withinOneYearAfterFiling)

/-- E-2.1, s. 112. -/
def divisionProsecutionAuthority (verifiedHistoricalApplicability : Prop)
    (byDirectorGeneral authorizedByDirectorGeneral : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (byDirectorGeneral ∨ authorizedByDirectorGeneral)

/-- E-2.1, s. 113. -/
def prescribeExpenseForms (verifiedHistoricalApplicability : Prop)
    (directorGeneral formsFor103And104 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (directorGeneral ∧ formsFor103And104)

/-- E-2.1, s. 114. -/
def directorGeneralAuthorityOverTreasurer (verifiedHistoricalApplicability : Prop)
    (carryingOutChapter treasurerSubjectToDirectorGeneral : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (carryingOutChapter → treasurerSubjectToDirectorGeneral)

/-- E-2.1, s. 115. -/
def treasurerAssistance (verifiedHistoricalApplicability : Prop)
    (neededForChapterDuties directorGeneralProvides : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (neededForChapterDuties → directorGeneralProvides)

/-- E-2.1, s. 116. -/
def appealTreasurerDecision (verifiedHistoricalApplicability : Prop)
    (chapterDecision servedDirectorGeneral servedTreasurer : Prop) (daysAfterDecision : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (chapterDecision ∧ servedDirectorGeneral ∧ servedTreasurer ∧ daysAfterDecision ≤ 15)

/-- E-2.1, s. 117. -/
def compatibleMunicipalRulesContinue (verifiedHistoricalApplicability : Prop)
    (ruleConcernsApplicableChapterOrDivision consistent : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (ruleConcernsApplicableChapterOrDivision ∧ consistent)

/-- E-2.1, s. 118. -/
def politicalObjectRestrictionException (verifiedHistoricalApplicability : Prop)
    (chapterVIIApplies coveredRestriction onPollingDay nearPollingPlaceDuringCoveredPeriod : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (chapterVIIApplies ∧ coveredRestriction ∧ (onPollingDay ∨ nearPollingPlaceDuringCoveredPeriod))

/-- E-2.1, s. 118.1. -/
def mergerAnnexationInstrumentPriority (verifiedHistoricalApplicability : Prop)
    (ordersMergerOrAnnexation matterUnderChapterTwoOrThree inconsistent : Prop) (effectiveDate : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (ordersMergerOrAnnexation ∧ matterUnderChapterTwoOrThree ∧ inconsistent ∧ 19800618 < effectiveDate)

/-- E-2.1, s. 120. -/
def completeMunicipalAnnexationPopulation (verifiedHistoricalApplicability : Prop)
    (affectedMunicipalPopulations : List Nat) (population : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (population = affectedMunicipalPopulations.sum)

/-- E-2.1, s. 121. -/
def municipalElection1980Scope (verifiedHistoricalApplicability : Prop)
    (populationOnJune18_1980 : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (20000 ≤ populationOnJune18_1980)

/-- E-2.1, s. 121.1. -/
def municipalElection1981Scope (verifiedHistoricalApplicability : Prop)
    (section121Municipality compliesWith14 bylawInForceBeforeSeptember1_1980 : Prop) (populationOnJune18_1980 : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (section121Municipality ∨ (1000 ≤ populationOnJune18_1980 ∧ populationOnJune18_1980 < 20000 ∧ compliesWith14 ∧ bylawInForceBeforeSeptember1_1980))

/-- E-2.1, s. 122. -/
def electoralActivityReportDeadline (verifiedHistoricalApplicability : Prop)
    (reportGivenBySeptember30 tabled : Prop) (daysAfterApplicableTablingTrigger : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (reportGivenBySeptember30 ∧ tabled ∧ daysAfterApplicableTablingTrigger ≤ 30)

/-- E-2.1, s. 122.1. -/
def ministerialAdministrationScope (verifiedHistoricalApplicability : Prop)
    (powerOrDutyOfChiefElectoralOfficerOrRepresentationCommission : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (¬ powerOrDutyOfChiefElectoralOfficerOrRepresentationCommission)

end QuebecLaw.HistoricalMunicipalElections.Provisions145To191
