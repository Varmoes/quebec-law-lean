namespace QuebecLaw.LongueuilCharter.Provisions124To164

/-- C-11.3, s. 75. -/
def EmergencyPlanning75 (participatesByRecommendations promotesBoroughImplementation : Prop) : Prop :=
  participatesByRecommendations ∧ promotesBoroughImplementation

/-- C-11.3, s. 76. -/
def ResidualMaterialsRemoval76 (boroughCouncil actsInRemovalOfResidualMaterials : Prop) : Prop :=
  boroughCouncil ∧ actsInRemovalOfResidualMaterials

/-- C-11.3, s. 77. -/
def LocalDevelopmentAid77
    (organizationActiveInBorough qualifyingLocalDevelopmentMission compliesWithCityDevelopmentPlan : Prop) : Prop :=
  organizationActiveInBorough ∧
    qualifyingLocalDevelopmentMission ∧ compliesWithCityDevelopmentPlan

/-- C-11.3, s. 78. -/
def ParksAndRecreationJurisdiction78
    (parksOrCulturalOrRecreationalEquipmentAssignedUnder61 isSection120MunicipalPowersActPower : Prop) : Prop :=
  parksOrCulturalOrRecreationalEquipmentAssignedUnder61 ∧ ¬ isSection120MunicipalPowersActPower

/-- C-11.3, s. 79. -/
def StreetJurisdiction79
    (streetOrRoadUnderBoroughBylawResponsibility actConcernsRoadsSignalsTrafficOrParking compliesWithSection69Rules : Prop) : Prop :=
  streetOrRoadUnderBoroughBylawResponsibility ∧
    actConcernsRoadsSignalsTrafficOrParking ∧ compliesWithSection69Rules

/-- C-11.3, s. 80. -/
def BoroughAllotment80
    (cityDeterminesAnnualAllotment cityFormulaContainsEqualizationFactors : Prop) : Prop :=
  cityDeterminesAnnualAllotment ∧ cityFormulaContainsEqualizationFactors

/-- C-11.3, s. 81. -/
def BoroughBudgetManagement81
    (boroughAdministersItsAllotment followsCityMinimumServiceStandards : Prop) : Prop :=
  boroughAdministersItsAllotment ∧ followsCityMinimumServiceStandards

/-- C-11.3, s. 82. -/
def BoroughTariff82
    (fixedFeeAdHocOrSubscription forPropertyServiceOrActivityBenefit : Prop) (otherBoroughRate ownBoroughRate : Nat) : Prop :=
  fixedFeeAdHocOrSubscription ∧
    forPropertyServiceOrActivityBenefit ∧ otherBoroughRate ≤ ownBoroughRate

/-- C-11.3, s. 83. -/
def AdditionalServiceFunding83
    (boroughRequestsServiceIncrease cityGrantsRequest compensationOrQualifyingBoroughTax : Prop) : Prop :=
  boroughRequestsServiceIncrease ∧ cityGrantsRequest ∧ compensationOrQualifyingBoroughTax

/-- C-11.3, s. 84. -/
def MultiYearAgreementAuthorization84
    (commitsCityFundsBeyondAgreementFiscalYear exemptByCityBylaw : Prop) : Prop :=
  commitsCityFundsBeyondAgreementFiscalYear ∧ ¬ exemptByCityBylaw

/-- C-11.3, s. 85. -/
def QualifiedVoterApprovalExemption85
    (loanBylaw forListedPermanentWorkOrRequiredLandAcquisition : Prop) : Prop :=
  loanBylaw ∧ forListedPermanentWorkOrRequiredLandAcquisition

/-- C-11.3, s. 86. -/
def FormerMunicipalitySector86
    (territoryOfMunicipalityUnderSection5 forPurposesOfDivision : Prop) : Prop :=
  territoryOfMunicipalityUnderSection5 ∧ forPurposesOfDivision

/-- C-11.3, s. 86.1. -/
def DepartureFromOrdinaryMunicipalRules86_1 (necessaryToApplyDivisionOrSection8Or8_6 : Prop) : Prop :=
  necessaryToApplyDivisionOrSection8Or8_6

