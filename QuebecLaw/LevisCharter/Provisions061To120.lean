namespace QuebecLaw.LevisCharter.Provisions061To120

/-- C-11.2, s. 54: Standing list of cultural actors is one council function. -/
def LevisArtsCouncilCulturalListDutySatisfied (maintainsPermanentListOfEligibleCulturalActors : Prop) : Prop :=
  maintainsPermanentListOfEligibleCulturalActors

/-- C-11.2, s. 55: Establishment by-law sets membership size, qualifications and terms. -/
def LevisArtsCouncilBylawMembershipTermsSatisfied (setsMemberCount qualificationsSet termLengthsSet : Prop) : Prop :=
  setsMemberCount ∧ qualificationsSet ∧ termLengthsSet

/-- C-11.2, s. 56: Citizenship and domicile required for members. -/
def LevisArtsCouncilMemberCitizenshipAndDomicileGate (canadianCitizen domiciledInCity : Prop) : Prop :=
  canadianCitizen ∧ domiciledInCity

/-- C-11.2, s. 57: Authorized official expenses reimbursable. -/
def LevisArtsCouncilMemberExpenseReimbursementEntitlement (authorizedByArtsCouncil incurredPerformingCoveredFunctions : Prop) : Prop :=
  authorizedByArtsCouncil ∧ incurredPerformingCoveredFunctions

/-- C-11.2, s. 58: May retain personnel needed by arts council. -/
def LevisArtsCouncilPersonnelRetentionAvailable (servicesNeededByArtsCouncil : Prop) : Prop :=
  servicesNeededByArtsCouncil

/-- C-11.2, s. 59: Municipal auditor reports within 120 days after fiscal year end. -/
def LevisArtsCouncilFiscalAuditTimingSatisfied (cityAuditedArtsCouncilStatements deliveredRequiredReport : Prop) (daysAfterFiscalYearEnd : Nat) : Prop :=
  cityAuditedArtsCouncilStatements ∧ deliveredRequiredReport ∧ daysAfterFiscalYearEnd ≤ 120

/-- C-11.2, s. 60: Special fund under arts council treasurer custody. -/
def LevisArtsCouncilSpecialFundCustodySatisfied (specialFundProvided inCustodyOfArtsCouncilTreasurer : Prop) : Prop :=
  specialFundProvided ∧ inCustodyOfArtsCouncilTreasurer

/-- C-11.2, s. 61: Gifts, legacies and grants comprise one fund source. -/
def LevisArtsCouncilFundCoveredGiftSource (giftLegacyOrGrantMadeToArtsCouncil : Prop) : Prop :=
  giftLegacyOrGrantMadeToArtsCouncil

/-- C-11.2, s. 62: Fund limited to approved-purpose grants and administrative costs. -/
def LevisArtsCouncilFundUsePermitted (grantRecommendedByArtsCouncil administrationCostOfArtsCouncil : Prop) : Prop :=
  grantRecommendedByArtsCouncil ∨ administrationCostOfArtsCouncil

/-- C-11.2, s. 63: Other municipal territory within radius and operative transmitted resolution. -/
def LevisArtsCouncilOtherMunicipalJurisdictionGate (sphereWithinFiftyKilometres municipalResolutionTransmitted resolutionStillInForce : Prop) : Prop :=
  sphereWithinFiftyKilometres ∧ municipalResolutionTransmitted ∧ resolutionStillInForce

/-- C-11.2, s. 64: City fixes annual contribution for covered municipality. -/
def LevisArtsCouncilOtherMunicipalityContributionFixingDutyApplies (artsCouncilHasJurisdictionUnder63 : Prop) : Prop :=
  artsCouncilHasJurisdictionUnder63

/-- C-11.2, s. 65: Covered municipality authorized and required to pay fixed contribution. -/
def LevisArtsCouncilOtherMunicipalityContributionRequired (jurisdictionUnder63 annualContributionFixedUnder64 : Prop) : Prop :=
  jurisdictionUnder63 ∧ annualContributionFixedUnder64

/-- C-11.2, s. 66: The division treats covered municipal territory as within city territory. -/
def LevisArtsCouncilCityTerritoryDeemingApplies (municipalityWithinArtsCouncilJurisdictionUnder63 : Prop) : Prop :=
  municipalityWithinArtsCouncilJurisdictionUnder63

