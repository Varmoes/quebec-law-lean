namespace QuebecLaw.QuebecCityCharter.Provisions151To200

/-- C-11.5, s. 108. -/
def InterlocutoryInjunctionSecurityExemption108
    (cityRequestsInterlocutoryInjunction seeksCessationOfOffenceUnderCoveredBylaw : Prop) : Prop :=
  cityRequestsInterlocutoryInjunction ∧ seeksCessationOfOffenceUnderCoveredBylaw

/-- C-11.5, s. 109. -/
def WasteTreatmentContract109
    (receivesFromNonMunicipality wastewaterOrSepticSludgeForTreatment originMunicipalityConsentsBeforeContract : Prop) : Prop :=
  receivesFromNonMunicipality ∧
    wastewaterOrSepticSludgeForTreatment ∧ originMunicipalityConsentsBeforeContract

/-- C-11.5, s. 111. -/
def PurificationWorks111
    (listedWorks usedForEligibleCollectionTransferTreatmentOrDrainage : Prop) : Prop :=
  listedWorks ∨ usedForEligibleCollectionTransferTreatmentOrDrainage

/-- C-11.5, s. 112. -/
def TourismOutsideTerritory112
    (cityActingInPerformanceOfTourismAgreement counterpartHasJurisdictionInOtherTerritory activityInThatTerritory : Prop) : Prop :=
  cityActingInPerformanceOfTourismAgreement ∧
    counterpartHasJurisdictionInOtherTerritory ∧ activityInThatTerritory

/-- C-11.5, s. 113. -/
def BoroughRecommendations113
    (budgetPrioritiesOrPlanning otherMatterSubmittedByCityCouncil : Prop) : Prop :=
  budgetPrioritiesOrPlanning ∨ otherMatterSubmittedByCityCouncil

/-- C-11.5, s. 114. -/
def BoroughJurisdiction114
    (actsWithinBorough coveredJurisdiction authorizedByActOrSection9Order : Prop) : Prop :=
  actsWithinBorough ∧ coveredJurisdiction ∧ authorizedByActOrSection9Order

/-- C-11.5, s. 115. -/
def BoroughPlanningJurisdiction115
    (zoningSubdivisionOrListedPlanningMatter statutoryExclusion : Prop) : Prop :=
  zoningSubdivisionOrListedPlanningMatter ∧ ¬ statutoryExclusion

/-- C-11.5, s. 116. -/
def BoroughPlanningCommittee116
    (establishedByBoroughCouncil adaptedA19_1ChapterVRequirementsMet : Prop) : Prop :=
  establishedByBoroughCouncil ∧ adaptedA19_1ChapterVRequirementsMet

/-- C-11.5, s. 117. -/
def PlanningBylawReview117 (boroughBylawUnder115 adaptedA19_1ComplianceReview : Prop) : Prop :=
  boroughBylawUnder115 ∧ adaptedA19_1ComplianceReview

/-- C-11.5, s. 117.1. -/
def BoroughChildcareJurisdiction117_1 (cityAuthorityUnderChildcareAct134 : Prop) : Prop :=
  cityAuthorityUnderChildcareAct134

/-- C-11.5, s. 118. -/
def BoroughEmergencyPlanning118
    (recommendationsForCoveredPlanning promotesLocalImplementation : Prop) : Prop :=
  recommendationsForCoveredPlanning ∧ promotesLocalImplementation

/-- C-11.5, s. 119. -/
def BoroughWasteRemoval119 (municipalResidualMaterialsRemoval : Prop) : Prop :=
  municipalResidualMaterialsRemoval

/-- C-11.5, s. 120. -/
def BoroughDevelopmentAid120
    (bodyActiveInBorough qualifyingLocalDevelopmentMission followsCityDevelopmentPlan : Prop) : Prop :=
  bodyActiveInBorough ∧ qualifyingLocalDevelopmentMission ∧ followsCityDevelopmentPlan

/-- C-11.5, s. 121. -/
def BoroughRecreationJurisdiction121
    (parkOrCulturalOrRecreationalEquipmentAssignedUnder85 section120MunicipalPowersActPower : Prop) : Prop :=
  parkOrCulturalOrRecreationalEquipmentAssignedUnder85 ∧ ¬ section120MunicipalPowersActPower

