namespace QuebecLaw.GatineauCharter.Provisions061To120

/-- C-11.1, s. 42. -/
def sectorServiceCentreRequired (formerMunicipalitySector cityOfficeLocatedInSector : Prop) : Prop :=
  formerMunicipalitySector ∧ ¬ cityOfficeLocatedInSector

/-- C-11.1, s. 43. -/
def developmentPlanObjectivesSatisfied (economic community cultural social : Prop) : Prop :=
  economic ∧ community ∧ cultural ∧ social

/-- C-11.1, s. 44. -/
def cityEconomicPromotionWithinExclusiveJurisdiction
    (promotionOfCityTerritory aimedAtEconomicGrowthAndDiversification : Prop) : Prop :=
  promotionOfCityTerritory ∧ aimedAtEconomicGrowthAndDiversification

/-- C-11.1, s. 45. -/
def delegatedEconomicPromotionFundingRequired (validDelegationUnderSection44 : Prop) : Prop :=
  validDelegationUnderSection44

/-- C-11.1, s. 46. -/
def residualMaterialsPowerMayBeExercisedOutsideCity
    (residualMaterialsPowerUnderMunicipalPowersAct : Prop) : Prop :=
  residualMaterialsPowerUnderMunicipalPowersAct

/-- C-11.1, s. 47. -/
def residualMaterialsContractAuthorizedPurpose
    (entrustsFacilityOperation entrustsDisposalToFacilityOwnerOperator : Prop) : Prop :=
  entrustsFacilityOperation ∨ entrustsDisposalToFacilityOwnerOperator

/-- C-11.1, s. 48. -/
def turnKeyNegotiationMinisterialConventionGate
    (coveredDisposalFacility agreementAuthorizesNegotiation : Prop) : Prop :=
  coveredDisposalFacility ∧ agreementAuthorizesNegotiation

/-- C-11.1, s. 49. -/
def turnKeyContractOperationPeriodSatisfied (operationYears : Nat) : Prop :=
  5 ≤ operationYears

/-- C-11.1, s. 50. -/
def turnKeyCallForTendersExceptionAvailable
    (ministerialConventionMade coveredTurnKeyNegotiation : Prop) : Prop :=
  ministerialConventionMade ∧ coveredTurnKeyNegotiation

/-- C-11.1, s. 51. -/
def turnKeyContractExecutionGate
    (draftNegotiatedUnderConvention submittedToMinister approvedByMinister : Prop) : Prop :=
  draftNegotiatedUnderConvention ∧ submittedToMinister ∧ approvedByMinister

/-- C-11.1, s. 52. -/
def recoveryOrDisposalSiteRegulationAuthority (siteInStatutoryList : Prop) : Prop :=
  siteInStatutoryList

/-- C-11.1, s. 59. -/
def nonMunicipalTreatmentContractGate
    (nonMunicipalSource eligibleWasteOrSludge treatmentPurpose originMunicipalityConsent : Prop) : Prop :=
  nonMunicipalSource ∧ eligibleWasteOrSludge ∧ treatmentPurpose ∧ originMunicipalityConsent

/-- C-11.1, s. 60. -/
def waterAndWastewaterBylawAuthority (subjectWithinStatutoryList : Prop) : Prop :=
  subjectWithinStatutoryList

/-- C-11.1, s. 61. -/
def dischargeRemediationOrCostsOrderAvailable (coveredDischarge violatesCoveredBylaw : Prop) : Prop :=
  coveredDischarge ∧ violatesCoveredBylaw

/-- C-11.1, s. 62. -/
def regulatedDischargeConditionsMayBeRequired
    (dischargesIntoPurificationWorks conditionWithinStatutoryList : Prop) : Prop :=
  dischargesIntoPurificationWorks ∧ conditionWithinStatutoryList

/-- C-11.1, s. 63. -/
def cityMayMeasureAtPermitHoldersExpense
    (permitHolderFailedToProvideSatisfactoryResults : Prop) : Prop :=
  permitHolderFailedToProvideSatisfactoryResults

/-- C-11.1, s. 64. -/
def dischargePreventionMeasuresMayBeRequired (riskOfQualifyingHarmfulDischarge : Prop) : Prop :=
  riskOfQualifyingHarmfulDischarge

/-- C-11.1, s. 65. -/
def dischargePowerDelegationAuthorized
    (delegationByBylaw powerConferredBy61Through64 delegateIsDepartmentHead : Prop) : Prop :=
  delegationByBylaw ∧ powerConferredBy61Through64 ∧ delegateIsDepartmentHead