/-- C-11.2, s. 67: Ordinary powers and obligations of local municipality subject to charter and order. -/
def LevisGeneralLocalJurisdictionApplies (matterWithinGeneralLocalJurisdiction charterOrOrderDisplaces : Prop) : Prop :=
  matterWithinGeneralLocalJurisdiction ∧ ¬ charterOrOrderDisplaces

/-- C-11.2, s. 67.1: City council exclusively submits covered referendum question. -/
def LevisCityCouncilExclusiveQuestionSubmissionGate (questionConcernsCityOrBoroughJurisdiction procedureUnderElectionAct517 : Prop) : Prop :=
  questionConcernsCityOrBoroughJurisdiction ∧ procedureUnderElectionAct517

/-- C-11.2, s. 68: Delegation by two-thirds by-law excludes borrowing and taxation. -/
def LevisCityPowerDelegationToBoroughBylawGate (adoptedByBylaw cityJurisdiction borrowingOrTaxingPower : Prop) (members votesFor : Nat) : Prop :=
  adoptedByBylaw ∧ cityJurisdiction ∧ ¬ borrowingOrTaxingPower ∧ 2 * members ≤ 3 * votesFor

/-- C-11.2, s. 69: City–borough service effective upon accepting resolution. -/
def LevisCityBoroughServiceResolutionEffective (serviceRelatesToReceivingCouncilJurisdiction offeredByResolution acceptedByReceivingCouncilResolution : Prop) : Prop :=
  serviceRelatesToReceivingCouncilJurisdiction ∧ offeredByResolution ∧ acceptedByReceivingCouncilResolution

/-- C-11.2, s. 69.1: Inter-borough service offer becomes effective upon acceptance. -/
def LevisInterBoroughServiceResolutionEffective (serviceRelatesToReceivingBoroughJurisdiction offeredByResolution acceptedByResolution : Prop) : Prop :=
  serviceRelatesToReceivingBoroughJurisdiction ∧ offeredByResolution ∧ acceptedByResolution

/-- C-11.2, s. 69.2: Claim for grant used for other purpose. -/
def LevisMisappliedNonprofitGrantRecoveryAvailable (recipientNonprofit divertedGrantPurpose : Prop) : Prop :=
  recipientNonprofit ∧ divertedGrantPurpose

/-- C-11.2, s. 70: City by-law prevails over incompatible borough by-law. -/
def LevisCityBylawPrevailsOverIncompatibleBoroughBylaw (incompatibleProvisions : Prop) : Prop :=
  incompatibleProvisions

/-- C-11.2, s. 71: Special fields subject to charter or enabling order. -/
def LevisCitySpecialJurisdictionAvailable (fieldListed authorizedByActOrSection9Order : Prop) : Prop :=
  fieldListed ∧ authorizedByActOrSection9Order

/-- C-11.2, s. 72: Each borough assigned officer for permits and certificates. -/
def LevisBoroughPermitOfficerRequired (isCityBorough : Prop) : Prop :=
  isCityBorough

/-- C-11.2, s. 73: Territorial plan and specified development objectives. -/
def LevisTerritorialDevelopmentPlanContentsGate (preparedTerritorialPlan includesCommunityEconomicCulturalAndSocialObjectives : Prop) : Prop :=
  preparedTerritorialPlan ∧ includesCommunityEconomicCulturalAndSocialObjectives

/-- C-11.2, s. 74: City identifies parks and equipment by competent council. -/
def LevisParkAndCulturalFacilityAllocationDutySatisfied (identifiesCityAuthorityAssets identifiesBoroughAuthorityAssets : Prop) : Prop :=
  identifiesCityAuthorityAssets ∧ identifiesBoroughAuthorityAssets

/-- C-11.2, s. 81: Social housing fund and annual contribution floor. -/
def LevisSocialHousingFundContributionSatisfied (fundEstablished : Prop) (annualContribution basicRequiredContribution : Nat) : Prop :=
  fundEstablished ∧ basicRequiredContribution ≤ annualContribution

/-- C-11.2, s. 82: City identifies arterial roads and borough system roads. -/
def LevisRoadJurisdictionIdentificationSatisfied (identifiedArterialRoads identifiedBoroughSystemRoads : Prop) : Prop :=
  identifiedArterialRoads ∧ identifiedBoroughSystemRoads

