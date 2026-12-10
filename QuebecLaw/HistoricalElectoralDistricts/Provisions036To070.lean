namespace QuebecLaw.HistoricalElectoralDistricts.Provisions036To070

/-- The governing text and historical circumstances must be independently verified. -/
structure HistoricalApplicability where
  verified : Prop

/-- R-24.1, s. 28. -/
def preliminaryReportCommittee (scope : HistoricalApplicability)
    (submittedToAssemblyCommittee allMembersMayParticipate : Prop) : Prop :=
  scope.verified ∧ (submittedToAssemblyCommittee ∧ allMembersMayParticipate)

/-- R-24.1, s. 29. -/
def preliminaryReportAssistance (scope : HistoricalApplicability)
    (committeeExaminesPreliminaryReport providedRequiredDocumentsAndInformation commissionAvailableToAssist : Prop) : Prop :=
  scope.verified ∧ (committeeExaminesPreliminaryReport → providedRequiredDocumentsAndInformation ∧ commissionAvailableToAssist)

/-- R-24.1, s. 30. -/
def regionalPublicHearings (scope : HistoricalApplicability)
    (priorNotice publicHearingsHeldInVariousRegions representationsExamined : Prop) : Prop :=
  scope.verified ∧ (priorNotice ∧ publicHearingsHeldInVariousRegions ∧ representationsExamined)

/-- R-24.1, s. 31. -/
def boundaryReportAndDebate (scope : HistoricalApplicability)
    (representationsConsidered boundaryReportTabled beforeAppropriateForum consecutiveIfTwoSittings onlyAdjournmentMotions allMembersMayParticipateInCommittee : Prop) (assemblyInSession : Bool) (daysAfterTabling minutes sittings : Nat) : Prop :=
  scope.verified ∧ (representationsConsidered ∧ boundaryReportTabled ∧ beforeAppropriateForum ∧ (if assemblyInSession then daysAfterTabling ≤ 5 else daysAfterTabling ≤ 10) ∧ minutes ≤ 300 ∧ (sittings = 1 ∨ (sittings = 2 ∧ consecutiveIfTwoSittings)) ∧ onlyAdjournmentMotions ∧ (¬ assemblyInSession → allMembersMayParticipateInCommittee))

/-- R-24.1, s. 32. -/
def boundariesNamedAndPublished (scope : HistoricalApplicability)
    (boundariesEstablished namesAssigned gazetteListShowsNamesAndBoundaries : Prop) (daysAfterDebate : Nat) : Prop :=
  scope.verified ∧ (boundariesEstablished ∧ namesAssigned ∧ daysAfterDebate ≤ 10 ∧ gazetteListShowsNamesAndBoundaries)

/-- R-24.1, s. 33. -/
def publishedBoundaryConclusiveProof (scope : HistoricalApplicability)
    (gazetteListPublished : Prop) : Prop :=
  scope.verified ∧ (gazetteListPublished)

/-- R-24.1, s. 33.1. -/
def divisionMapPrinting (scope : HistoricalApplicability)
    (gazetteListPublished mapPrintArranged : Prop) : Prop :=
  scope.verified ∧ (gazetteListPublished → mapPrintArranged)

/-- R-24.1, s. 34. -/
def publishedDivisionListInForce (scope : HistoricalApplicability)
    (gazetteListPublished dissolutionOccurred dissolutionBeforeThreeMonthExpiry : Prop) : Prop :=
  scope.verified ∧ (gazetteListPublished ∧ dissolutionOccurred ∧ ¬ dissolutionBeforeThreeMonthExpiry)

/-- R-24.1, s. 35. -/
def returningOfficerAssignment (scope : HistoricalApplicability)
    (gazetteListPublished allIncumbentsAssigned officersAppointedToUnassignedDivisions : Prop) : Prop :=
  scope.verified ∧ (gazetteListPublished → allIncumbentsAssigned ∧ officersAppointedToUnassignedDivisions)

/-- R-24.1, s. 36. -/
def precinctBoundaryDeadline (scope : HistoricalApplicability)
    (gazetteListPublished boundariesSetWithinThreeMonths byChiefAndReturningOfficers conformsToE32 basedOnNewDivisions : Prop) : Prop :=
  scope.verified ∧ (gazetteListPublished → boundariesSetWithinThreeMonths ∧ byChiefAndReturningOfficers ∧ conformsToE32 ∧ basedOnNewDivisions)