/-- C-11.1, s. 66. -/
def dischargeDecisionMayBeContestedAtTribunal
    (decisionUnder61Through64 authorizedMunicipalDecisionMaker : Prop) : Prop :=
  decisionUnder61Through64 ∧ authorizedMunicipalDecisionMaker

/-- C-11.1, s. 67. -/
def dischargeBylawInspectionEntryGate
    (cityOfficialChargedWithEnforcement actingInOfficialFunctions reasonableTime premisesPotentiallyCovered : Prop) : Prop :=
  cityOfficialChargedWithEnforcement ∧
    actingInOfficialFunctions ∧ reasonableTime ∧ premisesPotentiallyCovered

/-- C-11.1, s. 68. -/
def inspectionCredentialsDutySatisfied
    (requested identificationProvided signedAuthorityCertificateProduced : Prop) : Prop :=
  requested → identificationProvided ∧ signedAuthorityCertificateProduced

/-- C-11.1, s. 69. -/
def dischargeBylawFineCeilingsInDollars (subsequentOffence : Bool) : Nat × Nat :=
  if subsequentOffence then (50000, 1000000) else (25000, 500000)

/-- C-11.1, s. 70. -/
def dischargeInterlocutorySecurityExemption
    (cityRequestsInterlocutoryInjunction toEndCoveredOffence : Prop) : Prop :=
  cityRequestsInterlocutoryInjunction ∧ toEndCoveredOffence

/-- C-11.1, s. 71. -/
def purificationWorksWithinStatutoryDefinition
    (listedWork otherWorkHandlesCompatibleWaterOrSubstances : Prop) : Prop :=
  listedWork ∨ otherWorkHandlesCompatibleWaterOrSubstances

/-- C-11.1, s. 72. -/
def socialHousingAnnualContributionMeetsMinimum (cityPayment basicRequiredContribution : Nat) : Prop :=
  basicRequiredContribution ≤ cityPayment

/-- C-11.1, s. 73. -/
def tourismAgreementExtraterritorialScope
    (qualifyingTourismAgreement partnerHasJurisdictionInOtherTerritory implementingAgreement : Prop) : Prop :=
  qualifyingTourismAgreement ∧ partnerHasJurisdictionInOtherTerritory ∧ implementingAgreement

/-- C-11.1, s. 74. -/
def permanentWorksLoanExemptFromQualifiedVoterApproval
    (qualifyingPermanentWorksOrNecessaryAcquisition : Prop) : Prop :=
  qualifyingPermanentWorksOrNecessaryAcquisition

/-- C-11.1, s. 75. -/
def formerMunicipalityConstitutesTaxSector (territoryOfSectionFiveMunicipality : Prop) : Prop :=
  territoryOfSectionFiveMunicipality

/-- C-11.1, s. 75.1. -/
def ordinaryLocalTaxRuleDepartureAvailable (necessaryForDivisionOrSectionEight : Prop) : Prop :=
  necessaryForDivisionOrSectionEight

/-- C-11.1, s. 75.2. -/
def updatedBudgetForecastMayBeConsidered
    (statementShowsUpdateNecessary filedBeforeNextBudget latestQualifyingStatement : Prop) : Prop :=
  statementShowsUpdateNecessary ∧ filedBeforeNextBudget ∧ latestQualifyingStatement

/-- C-11.1, s. 76. -/
def taxBurdenTransitionRouteSatisfied
    (usesPropertyRatePower imposesBusinessTax usesBusinessRatePower usesAbatementPower : Prop) : Prop :=
  (usesPropertyRatePower ∧
    (imposesBusinessTax → usesBusinessRatePower) ∧ ¬ usesAbatementPower) ∨ (usesAbatementPower ∧ ¬ usesPropertyRatePower ∧ ¬ usesBusinessRatePower)

/-- C-11.1, s. 76.1. -/
def sectorAssessmentBurdenWithinOrdinaryIncreaseCap (before after : Nat) : Prop :=
  100 * after ≤ 105 * before

/-- C-11.1, s. 76.2. -/
def sectorBusinessTaxRevenueWithinOrdinaryIncreaseCap (before after : Nat) : Prop :=
  100 * after ≤ 105 * before