/-- C-11.3, s. 86.2. -/
def UpdatedRevenueForecast86_2
    (forComparisonWithinDivision statementShowsNeedToUpdate filedBeforeNextBudgetAdopted latestQualifyingStatement : Prop) : Prop :=
  forComparisonWithinDivision ∧
    statementShowsNeedToUpdate ∧ filedBeforeNextBudgetAdopted ∧ latestQualifyingStatement

/-- C-11.3, s. 87. -/
def TaxLimitationRoute87
    (imposesBusinessTax usesPropertyRateCap usesBusinessRateCap usesPropertyAbatement usesBusinessAbatement : Prop) : Prop :=
  (usesPropertyRateCap ∧
    (imposesBusinessTax → usesBusinessRateCap)) ∨ (usesPropertyAbatement ∧ (imposesBusinessTax → usesBusinessAbatement))

/-- C-11.3, s. 87.1. -/
def OrdinaryPropertyBurdenIncreaseCap87_1 (previousBurden currentComparableBurden : Nat) : Prop :=
  100 * currentComparableBurden ≤ 105 * previousBurden

/-- C-11.3, s. 87.2. -/
def OrdinaryBusinessRevenueIncreaseCap87_2 (previousRevenue currentComparableRevenue : Nat) : Prop :=
  100 * currentComparableRevenue ≤ 105 * previousRevenue

/-- C-11.3, s. 87.3. -/
def LowerIncreaseCap87_3
    (usesSection87_1Or87_2 capLimitedToGroupOfAffectedSectors : Prop) (maximumBasisPoints : Nat) : Prop :=
  usesSection87_1Or87_2 ∧ capLimitedToGroupOfAffectedSectors ∧ maximumBasisPoints < 500

/-- C-11.3, s. 87.4. -/
def SaintBrunoTransitDeeming87_4
    (saintBrunoSector excessFromContractRelativeBusService adaptedMobilityService : Prop) : Prop :=
  saintBrunoSector ∧ excessFromContractRelativeBusService ∧ ¬ adaptedMobilityService

/-- C-11.3, s. 87.5. -/
def ConstitutionAttributionRules87_5
    (usesSection87_1Or87_2 cityPrescribesAttributionRules compliesWithGovernmentRegulation : Prop) : Prop :=
  usesSection87_1Or87_2 ∧ cityPrescribesAttributionRules ∧ compliesWithGovernmentRegulation

/-- C-11.3, s. 87.6.1. -/
def SectorAbatement87_6_1
    (separateRateWouldOtherwiseBeSet equivalentAggregateBurdenEffect : Prop) : Prop :=
  separateRateWouldOtherwiseBeSet ∧ equivalentAggregateBurdenEffect

/-- C-11.3, s. 87.7. -/
def OrdinaryBusinessAbatementCap87_7
    (abatementRulesPrescribed : Prop) (priorBusinessTax currentBusinessTaxAfterAbatement : Nat) : Prop :=
  abatementRulesPrescribed ∧ 100 * currentBusinessTaxAfterAbatement ≤ 105 * priorBusinessTax

/-- C-11.3, s. 88. -/
def PropertySectorDecreaseLimit88
    (sectorGroupCapFixedByCity : Prop) (priorBurden currentBurden capBasisPoints : Nat) : Prop :=
  sectorGroupCapFixedByCity ∧ 10000 * (priorBurden - currentBurden) ≤ capBasisPoints * priorBurden

/-- C-11.3, s. 88.1. -/
def BusinessSectorDecreaseLimit88_1
    (sectorGroupCapFixedByCity : Prop) (priorRevenue currentRevenue capBasisPoints : Nat) : Prop :=
  sectorGroupCapFixedByCity ∧
    10000 * (priorRevenue - currentRevenue) ≤ capBasisPoints * priorRevenue

/-- C-11.3, s. 88.2. -/
def IndividualTaxSupplement88_2
    (doesNotUse88Or88_1 appliesCityWholeTerritoryDecreaseCap individualUnitOrBusinessRules : Prop) : Prop :=
  doesNotUse88Or88_1 ∧ appliesCityWholeTerritoryDecreaseCap ∧ individualUnitOrBusinessRules