/-- R-24.1, s. 37. -/
def annualEnumerationAfterRedivision (scope : HistoricalApplicability)
    (gazetteListPublished usesNewBoundaries ordinaryEnumerationBeforeThreeMonthExpiry ordinaryPeriodUsed withinSixMonthsAfterOrdinaryPeriod : Prop) : Prop :=
  scope.verified ∧ (gazetteListPublished → usesNewBoundaries ∧ (ordinaryEnumerationBeforeThreeMonthExpiry → ¬ ordinaryPeriodUsed ∧ withinSixMonthsAfterOrdinaryPeriod))

/-- R-24.1, s. 38. -/
def generalElectionEnumerationAndPolling (scope : HistoricalApplicability)
    (generalElectionOrderAfterThreeMonths beforeNewBoundaryEnumeration annualEnumerationSubstituted electionPeriodEnumerationHeld : Prop) (orderInWeekBeforeAnnualEnumeration orderIssuedMondayThroughWednesday nominalMondayIsHoliday : Bool) (mondayOrdinal daysAfterNominalMonday : Nat) : Prop :=
  scope.verified ∧ (generalElectionOrderAfterThreeMonths ∧ beforeNewBoundaryEnumeration ∧ (if orderInWeekBeforeAnnualEnumeration then annualEnumerationSubstituted else electionPeriodEnumerationHeld) ∧ mondayOrdinal = (if orderInWeekBeforeAnnualEnumeration then 6 else if orderIssuedMondayThroughWednesday then 7 else 8) ∧ daysAfterNominalMonday = (if nominalMondayIsHoliday then 1 else 0))

/-- R-24.1, s. 39. -/
def officialNewDivisionList (scope : HistoricalApplicability)
    (generalElectionOrderedMoreThanThreeMonthsAfterPublication preparedByNewDivisionEnumeration preparedUnderSection392Redistribution : Prop) : Prop :=
  scope.verified ∧ (generalElectionOrderedMoreThanThreeMonthsAfterPublication ∧ (preparedByNewDivisionEnumeration ∨ preparedUnderSection392Redistribution))

/-- R-24.1, s. 39.1. -/
def publishedListByElectionBoundaries (scope : HistoricalApplicability)
    (byElectionOrderAfterGazettePublication boundariesCurrentlyInForceUsed : Prop) : Prop :=
  scope.verified ∧ (byElectionOrderAfterGazettePublication → boundariesCurrentlyInForceUsed)

/-- R-24.1, s. 39.2. -/
def byElectionTerritorialEnumerationExcluded (scope : HistoricalApplicability)
    (byElectionOrderAfterGazettePublication annualEnumerationEntirelyDuringElectionPeriod : Prop) : Prop :=
  scope.verified ∧ (byElectionOrderAfterGazettePublication ∧ annualEnumerationEntirelyDuringElectionPeriod)

/-- R-24.1, s. 39.3. -/
def commissionExpensesRevenueFund (scope : HistoricalApplicability)
    (administrationOfAct commissionMandateFromAssembly : Prop) : Prop :=
  scope.verified ∧ (administrationOfAct ∨ commissionMandateFromAssembly)

/-- R-24.1, s. 39.4. -/
def annualReportsAndTabling (scope : HistoricalApplicability)
    (reportForPriorFiscalYear includedFinancialReport deliveredToPresidentBySeptember30 appropriateTablingTriggerReached : Prop) (daysFromTablingTrigger : Nat) : Prop :=
  scope.verified ∧ (reportForPriorFiscalYear ∧ includedFinancialReport ∧ deliveredToPresidentBySeptember30 ∧ appropriateTablingTriggerReached ∧ daysFromTablingTrigger ≤ 15)

/-- R-24.1, s. 39.5. -/
def budgetAndSupplement (scope : HistoricalApplicability)
    (budgetSentToPresidentBeforeApril1 anticipatedOverrunOutsideSection398 supplementaryBudgetSentToPresident : Prop) : Prop :=
  scope.verified ∧ (budgetSentToPresidentBeforeApril1 ∧ (anticipatedOverrunOutsideSection398 → supplementaryBudgetSentToPresident))

/-- R-24.1, s. 39.6. -/
def budgetCommitteeExamination (scope : HistoricalApplicability)
    (applicableBudgetOrSupplement referredToParliamentaryCommittee chairAvailable : Prop) : Prop :=
  scope.verified ∧ (applicableBudgetOrSupplement → referredToParliamentaryCommittee ∧ chairAvailable)

