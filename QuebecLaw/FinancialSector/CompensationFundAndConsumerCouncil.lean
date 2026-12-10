import Std

namespace QuebecLaw.FinancialSector.CompensationFundAndConsumerCouncil

/-- Section 46. -/
def trusteeshipDuty (promotesFundObjectives : Prop) : Prop := promotesFundObjectives

/-- Section 47, limited to Titles Six and Seven of Book Four, with adaptations. -/
def civilCodeArticlesApplicableWithAdaptations : List Nat :=
  [1260, 1261, 1262, 1264, 1265, 1266, 1270, 1274, 1278, 1280, 1293, 1299,
    1306, 1307, 1308, 1313, 1316]

/-- Section 48. -/
def titleOrFundDocumentComplies (drawnUpInFundName : Prop) : Prop := drawnUpInFundName

/-- Section 49. -/
def fundReceiptsHandled
    (allCoveredSumsTransferredAsReceived monthlyReconciliationPrepared : Prop) : Prop :=
  allCoveredSumsTransferredAsReceived ∧ monthlyReconciliationPrepared

/-- Section 50. -/
def fundInvestmentComplies (conformsToSection38_6 : Prop) : Prop := conformsToSection38_6

/-- Section 51. -/
def expensesBorneByFund (fundAdministrationExpense : Prop) : Prop := fundAdministrationExpense

/-- Section 52. -/
def authorityActsAsTrusteeOnWithdrawal (withdrawsFromFund : Prop) : Prop := withdrawsFromFund

/-- Section 53. Supply calendar comparison for one month before year-end. -/
def nextYearBudgetTimely (boardDate : Option Nat) (preparedOn : Nat)
    (atLeastOneCalendarMonthBeforeYearEnd : Prop) : Prop :=
  match boardDate with
  | some date => preparedOn = date
  | none => atLeastOneCalendarMonthBeforeYearEnd

/-- Section 54, limited to performance of trustee functions. -/
def financialAdministrationSectionAppliesToTrustee (sectionNumber : Nat) : Prop :=
  sectionNumber = 89 ∨ sectionNumber = 90

/-- Section 55, limited to performance of trustee functions. -/
def publicAdministrationProvisionAppliesToTrustee
    (isChapterIII isSection78 relatesToHumanResources : Prop) : Prop :=
  isChapterIII ∨ (isSection78 ∧ relatesToHumanResources)

/-- Section 56. -/
def fundYearEnd : Nat × Nat := (3, 31)

/-- Section 57. -/
def fundFinancialReportingComplies (includedInAuthorityAnnualManagementReport : Prop) : Prop :=
  includedInAuthorityAnnualManagementReport

/-- Section 58. -/
def fundFinancialAuditComplies (auditedWithSection44BooksAndAccounts : Prop) : Prop :=
  auditedWithSection44BooksAndAccounts

/-- Section 58.0.1. -/
def fundOversightComplies (ceoAccountableToAssembly : Prop) : Prop := ceoAccountableToAssembly

/-- Section 58.0.2. -/
def compliantClaimLimits (eventLimitPrescribed wouldExcludeAVictim : Prop) : Prop :=
  eventLimitPrescribed → ¬ wouldExcludeAVictim

def maySummarilyDismissClaim (deemedFrivolous deemedClearlyUnfounded : Prop) : Prop :=
  deemedFrivolous ∨ deemedClearlyUnfounded

/-- Section 58.0.3. -/
def remedialContributionRequirement
    (shortfallCannotBeMadeUpWithinFiveYears contributionSetToRestoreSufficiencyWithinFiveYears :
      Prop) : Prop :=
  shortfallCannotBeMadeUpWithinFiveYears → contributionSetToRestoreSufficiencyWithinFiveYears

/-- Section 58.0.4. -/
def fundRegulationApprovalRequired (madeByAuthorityUnderChapter : Prop) : Prop :=
  madeByAuthorityUnderChapter