/-- C-11.1, s. 76.3. -/
def sectorGroupReplacementCapAvailable
    (usesCoveredIncreasePower appliesOnlyToConcernedSectorGroup : Prop) (hundredthsOfPercent : Nat) : Prop :=
  usesCoveredIncreasePower ∧ appliesOnlyToConcernedSectorGroup ∧ hundredthsOfPercent < 500

/-- C-11.1, s. 76.4. -/
def increaseCapOnlyConstitutionRelatedShare (increaseNotSolelyFromConstitutionOfCity : Prop) : Prop :=
  increaseNotSolelyFromConstitutionOfCity

/-- C-11.1, s. 76.5. -/
def increaseAttributionRulesRequired (usesSection76point1Or76point2 : Prop) : Prop :=
  usesSection76point1Or76point2

/-- C-11.1, s. 76.7. -/
def abatementBurdenWithinOrdinaryIncreaseCap (before afterAbatement : Nat) : Prop :=
  100 * afterAbatement ≤ 105 * before

/-- C-11.1, s. 77. -/
def propertyTaxBurdenDecreaseWithinFixedLimit (before after maxPercent : Nat) : Prop :=
  100 * (before - after) ≤ maxPercent * before

/-- C-11.1, s. 77.1. -/
def businessTaxRevenueDecreaseWithinFixedLimit (before after maxPercent : Nat) : Prop :=
  100 * (before - after) ≤ maxPercent * before

/-- C-11.1, s. 77.2. -/
def taxSupplementRulesAvailable (usesSection77 usesSection77point1 : Prop) : Prop :=
  ¬ usesSection77 ∧ ¬ usesSection77point1

/-- C-11.1, s. 77.3. -/
def variableRatePowerCanDifferAcrossSectors (coveredMunicipalTaxationActPower : Prop) : Prop :=
  coveredMunicipalTaxationActPower

/-- C-11.1, s. 77.5. -/
def separateSectorBusinessTaxAvailable
    (businessTaxImposedCitywide imposedInSector2001 imposedInSector2002 : Prop) : Prop :=
  ¬ businessTaxImposedCitywide ∧ imposedInSector2001 ∧ imposedInSector2002

/-- C-11.1, s. 77.6. -/
def sectorBusinessTaxTransitionCreditGate
    (qualifyingSectorUnit taxEndedOrEstimatedRevenueDecreased previouslySectorButNotCitywide estimatedQualifyingPropertyTaxIncrease : Prop) : Prop :=
  qualifyingSectorUnit ∧
    taxEndedOrEstimatedRevenueDecreased ∧ previouslySectorButNotCitywide ∧ estimatedQualifyingPropertyTaxIncrease

/-- C-11.1, s. 78. -/
def historicalAmalgamationAgreementDateInWindow
    (historicalScopeVerified : Prop) (dateKey : Nat) : Prop :=
  historicalScopeVerified ∧ 20010501 ≤ dateKey ∧ dateKey ≤ 20010614

/-- C-11.1, s. 79. -/
def outaouaisJointPlanningCommissionName : String :=
  "Commission conjointe d’aménagement de l’Outaouais"

/-- C-11.1, s. 80. -/
def jointPlanningCommissionBalancedMembership (gatineauMembers countyMembers : Nat) : Prop :=
  gatineauMembers = countyMembers ∧
    4 ≤ gatineauMembers + countyMembers ∧ gatineauMembers + countyMembers ≤ 8

/-- C-11.1, s. 81. -/
def jointPlanningCommissionMayorChairs (yearsSinceStart : Nat) : Prop :=
  yearsSinceStart / 2 % 2 = 0

/-- C-11.1, s. 82. -/
def jointPlanningViceChairMayPreside (chairUnable chairVacancy chairRequests : Prop) : Prop :=
  chairUnable ∨ chairVacancy ∨ chairRequests

/-- C-11.1, s. 83. -/
def jointPlanningInternalBylawScope (concernsCommissionSittingsOrConduct : Prop) : Prop :=
  concernsCommissionSittingsOrConduct

/-- C-11.1, s. 84. -/
def jointPlanningCommissionQuorumMet (membersPresent totalMembers : Nat) : Prop :=
  totalMembers < 2 * membersPresent ∧ membersPresent ≤ totalMembers

/-- C-11.1, s. 85. -/
def jointPlanningStaffAssignmentAuthorized
    (authorizedCouncil serviceRequiredForMandate : Prop) : Prop :=
  authorizedCouncil ∧ serviceRequiredForMandate

end QuebecLaw.GatineauCharter.Provisions061To120