/-- R-24.1, s. 39.7. -/
def preliminaryFinancialReport (scope : HistoricalApplicability)
    (providedToCommittee reportForPriorFiscalYear : Prop) : Prop :=
  scope.verified ∧ (providedToCommittee ∧ reportForPriorFiscalYear)

/-- R-24.1, s. 39.8. -/
def additionalMandateExpenseExamination (scope : HistoricalApplicability)
    (assemblyEntrustedMandate expensesCouldNotBeCoveredByPriorBudget : Prop) : Prop :=
  scope.verified ∧ (assemblyEntrustedMandate ∧ expensesCouldNotBeCoveredByPriorBudget)

/-- R-24.1, s. 39.9. -/
def budgetApprovalAndTabling (scope : HistoricalApplicability)
    (committeeApproved budgetReportTabledInAssembly : Prop) : Prop :=
  scope.verified ∧ (committeeApproved ∧ budgetReportTabledInAssembly)

/-- R-24.1, s. 39.10. -/
def tablingReplacesBudgetApproval (scope : HistoricalApplicability)
    (boundaryProcedure25Through32Underway budgetTabledInAssembly : Prop) : Prop :=
  scope.verified ∧ (boundaryProcedure25Through32Underway ∧ budgetTabledInAssembly)

/-- R-24.1, s. 39.11. -/
def boundaryExpenseReport (scope : HistoricalApplicability)
    (gazetteListPublished reportSentToPresidentWithinThreeMonths includesAllBoundaryExpenses : Prop) : Prop :=
  scope.verified ∧ (gazetteListPublished → reportSentToPresidentWithinThreeMonths ∧ includesAllBoundaryExpenses)

/-- R-24.1, s. 41. -/
def extraordinaryReliefBar (scope : HistoricalApplicability)
    (againstCommissionOrMember inPerformanceOfDuties extraordinaryOrProvisionalCivilRemedy : Prop) : Prop :=
  scope.verified ∧ (againstCommissionOrMember ∧ inPerformanceOfDuties ∧ extraordinaryOrProvisionalCivilRemedy)

/-- R-24.1, s. 33. Public dissemination remains an independent duty. -/
def divisionBoundaryDissemination (scope : HistoricalApplicability)
    (necessaryPublicStepsTaken changesEspeciallyDisseminated : Prop) : Prop :=
  scope.verified ∧ necessaryPublicStepsTaken ∧ changesEspeciallyDisseminated

/-- R-24.1, s. 39.2. Discretionary enumeration after a qualifying by-election. -/
def postByElectionEnumerationAllowed (scope : HistoricalApplicability)
    (territorialExclusionApplies electionConcluded circumstancesPermit : Prop) : Prop :=
  scope.verified ∧ territorialExclusionApplies ∧ electionConcluded ∧ circumstancesPermit

/-- R-24.1, s. 39.2. The vote share uses positive valid votes from the last
    general election. The seats must be won under that party's banner. -/
def partyConsentRequired (authorizedParty : Prop) (seats partyValidVotes totalValidVotes : Nat) :
    Prop :=
  authorizedParty ∧
    (12 ≤ seats ∨ (0 < totalValidVotes ∧ partyValidVotes ≤ totalValidVotes ∧
      totalValidVotes ≤ 5 * partyValidVotes))

/-- R-24.1, s. 39.2. The officer's preference and consent from each qualifying
    party permit subdivision redistribution of electors from the list in force. -/
def byElectionRedistributionAllowed {Party : Type} (scope : HistoricalApplicability)
    (territorialExclusionApplies officerConsidersPreferable currentListAndSection36Used : Prop)
    (partyQualifies consents : Party → Prop) : Prop :=
  scope.verified ∧ territorialExclusionApplies ∧ officerConsidersPreferable ∧
    currentListAndSection36Used ∧ ∀ party, partyQualifies party → consents party

/-- R-24.1, s. 41. Historical subject-matter jurisdiction bar. -/
def superiorCourtJurisdictionBar (scope : HistoricalApplicability)
    (arisesFromApplicationOfAct : Prop) : Prop :=
  scope.verified ∧ arisesFromApplicationOfAct

/-- R-24.1, s. 41. A Court of Appeal judge may summarily annul contrary relief on motion. -/
def summaryAnnulmentAllowed (scope : HistoricalApplicability)
    (courtOfAppealJudge motionMade writOrderOrInjunctionContraryToSection : Prop) : Prop :=
  scope.verified ∧ courtOfAppealJudge ∧ motionMade ∧ writOrderOrInjunctionContraryToSection

end QuebecLaw.HistoricalElectoralDistricts.Provisions036To070