/-- C-11.3, s. 88.3. -/
def SectoralTaxPowers88_3
    (powerFromMunicipalTaxationDivisionIII_1 sectorSpecificExercise : Prop) : Prop :=
  powerFromMunicipalTaxationDivisionIII_1 ∧ sectorSpecificExercise

/-- C-11.3, s. 88.5. -/
def LegacySectorBusinessTax88_5
    (cityDoesNotImposeAcrossWholeTerritory sectorImposedIn2001 sectorImposedIn2002 : Prop) : Prop :=
  cityDoesNotImposeAcrossWholeTerritory ∧ sectorImposedIn2001 ∧ sectorImposedIn2002

/-- C-11.3, s. 88.6. -/
def SectorPropertyCredit88_6
    (unitInQualifyingGroupAndSector businessTaxEndsOrEstimatedRevenueDrops businessTaxPreviouslyAppliedInSectorButNotCitywide propertyTaxRevenueRisesBecauseOfBusinessTaxChange : Prop) : Prop :=
  unitInQualifyingGroupAndSector ∧
    businessTaxEndsOrEstimatedRevenueDrops ∧ businessTaxPreviouslyAppliedInSectorButNotCitywide ∧ propertyTaxRevenueRisesBecauseOfBusinessTaxChange

/-- C-11.3, s. 89. -/
def HistoricalAmalgamationLabourRules89
    (verifiedHistoricalApplicability amalgamationOrCoveredPersonnelTransfer : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ amalgamationOrCoveredPersonnelTransfer

/-- C-11.3, s. 90. -/
def TransitionCommitteeSize90
    (verifiedHistoricalApplicability ministerDesignatesMembersAndChair : Prop) (members : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ ministerDesignatesMembersAndChair ∧ 5 ≤ members ∧ members ≤ 7

/-- C-11.3, s. 91. -/
def TransitionCommitteeMemberBar91
    (verifiedHistoricalApplicability councillorOfAmalgamatingMunicipality : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ councillorOfAmalgamatingMunicipality

/-- C-11.3, s. 92. -/
def TransitionCommitteeMandatary92
    (verifiedHistoricalApplicability isTransitionCommittee : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ isTransitionCommittee

/-- C-11.3, s. 93. -/
def TransitionCommitteePay93
    (verifiedHistoricalApplicability member remunerationAndAllowancesDeterminedByMinister : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ member ∧ remunerationAndAllowancesDeterminedByMinister

/-- C-11.3, s. 94. -/
def TransitionWritingBinds94
    (verifiedHistoricalApplicability chairOrAuthorizedStaffSigned facsimileUsed facsimileCountersignedByAuthorizedPerson : Prop) : Prop :=
  verifiedHistoricalApplicability ∧
    chairOrAuthorizedStaffSigned ∧ (facsimileUsed → facsimileCountersignedByAuthorizedPerson)

/-- C-11.3, s. 95. -/
def TransitionMinutesAuthentic95
    (verifiedHistoricalApplicability approvedByCommittee certifiedByChairOrAuthorizedStaff : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ approvedByCommittee ∧ certifiedByChairOrAuthorizedStaff

/-- C-11.3, s. 96. -/
def TransitionSecretaryTemporaryReplacement96
    (verifiedHistoricalApplicability secretaryUnableToAct temporaryAppointeeOrCommitteeMember : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ secretaryUnableToAct ∧ temporaryAppointeeOrCommitteeMember

/-- C-11.3, s. 97. -/
def TransitionCommitteeStaffing97
    (verifiedHistoricalApplicability necessaryEmployeesOrExpertServices : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ necessaryEmployeesOrExpertServices

/-- C-11.3, s. 98. -/
def TransitionOfficialActProtection98
    (verifiedHistoricalApplicability coveredMemberEmployeeOrRepresentative officialActInFunctions goodFaith : Prop) : Prop :=
  verifiedHistoricalApplicability ∧
    coveredMemberEmployeeOrRepresentative ∧ officialActInFunctions ∧ goodFaith

end QuebecLaw.LongueuilCharter.Provisions124To164
