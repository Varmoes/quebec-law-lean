namespace QuebecLaw.OffHighwayVehicles.Provisions052To102

/-- V-1.3, s. 52. -/
def ordinaryOffHighwayProtectiveEquipmentSatisfied
    (adequateClothingAndEquipment vehicleOperator suitableFootwear helmetRequired compliantHelmet eyeProtectionSatisfied : Prop) : Prop :=
  adequateClothingAndEquipment ∧
    (vehicleOperator → suitableFootwear) ∧ (helmetRequired → compliantHelmet ∧ eyeProtectionSatisfied)

/-- V-1.3, s. 53. -/
def offHighwayWeightAndDimensionRegulationAuthority
    (concernsCoveredVehiclesOrTowedEquipment weightOrDimensions : Prop) : Prop :=
  concernsCoveredVehiclesOrTowedEquipment ∧ weightOrDimensions

/-- V-1.3, s. 54. -/
def ordinaryTrailVehicleClassAllowed
    (offHighwayVehicle maintenanceVehicle regulatoryException : Prop) : Prop :=
  offHighwayVehicle ∨ maintenanceVehicle ∨ regulatoryException

/-- V-1.3, s. 55. -/
def privateNonmunicipalOffTrailChapterRestrictionApplies
    (offTrail privateNonmunicipalLand provisionAmongRetainedSections : Prop) : Prop :=
  offTrail ∧ privateNonmunicipalLand ∧ ¬ provisionAmongRetainedSections

/-- V-1.3, s. 56. -/
def offHighwayVehicleSpecificationsRegulationAuthority
    (concernsCoveredVehicleOrEquipment statutorySpecificationSubject : Prop) : Prop :=
  concernsCoveredVehicleOrEquipment ∧ statutorySpecificationSubject

/-- V-1.3, s. 57. -/
def noncompliantOffHighwaySupplyProhibited
    (manufacturesSellsOrLeasesCoveredArticle articleFailsRequirements regulatoryException : Prop) : Prop :=
  manufacturesSellsOrLeasesCoveredArticle ∧ articleFailsRequirements ∧ ¬ regulatoryException

/-- V-1.3, s. 58. -/
def requiredOffHighwayVehicleLightsOn
    (requiredWhiteHeadlightsOn requiredRedTailLightsOn : Prop) : Prop :=
  requiredWhiteHeadlightsOn ∧ requiredRedTailLightsOn

/-- V-1.3, s. 59. -/
def offHighwayVisibilityEquipmentSatisfied
    (requiredDevicesProperlyInstalled accessibleAndFreeOfObstruction : Prop) : Prop :=
  requiredDevicesProperlyInstalled ∧ accessibleAndFreeOfObstruction

/-- V-1.3, s. 60. -/
def rotatingOrFlashingLightOperationProhibited
    (vehicleHasCoveredLights authorizedOfficerOrPersonnelOrOtherException : Prop) : Prop :=
  vehicleHasCoveredLights ∧ ¬ authorizedOfficerOrPersonnelOrOtherException

/-- V-1.3, s. 61. -/
def offHighwayBrakeSystemRequirementSatisfied
    (canStopInEmergency canHoldStationaryAsRequired : Prop) : Prop :=
  canStopInEmergency ∧ canHoldStationaryAsRequired

/-- V-1.3, s. 62. -/
def offHighwayHornUseSatisfied (useRestrained usedOnlyForSafety : Prop) : Prop :=
  useRestrained ∧ usedOnlyForSafety

/-- V-1.3, s. 63. -/
def offHighwayVehicleNoiseOperationProhibited
    (excessiveNoise unusualNoiseLikelyToDisturb : Prop) : Prop :=
  excessiveNoise ∨ unusualNoiseLikelyToDisturb

/-- V-1.3, s. 64. -/
def offHighwayExhaustRequirementSatisfied
    (vehicleLikelyNoisyOrPolluting exhaustWorkingAndCompliant : Prop) : Prop :=
  vehicleLikelyNoisyOrPolluting → exhaustWorkingAndCompliant

/-- V-1.3, s. 65. -/
def offHighwaySpeedometerRequirementSatisfied (vehicleHasWorkingSpeedometer : Prop) : Prop :=
  vehicleHasWorkingSpeedometer

/-- V-1.3, s. 66. -/
def offHighwayVehiclePartsSecure (bodyComponentsSecure accessoriesAndEquipmentSecure : Prop) : Prop :=
  bodyComponentsSecure ∧ accessoriesAndEquipmentSecure

/-- V-1.3, s. 67. -/
def offHighwayRepairOrModificationSatisfied
    (meetsOriginalSafetyRequirements modificationMayReduceStabilityOrBraking : Prop) : Prop :=
  meetsOriginalSafetyRequirements ∧ ¬ modificationMayReduceStabilityOrBraking

/-- V-1.3, s. 68. -/
def publicLandOffHighwayUseConditionsSatisfied
    (applicableEnactmentConditionsMet applicableRegulatoryAndLocalRestrictionsMet : Prop) : Prop :=
  applicableEnactmentConditionsMet ∧ applicableRegulatoryAndLocalRestrictionsMet

