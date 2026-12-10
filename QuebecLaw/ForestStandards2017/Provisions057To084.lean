namespace QuebecLaw.ForestStandards2017.Provisions057To084

/-- O.C. 473-2017, s. 57. Preservation duty and public utility exception. -/
def habitatLinkingStripPreservationComplies (coveredLinkingStrip adjacentStandsBelowRequiredHeight
    publicUtilityPermitException stripPreservedIntact : Prop) (verifiedOriginalEditionApplies : Prop) :
    Prop :=
  verifiedOriginalEditionApplies ∧ ((coveredLinkingStrip ∧ adjacentStandsBelowRequiredHeight ∧ ¬
    publicUtilityPermitException) → stripPreservedIntact)

/-- O.C. 473-2017, s. 58. December 1 to May 1 road-work bar and permit route. -/
def deerYardSeasonalRoadWorkProhibited (roadConstructionImprovementOrRepair inDeerYard
    withinProhibitedSeason eligibleDevelopmentPermit wildlifeMinisterConsultedBeforeIssuance : Prop)
    (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (roadConstructionImprovementOrRepair ∧ inDeerYard ∧
    withinProhibitedSeason ∧ ¬ (eligibleDevelopmentPermit ∧ wildlifeMinisterConsultedBeforeIssuance))

/-- O.C. 473-2017, s. 59. Habitat activity bar and three authorization routes. -/
def caribouHabitatDevelopmentProhibited (developmentInCoveredHabitat
    environmentalCertificateAuthorization ministerialAuthorizationAfterConsultation
    statutoryRoadAuthorization : Prop) (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (developmentInCoveredHabitat ∧ ¬
    (environmentalCertificateAuthorization ∨ ministerialAuthorizationAfterConsultation ∨
    statutoryRoadAuthorization))

/-- O.C. 473-2017, s. 60. One-kilometre setback duty for covered roads. -/
def caribouHabitatRoadSetbackComplies (coveredRoadInRecoveryPlanZone prescribedSetbackMet : Prop)
    (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (coveredRoadInRecoveryPlanZone → prescribedSetbackMet)

/-- O.C. 473-2017, s. 61. End-of-activity road closure and integrated plan duties. -/
def caribouHabitatRoadClosurePlanComplies (qualifyingRoad closingAndReturnRequiredAtEnd
    planIdentifiesRoadAndRequiredClosureInformation : Prop) (verifiedOriginalEditionApplies : Prop) :
    Prop :=
  verifiedOriginalEditionApplies ∧ (qualifyingRoad → closingAndReturnRequiredAtEnd ∧
    planIdentifiesRoadAndRequiredClosureInformation)

/-- O.C. 473-2017, s. 62. Chapter scope and retained sandpit provisions. -/
def forestRoadChapterApplies (forestRoadWithinCoveredTerritory excludedMinisterManagedRoad
    sandpitProvision118Through123 : Prop) (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (forestRoadWithinCoveredTerritory ∧ (¬ excludedMinisterManagedRoad ∨
    sandpitProvision118Through123))

/-- O.C. 473-2017, s. 63. Waste collection and destination duty. -/
def forestRoadWorkWasteDutyComplies (coveredRoadWork nonexcludedResidualMaterial
    collectedAndSentToAppropriateNonForestSite : Prop) (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ ((coveredRoadWork ∧ nonexcludedResidualMaterial) →
    collectedAndSentToAppropriateNonForestSite)

/-- O.C. 473-2017, s. 64. Prompt reinstatement obligation and vehicle class standard. -/
def damagedForestRoadRepairDutyComplies (authorizedForestDevelopmentCausedDamageOrUnusability
    promptlyRestoredUsabilityForRoadClass : Prop) (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (authorizedForestDevelopmentCausedDamageOrUnusability →
    promptlyRestoredUsabilityForRoadClass)

/-- O.C. 473-2017, s. 65. Seven-day advance written notice and required particulars. -/
def forestRoadRepairNoticeTimely (daysBeforeWork : Nat) (writtenNoticeToMinister
    containsDescriptionLocationAndStartDate : Prop) (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (writtenNoticeToMinister ∧ containsDescriptionLocationAndStartDate ∧
    7 ≤ daysBeforeWork)

/-- O.C. 473-2017, s. 66. Construction or improvement bar subject to applicable Q-2 certificate. -/
def lakeCrossingRoadWorkProhibited (roadConstructionOrImprovementToCrossLake
    authorizedByQualifyingEnvironmentalCertificate : Prop) (verifiedOriginalEditionApplies : Prop) :
    Prop :=
  verifiedOriginalEditionApplies ∧ (roadConstructionOrImprovementToCrossLake ∧ ¬
    authorizedByQualifyingEnvironmentalCertificate)

/-- O.C. 473-2017, s. 67. Departure prerequisites. -/
def protectedEnvironmentRoadSetbackDepartureCore (physicalLayoutMakesSetbacksImpossible
    authorizedUnderActOrInstrument writtenJustificationAndProtectiveAlternatives : Prop)
    (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (physicalLayoutMakesSetbacksImpossible ∧
    authorizedUnderActOrInstrument ∧ writtenJustificationAndProtectiveAlternatives)

/-- O.C. 473-2017, s. 68. Exception requiring every statutory condition. -/
def protectedEnvironmentRoadRepairExceptionCore (roadAndEnvironmentCovered allSixRepairConditionsMet :
    Prop) (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (roadAndEnvironmentCovered ∧ allSixRepairConditionsMet)

/-- O.C. 473-2017, s. 69. Reference points for setback measurements. -/
def protectedEnvironmentRoadDistanceReferenceComplies (distanceUnder67Or68FirstParagraph
    usesPrescribedEnvironmentalLimit usesNearestEmbankmentFoot : Prop) (verifiedOriginalEditionApplies :
    Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (distanceUnder67Or68FirstParagraph → usesPrescribedEnvironmentalLimit
    ∧ usesNearestEmbankmentFoot)

/-- O.C. 473-2017, s. 70. Departure against basic prohibition. -/
def openPeatBogRoadDepartureCore (physicalLayoutPreventsAlternativeRoadLocation
    authorizedUnderActOrInstrument writtenJustificationAndProtectiveAlternatives : Prop)
    (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (physicalLayoutPreventsAlternativeRoadLocation ∧
    authorizedUnderActOrInstrument ∧ writtenJustificationAndProtectiveAlternatives)

/-- O.C. 473-2017, s. 71. Specific maximum in whole metres. -/
def protectedForestRoadRightOfWayLimitComplies (widthInMetres : Nat) (withinProtectedSugarBushOrDeerYard
    : Prop) (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (withinProtectedSugarBushOrDeerYard → widthInMetres ≤ 20)

/-- O.C. 473-2017, s. 72. Soil-removal width cap. -/
def forestRoadSoilExcavationWidthComplies (coveredWork soilRemovalWithinRightOfWayWidth : Prop)
    (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (coveredWork → soilRemovalWithinRightOfWayWidth)

/-- O.C. 473-2017, s. 73. Prompt stabilization duty. -/
def forestRoadStabilizationDutyComplies (coveredWork riskOfSedimentInProtectedEnvironment
    promptlyStabilized : Prop) (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ ((coveredWork ∧ riskOfSedimentInProtectedEnvironment) →
    promptlyStabilized)

/-- O.C. 473-2017, s. 74. Drainage and cross-road flow outcomes. -/
def forestRoadNaturalDrainageDutyComplies (coveredRoadAndWork
    naturalDrainageAndNormalCrossRoadFlowMaintained : Prop) (verifiedOriginalEditionApplies : Prop) :
    Prop :=
  verifiedOriginalEditionApplies ∧ (coveredRoadAndWork →
    naturalDrainageAndNormalCrossRoadFlowMaintained)

/-- O.C. 473-2017, s. 75. Surface runoff obligation and permitted destination. -/
def forestRoadSurfaceRunoffDutyComplies (coveredRoadAndWork
    runoffDischargedToQualifyingVegetationOutsideRoadwayAndShoulders : Prop)
    (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (coveredRoadAndWork →
    runoffDischargedToQualifyingVegetationOutsideRoadwayAndShoulders)

/-- O.C. 473-2017, s. 76. Ordinary embankment runoff duty. -/
def forestRoadEmbankmentRunoffDutyComplies (coveredRoadAndWork
    regularDiversionOutsideRightOfWayToQualifyingVegetation : Prop) (verifiedOriginalEditionApplies :
    Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (coveredRoadAndWork →
    regularDiversionOutsideRightOfWayToQualifyingVegetation)

/-- O.C. 473-2017, s. 77. Runoff control outcome. -/
def forestTrailRunoffDutyComplies (fellingOrHaulingTrailChannelsWaterToHydrographicSystem
    runoffPreventedAndDivertedToQualifyingVegetation : Prop) (verifiedOriginalEditionApplies : Prop) :
    Prop :=
  verifiedOriginalEditionApplies ∧ (fellingOrHaulingTrailChannelsWaterToHydrographicSystem →
    runoffPreventedAndDivertedToQualifyingVegetation)

/-- O.C. 473-2017, s. 78. Ecotone and default legal reference points for sections 75, 76(1), and 77. -/
def forestRoadRunoffSetbackMeasurementComplies (riparianEcotonePresent measuredFromFarEcotoneLimit
    measuredFromOtherwisePrescribedLimit : Prop) (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ ((riparianEcotonePresent → measuredFromFarEcotoneLimit) ∧ (¬
    riparianEcotonePresent → measuredFromOtherwisePrescribedLimit))

/-- O.C. 473-2017, s. 79. Drainage dimensions and flow as external compliance facts. -/
def forestRoadDrainageChannelDutyComplies (coveredDrainageChannel meetsPrescribedDimensions
    avoidsObstructionAndMaintainsFreeFlow : Prop) (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (coveredDrainageChannel → meetsPrescribedDimensions ∧
    avoidsObstructionAndMaintainsFreeFlow)

/-- O.C. 473-2017, s. 80. Protection and sediment duties. -/
def forestRoadMaintenanceEnvironmentalDutyComplies (maintenanceWork spreadingAbrasives
    protectsStabilizedEmbankmentsAndProtectedArea preventsSedimentMigration : Prop)
    (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ ((maintenanceWork ∨ spreadingAbrasives) →
    protectsStabilizedEmbankmentsAndProtectedArea ∧ preventsSedimentMigration)

/-- O.C. 473-2017, s. 81. Two-year reforestation deadline and applicable transmission exception. -/
def forestRoadPermanentClosureReforestationTimely (permanentlyClosedRoad
    qualifyingPublicUtilitiesTransmissionException completedReforestationWithinTwoYears : Prop)
    (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ ((permanentlyClosedRoad ∧ ¬
    qualifyingPublicUtilitiesTransmissionException) → completedReforestationWithinTwoYears)

/-- O.C. 473-2017, s. 82. Winter road drainage and surface water outcomes. -/
def forestWinterRoadDrainageDutyComplies (winterRoad preservesNaturalDrainage
    avoidsChannellingSurfaceWater : Prop) (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (winterRoad → preservesNaturalDrainage ∧
    avoidsChannellingSurfaceWater)

/-- O.C. 473-2017, s. 83. Runoff destination duty. -/
def forestWinterRoadRunoffDutyComplies (winterRoadRightOfWayDisturbedDuringConstruction
    runoffDirectedToQualifyingVegetation : Prop) (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (winterRoadRightOfWayDisturbedDuringConstruction →
    runoffDirectedToQualifyingVegetation)

/-- O.C. 473-2017, s. 84. Access control authority. -/
def forestSugarBushMotorAccessControlAuthorized (holderOfSugarBushPermit
    controlsMainBoilingBuildingAccess section85ConditionsMet
    qualifyingGateOrApprovedSafeMeansListedInPermit : Prop) (verifiedOriginalEditionApplies : Prop) :
    Prop :=
  verifiedOriginalEditionApplies ∧ (holderOfSugarBushPermit ∧ controlsMainBoilingBuildingAccess ∧
    section85ConditionsMet ∧ qualifyingGateOrApprovedSafeMeansListedInPermit)

end QuebecLaw.ForestStandards2017.Provisions057To084
