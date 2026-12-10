namespace QuebecLaw.MontrealCharter.Provisions251To300

/-- C-11.4, s. 145. -/
def ordinaryBoroughTariffAmountSatisfied (otherBoroughCharge homeBoroughCharge : Nat) : Prop :=
  otherBoroughCharge ≤ homeBoroughCharge

/-- C-11.4, s. 146. -/
def boroughServiceBylawPublicNoticeTiming
    (daysBeforeMotionMeeting daysBeforeAdoptionMeeting : Nat) : Prop :=
  7 ≤ daysBeforeMotionMeeting ∧ 7 ≤ daysBeforeAdoptionMeeting

/-- C-11.4, s. 146.1. -/
def boroughLoanPurposeEligible
    (cityAdoptedBoroughCapitalItem expenseFromDelegatedScheduleCPower : Prop) : Prop :=
  cityAdoptedBoroughCapitalItem ∨ expenseFromDelegatedScheduleCPower

/-- C-11.4, s. 148. -/
def partialTerritoryLoanVoterApprovalRequired
    (mixedTerritoryRepayment noIndependentExemption : Prop) (partTerritoryPercent : Nat) : Prop :=
  mixedTerritoryRepayment ∧ noIndependentExemption ∧ 25 ≤ partTerritoryPercent

/-- C-11.4, s. 148.1. -/
def quarterBudgetAppropriationDeemed (budgetNotYetAdopted : Prop) (month day : Nat) : Prop :=
  budgetNotYetAdopted ∧ day = 1 ∧ (month = 1 ∨ month = 4 ∨ month = 7 ∨ month = 10)

/-- C-11.4, s. 149. -/
def formerMunicipalityConstitutesTaxSector (territoryOfSectionFiveMunicipality : Prop) : Prop :=
  territoryOfSectionFiveMunicipality

/-- C-11.4, s. 149.1. -/
def ordinaryLocalMunicipalFinanceRuleDepartureAvailable
    (departureNecessaryForDivisionOrSectionEight : Prop) : Prop :=
  departureNecessaryForDivisionOrSectionEight

/-- C-11.4, s. 149.2. -/
def updatedRevenueForecastUsable
    (statementShowsUpdateNeeded filedBeforeFollowingBudgetAdopted latestQualifyingStatement : Prop) : Prop :=
  statementShowsUpdateNeeded ∧ filedBeforeFollowingBudgetAdopted ∧ latestQualifyingStatement

/-- C-11.4, s. 150. -/
def municipalTaxTransitionRouteSatisfied
    (usesPropertyRatePower imposesBusinessTax usesBusinessRatePower usesAbatementPower : Prop) : Prop :=
  ((usesPropertyRatePower ∧
    (imposesBusinessTax → usesBusinessRatePower)) ∧ ¬ usesAbatementPower) ∨ (usesAbatementPower ∧ ¬ usesPropertyRatePower ∧ ¬ usesBusinessRatePower)

/-- C-11.4, s. 150.1. -/
def sectorPropertyBurdenIncreaseWithinDefaultCap (previousBurden currentBurden : Nat) : Prop :=
  100 * currentBurden ≤ 105 * previousBurden

/-- C-11.4, s. 150.2. -/
def sectorBusinessRevenueIncreaseWithinDefaultCap (previousRevenue currentRevenue : Nat) : Prop :=
  100 * currentRevenue ≤ 105 * previousRevenue

/-- C-11.4, s. 150.3. -/
def sectorGroupReplacementIncreaseCapAvailable
    (usesSection150point1Or150point2 onlyAppliesToConcernedSectorGroup : Prop) (percentScaledBy100 : Nat) : Prop :=
  usesSection150point1Or150point2 ∧ onlyAppliesToConcernedSectorGroup ∧ percentScaledBy100 < 500

/-- C-11.4, s. 150.4. -/
def increaseCapAppliesOnlyToConstitutionShare (increaseNotSolelyDueToCityConstitution : Prop) : Prop :=
  increaseNotSolelyDueToCityConstitution

/-- C-11.4, s. 150.5. -/
def attributionRulemakingDutySatisfied
    (usesCoveredIncreasePower prescribedAttributionRules conformsToApplicableRegulation : Prop) : Prop :=
  usesCoveredIncreasePower → prescribedAttributionRules ∧ conformsToApplicableRegulation

/-- C-11.4, s. 150.7. -/
def abatementOrdinaryBurdenIncreaseWithinLimit (previousBurden postAbatementBurden : Nat) : Prop :=
  100 * postAbatementBurden ≤ 105 * previousBurden

/-- C-11.4, s. 151. -/
def sectorDecreaseWithinFixedLimit (previousBurden currentBurden maxPercent : Nat) : Prop :=
  100 * (previousBurden - currentBurden) ≤ maxPercent * previousBurden

/-- C-11.4, s. 151.1. -/
def sectorBusinessRevenueDecreaseWithinFixedLimit
    (previousRevenue currentRevenue maxPercent : Nat) : Prop :=
  100 * (previousRevenue - currentRevenue) ≤ maxPercent * previousRevenue