/-- C-11.5, s. 122. -/
def BoroughRoadJurisdiction122
    (roadsUnderBoroughResponsibility coveredRoadTrafficOrParkingPower followsApplicableCityStandards : Prop) : Prop :=
  roadsUnderBoroughResponsibility ∧
    coveredRoadTrafficOrParkingPower ∧ followsApplicableCityStandards

/-- C-11.5, s. 123. -/
def AnnualBoroughAllotment123 (setByCity formulaIncludesEqualization : Prop) : Prop :=
  setByCity ∧ formulaIncludesEqualization

/-- C-11.5, s. 124. -/
def BoroughBudgetManagement124
    (managesBoroughAllotment compliesWithCityMinimumServiceStandards : Prop) : Prop :=
  managesBoroughAllotment ∧ compliesWithCityMinimumServiceStandards

/-- C-11.5, s. 125. -/
def BoroughTariff125
    (fixedAmountAdHocOrSubscription forCoveredUseOrBenefit : Prop) (otherBoroughRate ownBoroughRate : Nat) : Prop :=
  fixedAmountAdHocOrSubscription ∧ forCoveredUseOrBenefit ∧ otherBoroughRate ≤ ownBoroughRate

/-- C-11.5, s. 126. -/
def BoroughServiceIncreaseFunding126
    (moreServicesRequested cityGrantsRequest taxesOrCompensationOnEligibleBoroughProperty : Prop) : Prop :=
  moreServicesRequested ∧ cityGrantsRequest ∧ taxesOrCompensationOnEligibleBoroughProperty

/-- C-11.5, s. 127. -/
def CityCouncilMustAuthorizeAgreement127
    (agreementCommitsCityFundsBeyondFiscalYear exceptionByCityBylaw : Prop) : Prop :=
  agreementCommitsCityFundsBeyondFiscalYear ∧ ¬ exceptionByCityBylaw

/-- C-11.5, s. 128. -/
def MinisterMayRequireSectorApproval128
    (loanBylaw affectedOwnersInPartOfCityOnly : Prop) (theirRepayment totalRepayment : Nat) : Prop :=
  loanBylaw ∧
    affectedOwnersInPartOfCityOnly ∧ 0 < totalRepayment ∧ theirRepayment ≤ totalRepayment ∧ 3 * totalRepayment ≤ 4 * theirRepayment

/-- C-11.5, s. 128.1. -/
def DeemedQuarterAppropriation128_1
    (budgetNotAdoptedOnQuarterDate : Prop) (monthDay priorAppropriation quarterAmount : Nat) : Prop :=
  budgetNotAdoptedOnQuarterDate ∧
    monthDay ∈ [101, 401, 701, 1001] ∧ 4 * quarterAmount = priorAppropriation

/-- C-11.5, s. 129. -/
def LegacySector129 (territoryOfSection5Municipality forThisDivision : Prop) : Prop :=
  territoryOfSection5Municipality ∧ forThisDivision

/-- C-11.5, s. 129.1. -/
def DepartureFromOrdinaryRules129_1 (necessaryToApplyCoveredCharterProvision : Prop) : Prop :=
  necessaryToApplyCoveredCharterProvision

/-- C-11.5, s. 129.2. -/
def UpdatedBudgetForecast129_2
    (comparisonUnderDivision qualifyingStatementShowsNeedToUpdate filedBeforeNextYearBudget latestQualifyingStatement : Prop) : Prop :=
  comparisonUnderDivision ∧
    qualifyingStatementShowsNeedToUpdate ∧ filedBeforeNextYearBudget ∧ latestQualifyingStatement

/-- C-11.5, s. 130. -/
def TaxLimitationRoute130
    (imposesBusinessTax usesPropertyRateCap usesBusinessRateCap usesIndividualAbatement : Prop) : Prop :=
  (usesPropertyRateCap ∧ (imposesBusinessTax → usesBusinessRateCap)) ∨ usesIndividualAbatement

