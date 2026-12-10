namespace QuebecLaw.CitiesAndTowns.Provisions841To875

-- Sections 468.32.1–468.36.1
def managementBoardDisposalProhibited (disposal valuableConsideration statutoryException : Prop) :
    Prop :=
  disposal ∧ ¬ (valuableConsideration ∨ statutoryException)

/-- Property value is expressed in cents. -/
def boardPropertyDisclosureRequired (valueCents : Nat)
    (disposedOtherThanAuctionOrPublicTender : Prop) : Prop :=
  5000000 < valueCents ∧ disposedOtherThanAuctionOrPublicTender

def boardPropertyDisclosureComplies (publicationsPerYear : Nat)
    (descriptionPriceAndBuyerIncluded ownOrDesignatedWebsite : Prop) : Prop :=
  2 ≤ publicationsPerYear ∧ descriptionPriceAndBuyerIncluded ∧ ownOrDesignatedWebsite

def boardAcquisitionForLeaseProhibited (acquireOrBuildMainlyForLease statutoryException : Prop) :
    Prop :=
  acquireOrBuildMainlyForLease ∧ ¬ statutoryException

def boardContributionAfterOffsets (expenses subsidiesGiftsAndLegacies : Nat) : Nat :=
  expenses - subsidiesGiftsAndLegacies

def annualBoardBudgetSubmissionComplies (beforeOctober1 sentToEachCoveredMunicipality
    includesIndividualContributionEstimates : Prop) : Prop :=
  beforeOctober1 ∧ sentToEachCoveredMunicipality ∧ includesIndividualContributionEstimates

def interimQuarterBudgetFraction : Nat × Nat := (1, 4)

def interimQuarterBudgetApplies (newBudgetNotInForceAtJanuary1 stillNotInForceAtQuarterStart :
    Prop) : Prop :=
  newBudgetNotInForceAtJanuary1 ∧ stillNotInForceAtQuarterStart

def supplementaryBudgetSubmissionComplies (daysAfterPreparation : Nat)
    (submittedToEachCoveredMunicipality : Prop) : Prop :=
  daysAfterPreparation ≤ 15 ∧ submittedToEachCoveredMunicipality

def coownershipDirectorAppointmentRequired (boardValue totalValue : Nat) : Prop :=
  0 < totalValue ∧ boardValue ≤ totalValue ∧ totalValue ≤ 3 * boardValue

def coownershipBudgetApprovalRequired (boardValue totalValue : Nat) : Prop :=
  0 < totalValue ∧ boardValue ≤ totalValue ∧ totalValue ≤ 2 * boardValue

-- Sections 468.37–468.44
def boardBorrowingBylawComplies (withinCompetence loanBylaw ministerApproved municipalitiesApproved :
    Prop) : Prop :=
  withinCompetence ∧ loanBylaw ∧ ministerApproved ∧ municipalitiesApproved

def ordinaryBoardLoanNoticeComplies (daysAfterPassage : Nat)
    (newspaperNoticeRequiredContents copiesSentToAllCoveredMunicipalities : Prop) : Prop :=
  newspaperNoticeRequiredContents ∧ daysAfterPassage ≤ 15 ∧ copiesSentToAllCoveredMunicipalities

def loanBylawDeemedApproved (noDecisionAtOrBeforeSecondRegularSittingAfterReceipt : Prop) : Prop :=
  noDecisionAtOrBeforeSecondRegularSittingAfterReceipt

def ministerialLoanApprovalReferralComplies (allMunicipalitiesApproved certifiedBylawAndRequestedDocs
    ministerOrdersReferendum adaptedReferendumProcess : Prop) : Prop :=
  allMunicipalitiesApproved → certifiedBylawAndRequestedDocs ∧
    (ministerOrdersReferendum → adaptedReferendumProcess)

def boardDebtJointLiability (municipalityWithinJurisdiction coveredBoardDebtSecurity : Prop) : Prop :=
  municipalityWithinJurisdiction ∧ coveredBoardDebtSecurity

def boardDebtSecuritySignatureComplies (chairSigned treasurerSigned : Prop) : Prop :=
  chairSigned ∧ treasurerSigned

def boardDebtSecuritySignaturesDeemedValid (signedByChairAndTreasurerInOfficeAtInstrumentDate
    signedByChairAndTreasurerInOfficeWhenSigned : Prop) : Prop :=
  signedByChairAndTreasurerInOfficeAtInstrumentDate ∨ signedByChairAndTreasurerInOfficeWhenSigned

def boardChequeSignaturesComply (chairSigned treasurerSigned : Prop) : Prop :=
  chairSigned ∧ treasurerSigned

def reproducedSignatureAllowed (coveredDebtInstrumentOrCheque : Prop) : Prop :=
  coveredDebtInstrumentOrCheque

-- Sections 468.45–468.45.6
def followingBudgetDeficitComplies (deficit incurredRecordedAsFollowingYearExpenditure : Prop) :
    Prop :=
  deficit → incurredRecordedAsFollowingYearExpenditure

def jurisdictionalSurplusUseGate (support cast : Nat) (purposeWithinJurisdiction
    applicableAgreementRulesMet : Prop) : Prop :=
  support ≤ cast ∧ 0 < cast ∧ 2 * cast ≤ 3 * support ∧
    purposeWithinJurisdiction ∧ applicableAgreementRulesMet

def financialReserveBylawComplies (purposeProjectedAmountAndFinancingSpecified
    durationInconsistentWithPurpose specifiesDuration
    surplusAllocationAndBeneficiariesSpecified : Prop) : Prop :=
  purposeProjectedAmountAndFinancingSpecified ∧
    (¬ durationInconsistentWithPurpose → specifiesDuration) ∧ surplusAllocationAndBeneficiariesSpecified

