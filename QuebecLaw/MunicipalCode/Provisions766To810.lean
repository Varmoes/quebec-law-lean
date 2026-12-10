namespace QuebecLaw.MunicipalCode.Provisions766To810

/-- C-27.1, s. 614.6. -/
def ReserveInvestment614_6 (allocatedUnder614_1 compliesWithCitiesAndTownsAct99 : Prop) : Prop :=
  allocatedUnder614_1 ∧ compliesWithCitiesAndTownsAct99

/-- C-27.1, s. 614.7. -/
def WorkingFundAmount614_7
    (retainedUnchangedSolelyBecauseAppropriationsFell : Prop) (fundCents budgetAppropriationsCents : Nat) : Prop :=
  5 * fundCents ≤ budgetAppropriationsCents ∨ retainedUnchangedSolelyBecauseAppropriationsFell

/-- C-27.1, s. 614.8. -/
def KnowingImproperFundAuthorization614_8
    (directorKnowinglyAuthorizes excessCapital improperInvestment improperUseOnAbolition : Prop) : Prop :=
  directorKnowinglyAuthorizes ∧ (excessCapital ∨ improperInvestment ∨ improperUseOnAbolition)

inductive WorkingFundLoanPurpose where
  | pendingRevenue
  | departureIncentive
  | capitalExpenditure

def WorkingFundLoanMaximum614_9 : WorkingFundLoanPurpose → Nat
  | .pendingRevenue => 1
  | .departureIncentive => 5
  | .capitalExpenditure => 10

/-- C-27.1, s. 614.9. -/
def WorkingFundBorrowing614_9 (resolutionSpecifiesTerm : Prop)
    (purpose : WorkingFundLoanPurpose) (requestedYears : Nat) : Prop :=
  resolutionSpecifiesTerm ∧ requestedYears ≤ WorkingFundLoanMaximum614_9 purpose

/-- C-27.1, s. 614.10. -/
def AnnualRepaymentProvision614_10
    (allocationFromGeneralFund : Prop) (allocatedCents dueCents : Nat) : Prop :=
  allocationFromGeneralFund ∧ dueCents ≤ allocatedCents

/-- C-27.1, s. 614.11. -/
def CapitalLoanShares614_11
    (capitalExpenseBenefitsOnlySomeMunicipalities bylawSpecifiesLoanAndExpense beneficiarySharesRequired : Prop) (termYears : Nat) : Prop :=
  capitalExpenseBenefitsOnlySomeMunicipalities ∧
    bylawSpecifiesLoanAndExpense ∧ beneficiarySharesRequired ∧ termYears ≤ 10

/-- C-27.1, s. 614.12. -/
def LoanShare614_12
    (capitalAllocationMethodFollowed providesLoanRepayment : Prop) (compensatoryCents equivalentMarketInterestCents : Nat) : Prop :=
  capitalAllocationMethodFollowed ∧
    providesLoanRepayment ∧ compensatoryCents = equivalentMarketInterestCents

/-- C-27.1, s. 614.13. -/
def CapitalLoanMunicipalApproval614_13
    (expressApproval authenticatedCopyReceived secondRegularSittingReached noDecisionBySecondRegularSitting : Prop) : Prop :=
  expressApproval ∨ (authenticatedCopyReceived ∧
    secondRegularSittingReached ∧ noDecisionBySecondRegularSitting)

/-- C-27.1, s. 614.14. -/
def WorkingFundRatepayerRequest614_14
    (concernedRatepayer sentToMinister : Prop) (daysAfterPublication : Nat) : Prop :=
  concernedRatepayer ∧ sentToMinister ∧ daysAfterPublication ≤ 30

/-- C-27.1, s. 614.15. -/
def VoterApprovalNotice614_15
    (boardInformed approvalRequired eachBenefitingMunicipalityInformed : Prop) : Prop :=
  boardInformed ∧ (approvalRequired → eachBenefitingMunicipalityInformed)

/-- C-27.1, s. 615. -/
def ContributionInstalments615 (bylawApprovedByEveryMunicipalityWithinJurisdiction
    matchesBoardBylawMannerAndTiming : Prop) : Prop :=
  bylawApprovedByEveryMunicipalityWithinJurisdiction ∧ matchesBoardBylawMannerAndTiming

/-- C-27.1, s. 616. -/
def ContributionSource616 (unallocatedGeneralFunds qualifyingPartialTerritoryTax borrowedFunds :
    Prop) : Prop :=
  unallocatedGeneralFunds ∨ qualifyingPartialTerritoryTax ∨ borrowedFunds

/-- C-27.1, s. 617. -/
def BoardWindingDown617 (agreementTerminated boardNotYetDissolved : Prop) : Prop :=
  agreementTerminated ∧ boardNotYetDissolved