/-- V-1.3, s. 69. -/
def publicLandRoadTrailAuthorityAvailable
    (ministerResponsible authorizedClub prescribedPeriodAndConditionsMet : Prop) : Prop :=
  ministerResponsible ∧ authorizedClub ∧ prescribedPeriodAndConditionsMet

/-- V-1.3, s. 69.1. -/
def publicHighwayAdjacentTrailAuthorityAvailable
    (maintenanceAuthorityAuthorized club eligiblePartOutsideRoadwayShoulderAndDitch conditionsMet : Prop) : Prop :=
  maintenanceAuthorityAuthorized ∧
    club ∧ eligiblePartOutsideRoadwayShoulderAndDitch ∧ conditionsMet

/-- V-1.3, s. 70. -/
def offRoadPrivateLandDrivingAuthorized
    (ownerExpresslyAuthorizes lesseeExpresslyAuthorizesWhereApplicable : Prop) : Prop :=
  ownerExpresslyAuthorizes ∧ lesseeExpresslyAuthorizesWhereApplicable

/-- V-1.3, s. 71. -/
def trailClubRestrictionApplies
    (validClubRestriction trailPartOnPrivateRoad qualifiedEmergencyOrRegulatoryException : Prop) : Prop :=
  validClubRestriction ∧ ¬ trailPartOnPrivateRoad ∧ ¬ qualifiedEmergencyOrRegulatoryException

/-- V-1.3, s. 72. -/
def nonVehicleTrailCrossingAllowed
    (crossesSafelyAndDirectly avoidsTrafficInterference : Prop) : Prop :=
  crossesSafelyAndDirectly ∧ avoidsTrafficInterference

/-- V-1.3, s. 73. -/
def necessaryWorkerOffHighwayRoadwayUseWithinLimit
    (workerNeedsVehicleForCurrentWork : Prop) (roadwayMetres : Nat) : Prop :=
  workerNeedsVehicleForCurrentWork ∧ roadwayMetres ≤ 1000

/-- V-1.3, s. 74. -/
def ordinaryTrailDistanceMinimumMet (laidOutBefore2012 : Bool) (distanceMetres : Nat) : Prop :=
  (if laidOutBefore2012 then 30 else 100) ≤ distanceMetres

/-- V-1.3, s. 75. -/
def ordinaryOffHighwayHoursAllowed (minutesAfterMidnight : Nat) : Prop :=
  360 ≤ minutesAfterMidnight ∧ minutesAfterMidnight ≤ 1440

/-- V-1.3, s. 76. -/
def offHighwayAuthorizationDoesNotDisplaceOtherLaws
    (authorizedUnderThisAct competentAuthorityOrClubRestrictionApplies : Prop) : Prop :=
  authorizedUnderThisAct ∧ competentAuthorityOrClubRestrictionApplies

/-- V-1.3, s. 77. -/
def trailFeeAndRestrictionNoticeDutySatisfied
    (trailAccessBylawImposesFeesOrConditions visiblyPostedAtAccess publishedByOtherAppropriateMeans copyGivenAtFeePayment : Prop) : Prop :=
  trailAccessBylawImposesFeesOrConditions → visiblyPostedAtAccess ∧
    publishedByOtherAppropriateMeans ∧ copyGivenAtFeePayment

/-- V-1.3, s. 78. -/
def stateLandOffTrailCivilActionBarApplies
    (harmFromCoveredVehicleOperation offTrailOnStateLand derivesFromListedAreaFault : Prop) : Prop :=
  harmFromCoveredVehicleOperation ∧ offTrailOnStateLand ∧ derivesFromListedAreaFault

/-- V-1.3, s. 79. -/
def trailLayoutAuthorizationSatisfied
    (privateLand ownerExpressConsent publicLand competentPublicAuthorityExpressConsent intersectsHighway maintenanceAuthorityExpressConsent : Prop) : Prop :=
  (privateLand → ownerExpressConsent) ∧
    (publicLand → competentPublicAuthorityExpressConsent) ∧ (intersectsHighway → maintenanceAuthorityExpressConsent)

/-- V-1.3, s. 80. -/
def privateTrailLandownerOrLesseeActionBarApplies
    (authorizedTrailClub coveredDamageFromTrailUse intentionalOrGrossFault : Prop) : Prop :=
  authorizedTrailClub ∧ coveredDamageFromTrailUse ∧ ¬ intentionalOrGrossFault

/-- V-1.3, s. 81. -/
def offHighwaySignInterpretedUnderMinisterialRegulation
    (signInAreaCoveredByAct meaningAscribedByRegulation : Prop) : Prop :=
  signInAreaCoveredByAct ∧ meaningAscribedByRegulation

/-- V-1.3, s. 82. -/
def trailSignStandardEstablishedAndPublished
    (ministerEstablished standardPublishedInMinisterialDocument : Prop) : Prop :=
  ministerEstablished ∧ standardPublishedInMinisterialDocument

/-- V-1.3, s. 83. -/
def offHighwayClubSignPurposeAllowed
    (coveredClub statutorySignPurpose appropriateSign : Prop) : Prop :=
  coveredClub ∧ statutorySignPurpose ∧ appropriateSign