def financialReserveFundingSourceAllowed (authorizedSurplus beneficiaryContribution excessTariff
    reserveForSubset exclusivelyDerivedFromBeneficiariesOrTheirTerritory : Prop) : Prop :=
  beneficiaryContribution ∨
    ((authorizedSurplus ∨ excessTariff) ∧
      (reserveForSubset → exclusivelyDerivedFromBeneficiariesOrTheirTerritory))

def financialReserveApprovalCrossReferencesApply (section468451Bylaw
    establishesReserveToMeetStatutoryGovernmentRequirement : Prop) : Prop :=
  section468451Bylaw ∧ ¬ establishesReserveToMeetStatutoryGovernmentRequirement

def financialReserveClosureComplies (allNecessaryExpensesByClosure financialStatementByRequiredMeeting
    surplusAllocatedUnderBylawOrDefaultProportion : Prop) : Prop :=
  allNecessaryExpensesByClosure ∧ financialStatementByRequiredMeeting ∧
    surplusAllocatedUnderBylawOrDefaultProportion

def financialReserveInvestmentComplies (investedUnderSection99 : Prop) : Prop := investedUnderSection99

-- Sections 468.45.7–468.45.15
def workingFundCapitalLimitComplies (fund currentBudgetAppropriations : Nat)
    (unchangedAndOverageSolelyFromLaterBudgetReduction : Prop) : Prop :=
  100 * fund ≤ 20 * currentBudgetAppropriations ∨ unchangedAndOverageSolelyFromLaterBudgetReduction

def workingFundConstitutionLoanComplies (years : Nat)
    (bylawSpecifiesTerm chargesAllMunicipalitiesByOperatingCostMethod : Prop) : Prop :=
  years ≤ 10 ∧ bylawSpecifiesTerm ∧ chargesAllMunicipalitiesByOperatingCostMethod

def knowingWorkingFundViolationGate (knowinglyAuthorizes excessiveEndowment
    unlawfulInvestment improperUseAfterAbolition : Prop) : Prop :=
  knowinglyAuthorizes ∧ (excessiveEndowment ∨ unlawfulInvestment ∨ improperUseAfterAbolition)

def workingFundViolationDisqualificationYears : Nat := 2

inductive WorkingFundLoanPurpose
  | pendingRevenue | departureIncentive | capitalExpenditure
  deriving DecidableEq

def maximumWorkingFundLoanYears : WorkingFundLoanPurpose → Nat
  | .pendingRevenue => 1
  | .departureIncentive => 5
  | .capitalExpenditure => 10

def annualGeneralFundLoanRepaymentProvisionComplies (sufficientForRepaymentFromGeneralFund : Prop) :
    Prop :=
  sufficientForRepaymentFromGeneralFund

def subsetCapitalLoanBylawComplies (years : Nat) (capitalExpenseBenefitsSubset
    adoptedBylawSpecifiesAmountAndExpense beneficiariesOweAliquotShare : Prop) : Prop :=
  capitalExpenseBenefitsSubset ∧ adoptedBylawSpecifiesAmountAndExpense ∧ years ≤ 10 ∧
    beneficiariesOweAliquotShare

def aliquotShareComplies (agreementCapitalApportionmentApplied coversRepayment
    includesEquivalentMarketInterestForIdenticalTermAtAuthorization : Prop) : Prop :=
  agreementCapitalApportionmentApplied ∧ coversRepayment ∧
    includesEquivalentMarketInterestForIdenticalTermAtAuthorization

def beneficiaryMunicipalApprovalComplies (everyBeneficiaryExpresslyOrDeemedApproved : Prop) :
    Prop :=
  everyBeneficiaryExpresslyOrDeemedApproved

def beneficiaryLoanPublicNoticeComplies (authenticatedCopyToMinister
    localNewspaperNoticeIncludesRequiredContentsAndThirtyDayRight : Prop) : Prop :=
  authenticatedCopyToMinister ∧ localNewspaperNoticeIncludesRequiredContentsAndThirtyDayRight

def ministerAliquotLoanResponseComplies (timelyRequestReceived boardInformed
    ministerRequiresVoterApproval beneficiaryMunicipalitiesInformed : Prop) : Prop :=
  boardInformed ∧ (ministerRequiresVoterApproval →
    timelyRequestReceived ∧ beneficiaryMunicipalitiesInformed)

-- Sections 468.46–468.48
def boardContributionInstalmentsAvailable (managementBoardBylaw everyMunicipalityApproved : Prop) :
    Prop :=
  managementBoardBylaw ∧ everyMunicipalityApproved

def defaultBoardContributionPaymentTimely (daysAfterRegisteredDemand : Nat)
    (noInstalmentBylaw noticeAtQuarterStart : Prop) : Prop :=
  noInstalmentBylaw ∧ noticeAtQuarterStart ∧ daysAfterRegisteredDemand ≤ 30

def municipalContributionFundingAllowed (unallocatedGeneralFunds qualifyingPartTerritoryTax loan :
    Prop) : Prop :=
  unallocatedGeneralFunds ∨ qualifyingPartTerritoryTax ∨ loan

def boardTariffFinancingGate (bylaw fixedTariffForCoveredPropertyServiceOrActivity
    municipalTaxationRegulationComplied : Prop) : Prop :=
  bylaw ∧ fixedTariffForCoveredPropertyServiceOrActivity ∧ municipalTaxationRegulationComplied

def terminatedBoardMustContinueDailyAdministration (agreementTerminated ministerDissolved : Prop) :
    Prop :=
  agreementTerminated ∧ ¬ ministerDissolved

def terminatedBoardNewWorksBarred (agreementTerminated : Prop) : Prop := agreementTerminated

end QuebecLaw.CitiesAndTowns.Provisions841To875