/-- C-11.2, s. 83: Local tourism promotion and hospitality authority. -/
def LevisLocalTourismAuthorityAvailable (tourismPromotionOrHospitality withinCityTerritory : Prop) : Prop :=
  tourismPromotionOrHospitality ∧ withinCityTerritory

/-- C-11.2, s. 84: Borough may advise city on enumerated subjects. -/
def LevisBoroughAdviceToCityCouncilAvailable (opinionOrRecommendation concernsListedSubject : Prop) : Prop :=
  opinionOrRecommendation ∧ concernsListedSubject

/-- C-11.2, s. 85: Borough special jurisdiction limited to prescribed fields and extent. -/
def LevisBoroughSpecialJurisdictionGate (listedField withinCharterOrSection9Order : Prop) : Prop :=
  listedField ∧ withinCharterOrSection9Order

/-- C-11.2, s. 86: Public consultation meeting required in each concerned borough. -/
def LevisPlanningConsultationBoroughMeetingDutyApplies (draftBylawConcernsBorough : Prop) : Prop :=
  draftBylawConcernsBorough

/-- C-11.2, s. 87: Borough may establish committee under adapted Planning Act rules. -/
def LevisBoroughAdvisoryPlanningCommitteeAvailable (boroughCouncil followsAdaptedPlanningActRules : Prop) : Prop :=
  boroughCouncil ∧ followsAdaptedPlanningActRules

/-- C-11.2, s. 88: Committee prerequisite for minor-exemption by-law. -/
def LevisBoroughMinorPlanningExemptionsBylawAvailable (boroughHasAdvisoryPlanningCommittee : Prop) : Prop :=
  boroughHasAdvisoryPlanningCommittee

/-- C-11.2, s. 89: Borough contributes recommendations to planning process. -/
def LevisBoroughFireSafetyPlanParticipationRequired (preparingAmendingOrRevisingFireSafetyCoverPlan : Prop) : Prop :=
  preparingAmendingOrRevisingFireSafetyCoverPlan

/-- C-11.2, s. 90: Borough exercises city's jurisdiction for residual materials removal. -/
def LevisBoroughResidualMaterialRemovalJurisdictionApplies (residualMaterialsRemoval : Prop) : Prop :=
  residualMaterialsRemoval

/-- C-11.2, s. 91: Financial support for qualifying development despite Municipal Aid Prohibition Act. -/
def LevisBoroughLocalDevelopmentFinancialSupportAvailable (bodyActiveInBorough qualifyingDevelopmentMission followsCityDevelopmentPlan : Prop) : Prop :=
  bodyActiveInBorough ∧ qualifyingDevelopmentMission ∧ followsCityDevelopmentPlan

/-- C-11.2, s. 92: Borough exercises authority over allocated parks and facilities. -/
def LevisBoroughParksEquipmentJurisdictionApplies (parkOrCulturalRecreationalEquipmentAllocatedToBoroughUnder74 : Prop) : Prop :=
  parkOrCulturalRecreationalEquipmentAllocatedToBoroughUnder74

/-- C-11.2, s. 93: Assigned roads and compliance with manner of exercising power. -/
def LevisBoroughRoadAuthorityGate (roadAssignedToBoroughUnder82Bylaw mannerConsistentWithCityRequirements : Prop) : Prop :=
  roadAssignedToBoroughUnder82Bylaw ∧ mannerConsistentWithCityRequirements

/-- C-11.2, s. 94: Annual allotment based on formula with equalization. -/
def LevisBoroughAnnualAllocationFormulaDutySatisfied (setsAllocationUnderFormula formulaIncludesEqualizationElements : Prop) : Prop :=
  setsAllocationUnderFormula ∧ formulaIncludesEqualizationElements

/-- C-11.2, s. 95: Borough manages allotment subject to city minimum standards. -/
def LevisBoroughAllotmentManagementStandardsSatisfied (managedByBoroughCouncil conformsToCityMinimumStandards : Prop) : Prop :=
  managedByBoroughCouncil ∧ conformsToCityMinimumStandards

/-- C-11.2, s. 96: No excess charge on residents and ratepayers from other boroughs. -/
def LevisBoroughTariffAmountNondiscriminationGate (chargesOtherBoroughResidentOrRatepayer : Prop) (externalCharge ownBoroughCharge : Nat) : Prop :=
  chargesOtherBoroughResidentOrRatepayer → externalCharge ≤ ownBoroughCharge