/-- C-11.4, s. 151.2. -/
def taxSupplementRulesAvailable (usesSection151 usesSection151point1 : Prop) : Prop :=
  ¬ usesSection151 ∧ ¬ usesSection151point1

/-- C-11.4, s. 151.3. -/
def municipalTaxationRatePowersMayVaryBySector (powerUnderTaxationActDivisionThreeOne : Prop) : Prop :=
  powerUnderTaxationActDivisionThreeOne

/-- C-11.4, s. 151.3.1. -/
def section569point11PowerMayVaryBySector
    (powerUnderCitiesAndTownsActSection569point11 : Prop) : Prop :=
  powerUnderCitiesAndTownsActSection569point11

/-- C-11.4, s. 151.5. -/
def sectorBusinessTaxAvailable
    (imposedThroughoutCity imposedInSector2001 imposedInSector2002 : Prop) : Prop :=
  ¬ imposedThroughoutCity ∧ imposedInSector2001 ∧ imposedInSector2002

/-- C-11.4, s. 151.6. -/
def transitionalPropertySubsidyGate
    (eligibleYear eligibleUnit rentalTaxReducedOrEliminated priorSectorRentalTaxWithoutCitywideTax qualifyingPropertyRevenueIncrease usesTaxationSection244point59 : Prop) : Prop :=
  eligibleYear ∧
    eligibleUnit ∧ rentalTaxReducedOrEliminated ∧ priorSectorRentalTaxWithoutCitywideTax ∧ qualifyingPropertyRevenueIncrease ∧ ¬ usesTaxationSection244point59

/-- C-11.4, s. 151.6.1. -/
def transitionalLesseeSubsidyGate
    (eligibleYear rentalTaxTransitionConditions eligibleTaxationActLessee coveredSectorUnit : Prop) : Prop :=
  eligibleYear ∧ rentalTaxTransitionConditions ∧ eligibleTaxationActLessee ∧ coveredSectorUnit

/-- C-11.4, s. 151.6.2. -/
def transitionalTaxRentIncreaseGate
    (coveredSectorUnit leaseInForceImmediatelyAfterReferenceYear leaseDoesNotAllowTaxPassThrough qualifyingIncrement coveredPremises : Prop) : Prop :=
  coveredSectorUnit ∧
    leaseInForceImmediatelyAfterReferenceYear ∧ leaseDoesNotAllowTaxPassThrough ∧ qualifyingIncrement ∧ coveredPremises

/-- C-11.4, s. 152. -/
def amalgamationBargainingUnitBoroughRestriction
    (historicalAmalgamationOrTransferApplicable coveredAgreementOrTribunalDecision definesUnitByBorough : Prop) : Prop :=
  historicalAmalgamationOrTransferApplicable ∧
    coveredAgreementOrTribunalDecision ∧ definesUnitByBorough

/-- C-11.4, s. 153. -/
def historicalTransitionCommitteeCompositionSatisfied
    (historicalScopeVerified chairDesignatedFromMembers : Prop) (memberCount : Nat) : Prop :=
  historicalScopeVerified ∧ chairDesignatedFromMembers ∧ 5 ≤ memberCount ∧ memberCount ≤ 12

/-- C-11.4, s. 154. -/
def transitionCommitteeMemberEligibilityBar
    (historicalScopeVerified servesOnAmalgamatedCouncil : Prop) : Prop :=
  historicalScopeVerified ∧ servesOnAmalgamatedCouncil

/-- C-11.4, s. 155. -/
def historicTransitionCommitteeBindsOnlyItself
    (historicalScopeVerified actingInOwnName : Prop) : Prop :=
  historicalScopeVerified ∧ actingInOwnName

/-- C-11.4, s. 156. -/
def historicTransitionCommitteeCompensationSatisfied
    (historicalScopeVerified paidMinisterFixedRemunerationAndAllowances : Prop) : Prop :=
  historicalScopeVerified ∧ paidMinisterFixedRemunerationAndAllowances

/-- C-11.4, s. 157. -/
def historicTransitionCommitteeFacsimileSignatureEffective
    (historicalScopeVerified bylawAllows eligibleSignatory chairAuthorizedCountersignatory : Prop) : Prop :=
  historicalScopeVerified ∧ bylawAllows ∧ eligibleSignatory ∧ chairAuthorizedCountersignatory

/-- C-11.4, s. 158. -/
def historicTransitionCommitteeMinutesAuthentic
    (historicalScopeVerified committeeApproved certifiedByChairOrAuthorizedPersonnel : Prop) : Prop :=
  historicalScopeVerified ∧ committeeApproved ∧ certifiedByChairOrAuthorizedPersonnel

/-- C-11.4, s. 159. -/
def historicTransitionCommitteeSecretaryAppointmentSatisfied
    (historicalScopeVerified ministerAppointed ministerFixedConditions : Prop) : Prop :=
  historicalScopeVerified ∧ ministerAppointed ∧ ministerFixedConditions

/-- C-11.4, s. 160. -/
def historicTransitionCommitteeStaffingAuthority
    (historicalScopeVerified necessaryEmployeesOrExpertServices : Prop) : Prop :=
  historicalScopeVerified ∧ necessaryEmployeesOrExpertServices

end QuebecLaw.MontrealCharter.Provisions251To300