def governmentMayMakeFundRegulation (authorityFailedToActWithinPrescribedTime : Prop) : Prop :=
  authorityFailedToActWithinPrescribedTime

/-- Section 58.0.5. -/
def subrogationAmountWithinLimit (amountClaimed amountPaid : Nat) : Prop := amountClaimed ≤ amountPaid

def prescriptionSuspendedForFundClaim
    (qualifyingClaimFiled rightConcernsClaimedWrong noIrrevocableDecision
      beforeTwoYearCap : Prop) : Prop :=
  qualifyingClaimFiled ∧ rightConcernsClaimedWrong ∧ noIrrevocableDecision ∧ beforeTwoYearCap

/-- Section 58.1. -/
def consumerCouncilEstablishedWithinAuthority (establishedWithinAuthority : Prop) : Prop :=
  establishedWithinAuthority

/-- Section 58.2. -/
def validCouncilComposition (members : Nat)
    (boardAppointed afterCEOConsultation chairDesignatedByBoardFromMembers : Prop) : Prop :=
  5 ≤ members ∧ members ≤ 9 ∧ boardAppointed ∧ afterCEOConsultation ∧
    chairDesignatedByBoardFromMembers

def validCouncilTerm (years precedingConsecutiveReappointments : Nat)
    (reappointment : Prop) : Prop :=
  years ≤ 3 ∧ (reappointment → precedingConsecutiveReappointments < 2)

/-- Section 58.3. -/
def councilMidtermReplacementComplies
    (filledByBoard onCEORecommendation forRemainingTerm : Prop) : Prop :=
  filledByBoard ∧ onCEORecommendation ∧ forRemainingTerm

/-- Section 58.4. Calendar cadence is supplied separately from the annual count. -/
def councilMeetingCadenceComplies (meetingsInYear : Nat)
    (metAtLeastOnceEveryThreeMonths convenedAdditionalNecessaryMeetingsOnQualifyingRequest :
      Prop) : Prop :=
  meetingsInYear ≤ 12 ∧ metAtLeastOnceEveryThreeMonths ∧
    convenedAdditionalNecessaryMeetingsOnQualifyingRequest

/-- Section 58.5. -/
def councilCompensationComplies (memberRemunerated permittedByRegulation
    eligibleExpensesReimbursed : Prop) : Prop :=
  (memberRemunerated → permittedByRegulation) ∧ eligibleExpensesReimbursed

/-- Section 58.6. -/
inductive CouncilRegulationSubject where
  | selectionCriteria | governance | chairRoleAndResponsibilities
  | ethicsConductAndConfidentiality | authorityServicesAndEquipment

/-- Section 58.7. -/
def mayMakeCouncilRegulationAfterDraft (elapsedDaysAfterMinisterReceipt : Nat)
    (ministerRequiredChangesMade : Prop) : Prop :=
  30 ≤ elapsedDaysAfterMinisterReceipt ∧ ministerRequiredChangesMade

/-- Section 58.8. -/
def councilMissionSatisfied (presentsConsumersAndUsersViewsToAuthority : Prop) : Prop :=
  presentsConsumersAndUsersViewsToAuthority

/-- Section 58.9. -/
def councilMayCommentOnPublication (likelyAffectsConsumersOrUsers : Prop) : Prop :=
  likelyAffectsConsumersOrUsers

def councilMayAddressSubject (concernsConsumersOrUsers : Prop) : Prop := concernsConsumersOrUsers

/-- Section 58.10. -/
def councilDisclosureRequired (relatedToCouncilFunctions requested
    usedInDraftingAffectedPublication : Prop) : Prop :=
  relatedToCouncilFunctions ∧ requested ∧ usedInDraftingAffectedPublication

def prohibitsCouncilMemberUse (obtainedThroughCouncilDisclosure personalProfit thirdPartyProfit :
    Prop) : Prop :=
  obtainedThroughCouncilDisclosure ∧ (personalProfit ∨ thirdPartyProfit)

end QuebecLaw.FinancialSector.CompensationFundAndConsumerCouncil