/-- C-11.5, s. 130.1. -/
def SectorPropertyIncreaseCap130_1
    (priorComparableTaxBurden currentComparableTaxBurden : Nat) : Prop :=
  100 * currentComparableTaxBurden ≤ 105 * priorComparableTaxBurden

/-- C-11.5, s. 130.2. -/
def SectorBusinessIncreaseCap130_2
    (priorComparableTaxRevenue currentComparableTaxRevenue : Nat) : Prop :=
  100 * currentComparableTaxRevenue ≤ 105 * priorComparableTaxRevenue

/-- C-11.5, s. 130.3. -/
def LowerIncreaseCap130_3
    (usesSection130_1Or130_2 onlyAppliesToAffectedSectorGroup : Prop) (capBasisPoints : Nat) : Prop :=
  usesSection130_1Or130_2 ∧ onlyAppliesToAffectedSectorGroup ∧ capBasisPoints < 500

/-- C-11.5, s. 130.4. -/
def AttributionLimit130_4 (increaseAttributedToCityConstitution : Prop) : Prop :=
  increaseAttributedToCityConstitution

/-- C-11.5, s. 130.5. -/
def AttributionRules130_5
    (usesSection130_1Or130_2 cityPrescribesAttributionRules compliesWithAnyGovernmentRegulation : Prop) : Prop :=
  usesSection130_1Or130_2 ∧ cityPrescribesAttributionRules ∧ compliesWithAnyGovernmentRegulation

/-- C-11.5, s. 130.7. -/
def IndividualAbatementCap130_7
    (eligibleUnitOrBusiness abatementRulesPrescribed : Prop) (priorBurden currentBurdenAfterAbatement : Nat) : Prop :=
  eligibleUnitOrBusiness ∧
    abatementRulesPrescribed ∧ 100 * currentBurdenAfterAbatement ≤ 105 * priorBurden

/-- C-11.5, s. 131. -/
def SectorPropertyDecreaseLimit131
    (citySetsSectorGroupPercentage : Prop) (priorBurden currentBurden capBasisPoints : Nat) : Prop :=
  citySetsSectorGroupPercentage ∧
    10000 * (priorBurden - currentBurden) ≤ capBasisPoints * priorBurden

/-- C-11.5, s. 131.1. -/
def SectorBusinessDecreaseLimit131_1
    (citySetsSectorGroupPercentage : Prop) (priorRevenue currentRevenue capBasisPoints : Nat) : Prop :=
  citySetsSectorGroupPercentage ∧
    10000 * (priorRevenue - currentRevenue) ≤ capBasisPoints * priorRevenue

/-- C-11.5, s. 131.2. -/
def SupplementRoute131_2
    (notUsingSectorDecreaseRoutes followsCitywidePercentageAndApplicableIndividualRules : Prop) : Prop :=
  notUsingSectorDecreaseRoutes ∧ followsCitywidePercentageAndApplicableIndividualRules

/-- C-11.5, s. 131.3. -/
def SectoralMunicipalTaxPowers131_3
    (powerFromF2_1DivisionIII_1 sectorSpecificImplementation : Prop) : Prop :=
  powerFromF2_1DivisionIII_1 ∧ sectorSpecificImplementation

/-- C-11.5, s. 131.5. -/
def HistoricalSectorBusinessTax131_5
    (businessTaxNotImposedCitywide imposedInSectorIn2001 imposedInSectorIn2002 : Prop) : Prop :=
  businessTaxNotImposedCitywide ∧ imposedInSectorIn2001 ∧ imposedInSectorIn2002

/-- C-11.5, s. 131.6. -/
def SectorPropertyTaxCredit131_6
    (qualifyingUnitInSector businessTaxEndsOrRevenueDrops precedingBusinessTaxInSectorButNotCitywide propertyTaxRevenueHigherBecauseOfBusinessTaxLoss : Prop) : Prop :=
  qualifyingUnitInSector ∧
    businessTaxEndsOrRevenueDrops ∧ precedingBusinessTaxInSectorButNotCitywide ∧ propertyTaxRevenueHigherBecauseOfBusinessTaxLoss

end QuebecLaw.QuebecCityCharter.Provisions151To200