/-- C-11.2, s. 97: Borough may request additional service funding. -/
def LevisBoroughAdditionalFundingRequestAvailable (boroughSeeksHigherServiceLevel : Prop) : Prop :=
  boroughSeeksHigherServiceLevel

/-- C-11.2, s. 98: City approval for multi-year borough funding agreement. -/
def LevisBoroughMultiyearCommitmentCityApprovalRequired (agreementCommitsCityFunds extendsBeyondAgreementFiscalYear : Prop) : Prop :=
  agreementCommitsCityFunds ∧ extendsBeyondAgreementFiscalYear

/-- C-11.2, s. 99: Exemption from voter approval for prescribed loan by-law subjects. -/
def LevisPermanentWorksLoanBylawVoterApprovalExemptionGate (qualifyingPermanentWorksOrNecessaryAcquisition : Prop) : Prop :=
  qualifyingPermanentWorksOrNecessaryAcquisition

/-- C-11.2, s. 100: Each predecessor municipal territory counts as a sector. -/
def LevisTaxTransitionSectorDefinitionApplies (territoryOfPredecessorMunicipalityListedInSection5 : Prop) : Prop :=
  territoryOfPredecessorMunicipalityListedInSection5

/-- C-11.2, s. 100.1: Ordinary local tax rules apply subject to exceptions. -/
def LevisUniformLocalTaxRulesOrdinaryApplication (applicableLocalMunicipalityTaxRule statutoryExceptionApplies : Prop) : Prop :=
  applicableLocalMunicipalityTaxRule ∧ ¬ statutoryExceptionApplies

/-- C-11.2, s. 100.2: Identifies comparisons subject to transitional revenue rules. -/
def LevisTaxTransitionRevenueComparisonGate (comparisonRequiredUnderDivision comparesCoveredCityOrPredecessorRevenues : Prop) : Prop :=
  comparisonRequiredUnderDivision ∧ comparesCoveredCityOrPredecessorRevenues

/-- C-11.2, s. 101: Choose rate-limitation route or abatement route. -/
def LevisTaxTransitionPowerElectionSatisfied (usesRateLimitation businessTaxImposed usesBusinessRateLimitation usesAbatement : Prop) : Prop :=
  (usesRateLimitation ∧ (businessTaxImposed → usesBusinessRateLimitation) ∧ ¬ usesAbatement) ∨ (usesAbatement ∧ ¬ usesRateLimitation ∧ ¬ usesBusinessRateLimitation)

/-- C-11.2, s. 101.1: Ordinary five-percent cap on qualifying aggregate property-tax burden. -/
def LevisOrdinarySectorPropertyTaxBurdenCapSatisfied (priorBurden currentBurden : Nat) : Prop :=
  100 * currentBurden ≤ 105 * priorBurden

/-- C-11.2, s. 101.2: Ordinary five-percent cap on sector business-tax revenues. -/
def LevisOrdinarySectorBusinessTaxRevenueCapSatisfied (priorRevenue currentRevenue : Nat) : Prop :=
  100 * currentRevenue ≤ 105 * priorRevenue

/-- C-11.2, s. 101.3: Alternative maximum must be under five percent and limited to concerned group. -/
def LevisAlternativeSectorIncreaseCapAvailable (usesRateLimitPower sameSectorGroupOnly : Prop) (capBasisPoints : Nat) : Prop :=
  usesRateLimitPower ∧ sameSectorGroupOnly ∧ capBasisPoints < 500

/-- C-11.2, s. 101.4: Cap applies only to increase attributable to constitution when causes differ. -/
def LevisTaxIncreaseCapLimitedToConstitutionPortion (increaseNotSolelyCausedByCityConstitution : Prop) : Prop :=
  increaseNotSolelyCausedByCityConstitution

/-- C-11.2, s. 101.5: City prescribes method to determine increase. -/
def LevisTaxIncreaseDeterminationRulesRequired (usesSection101Point1Or101Point2Powers : Prop) : Prop :=
  usesSection101Point1Or101Point2Powers

/-- C-11.2, s. 101.7: Ordinary five-percent ceiling for individual unit or establishment under abatement. -/
def LevisOrdinaryIndividualTaxAbatementCapSatisfied (priorBurden burdenAfterAbatement : Nat) : Prop :=
  100 * burdenAfterAbatement ≤ 105 * priorBurden

end QuebecLaw.LevisCharter.Provisions061To120