/-- C-27.1, s. 617.1. -/
def BoardTariff617_1
    (tariffAuthorizedByBylaw fixedAmountForUseOrBenefit governmentRegulationAllows : Prop) : Prop :=
  tariffAuthorizedByBylaw ∧ fixedAmountForUseOrBenefit ∧ governmentRegulationAllows

/-- C-27.1, s. 618. -/
def DissolutionApplication618
    (noRenewalOrNewMaintenanceAgreementWithinThreeMonths appliedWithinNextThreeMonths : Prop) (noticeDaysBeforeApplication : Nat) : Prop :=
  noRenewalOrNewMaintenanceAgreementWithinThreeMonths ∧
    appliedWithinNextThreeMonths ∧ 30 ≤ noticeDaysBeforeApplication

/-- C-27.1, s. 619. -/
def BoardDeemedMunicipality619
    (isManagementBoard forCivilCodePresumedSoundInvestments : Prop) : Prop :=
  isManagementBoard ∧ forCivilCodePresumedSoundInvestments

/-- C-27.1, s. 620. -/
def ReportsByApril15620
    (section105_2Report sentByApril15 sentToEveryMunicipalityInJurisdiction : Prop) : Prop :=
  section105_2Report ∧ sentByApril15 ∧ sentToEveryMunicipalityInJurisdiction

/-- C-27.1, s. 620.1. -/
def TransportBoardCapitalProgram620_1
    (boardUnder535_6Or538 approvedByAllMunicipalities certifiedCopiesOfProgramAndResolutionsSentToTransportMinister byOctober31BeforeFirstFiscalYear : Prop) : Prop :=
  boardUnder535_6Or538 ∧
    approvedByAllMunicipalities ∧ certifiedCopiesOfProgramAndResolutionsSentToTransportMinister ∧ byOctober31BeforeFirstFiscalYear

/-- C-27.1, s. 621. -/
def BoardMunicipalityAgreement621
    (boardMunicipalityServiceOrDelegationAgreement : Prop) (term remainingBoardAgreement : Nat) : Prop :=
  boardMunicipalityServiceOrDelegationAgreement ∧ term ≤ remainingBoardAgreement

/-- C-27.1, s. 621.1. -/
def BoardToBoardAgreement621_1
    (servicesOrAuthorizedDelegation : Prop) (term firstBoardRemainingTerm secondBoardRemainingTerm : Nat) : Prop :=
  servicesOrAuthorizedDelegation ∧ term ≤ firstBoardRemainingTerm ∧ term ≤ secondBoardRemainingTerm

/-- C-27.1, s. 622. -/
def ConciliatorAppointment622
    (agreementImplementationDispute applicationByMunicipality appropriateNoticeGiven : Prop) : Prop :=
  agreementImplementationDispute ∧ applicationByMunicipality ∧ appropriateNoticeGiven

/-- C-27.1, s. 623. -/
def ArbitrationAward623
    (conciliationFailed applicationAndNotice partiesAndBoardHeard conciliatorReportExamined equitableAward : Prop) : Prop :=
  conciliationFailed ∧
    applicationAndNotice ∧ partiesAndBoardHeard ∧ conciliatorReportExamined ∧ equitableAward

/-- C-27.1, s. 624. -/
def MunicipalityJoins624
    (agreementAllowsJoining councilResolution allRequiredApprovals : Prop) : Prop :=
  agreementAllowsJoining ∧ councilResolution ∧ allRequiredApprovals

/-- C-27.1, s. 624.1. -/
def RenewalMediation624_1
    (disagreementAboutRenewalOfCoveredAgreement ministerRefersToCommission : Prop) : Prop :=
  disagreementAboutRenewalOfCoveredAgreement ∧ ministerRefersToCommission

/-- C-27.1, s. 624.2. -/
def MediationCopies624_2 (reportSentToMinister agreementReached agreementCopySent : Prop) : Prop :=
  reportSentToMinister ∧ (agreementReached → agreementCopySent)

/-- C-27.1, s. 624.3. -/
def EssentialServiceRenewal624_3
    (mediationEndedWithoutAgreement ministerBelievesEssentialServiceJeopardized renewedByOrder : Prop) : Prop :=
  mediationEndedWithoutAgreement ∧ ministerBelievesEssentialServiceJeopardized ∧ renewedByOrder

/-- C-27.1, s. 624.4. -/
def MandateExcluded624_4 (mandateUnderC65_01Section14Or17 : Prop) : Prop :=
  mandateUnderC65_01Section14Or17

/-- C-27.1, s. 626. -/
def MunicipalTwinning626 (localMunicipality bylawAuthorizesAgreementForTwinning : Prop) : Prop :=
  localMunicipality ∧ bylawAuthorizesAgreementForTwinning

end QuebecLaw.MunicipalCode.Provisions766To810