/-- V-1.3, s. 84. -/
def trailSignInstallationAuthority
    (responsibleClub publicAuthorityWithSeparateStatutoryPower : Prop) : Prop :=
  responsibleClub ∨ publicAuthorityWithSeparateStatutoryPower

/-- V-1.3, s. 85. -/
def trailSignInstallationConsentSatisfied
    (installedOnTrail clubAuthorized statutoryException : Prop) : Prop :=
  installedOnTrail → clubAuthorized ∨ statutoryException

/-- V-1.3, s. 86. -/
def publiclyAccessiblePrivateTrailSignConforms
    (coveredArea signsConformToApplicableStandards : Prop) : Prop :=
  coveredArea → signsConformToApplicableStandards

/-- V-1.3, s. 87. -/
def offHighwaySignComplianceDuty (signErectedUnderAct : Prop) : Prop :=
  signErectedUnderAct

/-- V-1.3, s. 88. -/
def offHighwaySignInterferenceProhibited (conformingSign prohibitedInterference : Prop) : Prop :=
  conformingSign ∧ prohibitedInterference

/-- V-1.3, s. 89. -/
def trailClubLayoutSignsAndMaintenanceSatisfied
    (clubOperatesTrail laysOut signs maintains : Prop) : Prop :=
  clubOperatesTrail → laysOut ∧ signs ∧ maintains

/-- V-1.3, s. 90. -/
def trailClubAnnualInsuranceDutySatisfied
    (clubLaysOutOrOperates insuredForPrescribedAmount : Prop) : Prop :=
  clubLaysOutOrOperates → insuredForPrescribedAmount

/-- V-1.3, s. 91. -/
def offHighwayOffenceRegulationAuthority
    (competentRegulationMaker designatedCoveredRegulationProvision : Prop) : Prop :=
  competentRegulationMaker ∧ designatedCoveredRegulationProvision

/-- V-1.3, s. 92. -/
def offHighwayRegulatoryDistinctionAuthorized (distinctionConsideredUseful : Prop) : Prop :=
  distinctionConsideredUseful

/-- V-1.3, s. 93. -/
def offHighwayPilotDurationSatisfied
    (initialYears extraYears : Nat) (ministerFindsExtensionNecessary : Prop) : Prop :=
  initialYears ≤ 3 ∧ extraYears ≤ 2 ∧ (0 < extraYears → ministerFindsExtensionNecessary)

/-- V-1.3, s. 94. -/
def regionalBylawCopyToMinisterTimely (daysSincePassage : Nat) : Prop :=
  daysSincePassage ≤ 15

/-- V-1.3, s. 95. -/
def localDistanceBylawConsultationSatisfied
    (publicMeetingHeld opportunityToHearAndAnswer acceptsWrittenObservationsThroughDay15 : Prop) : Prop :=
  publicMeetingHeld ∧ opportunityToHearAndAnswer ∧ acceptsWrittenObservationsThroughDay15

/-- V-1.3, s. 96. -/
def ministerMayRemoveNoncompliantTrailSign
    (coveredNoncompliance notifiedCorrectiveNotice ignoredWithinTime : Prop) : Prop :=
  coveredNoncompliance ∧ notifiedCorrectiveNotice ∧ ignoredWithinTime

/-- V-1.3, s. 97. -/
def trailSecurityOfficerQualificationGate
    (recruitedByClubAndQualified designatedUnderIndigenousAgreement : Prop) : Prop :=
  recruitedByClubAndQualified ∨ designatedUnderIndigenousAgreement

/-- V-1.3, s. 98. -/
def offHighwayPremisesDocumentInspectionGate
    (peaceOfficerOrAppointedInspector reasonableTime nonDwellingPremises eligibleClubOrLessor recordsAboutStatutoryObligations : Prop) : Prop :=
  peaceOfficerOrAppointedInspector ∧
    reasonableTime ∧ nonDwellingPremises ∧ eligibleClubOrLessor ∧ recordsAboutStatutoryObligations

/-- V-1.3, s. 99. -/
def offHighwayEvidenceSeizureAuthorized
    (peaceOfficer actingDuringVerification reasonableGroundsOfOffence itemMayBeEvidence : Prop) : Prop :=
  peaceOfficer ∧ actingDuringVerification ∧ reasonableGroundsOfOffence ∧ itemMayBeEvidence

/-- V-1.3, s. 100. -/
def offHighwayVehicleImpoundmentAuthorized
    (qualifiedOfficial statutoryVerificationConditions aimsToStopOffence : Prop) : Prop :=
  qualifiedOfficial ∧ statutoryVerificationConditions ∧ aimsToStopOffence

/-- V-1.3, s. 101. -/
def trailSecurityOfficerCannotArrestOrSearch
    (actingAsTrailSecurityOfficer coveredArrestOrSearch : Prop) : Prop :=
  actingAsTrailSecurityOfficer ∧ coveredArrestOrSearch

end QuebecLaw.OffHighwayVehicles.Provisions052To102
