namespace QuebecLaw.ForestStandards2017.Provisions085To112

/-- The official 2017 text took effect on April 1, 2018. Establish that its
    original wording, including any applicable transition, governs the event. -/
structure OriginalContext where
  originalEditionApplies : Prop

/-- Section 85. Four conditions for controlling vehicle access to the sugar bush’s main building. -/
def motorizedAccessControlConditions (context : OriginalContext)
    (mainBuildingInPermittedSugarBush roadOnlyLeadsToMainBuilding controlWithinSugarBush deviceVisibleAtAllTimes : Prop) (distanceMetres : Nat) : Prop :=
  context.originalEditionApplies ∧
    (mainBuildingInPermittedSugarBush ∧ roadOnlyLeadsToMainBuilding ∧ controlWithinSugarBush ∧ distanceMetres < 100 ∧ deviceVisibleAtAllTimes)

/-- Section 86. Water-flow, vehicle-contact, sediment and stabilization obligations for covered crossings. -/
def roadCrossingGeneralObligationsSatisfied (context : OriginalContext)
    (freeWaterFlow preventsVehicleContact limitsSedimentEntry promptStabilization : Prop) : Prop :=
  context.originalEditionApplies ∧
    (freeWaterFlow ∧ preventsVehicleContact ∧ limitsSedimentEntry ∧ promptStabilization)

/-- Section 87. Common lake-crossing prohibition and specified Q-2 authorization exception. -/
def lakeBridgeOrCulvertProhibitedUnderCommonRule (context : OriginalContext)
    (buildOrImproveBridgeOrCulvertToCrossLake qualifyingEnvironmentQualityAuthorization : Prop) : Prop :=
  context.originalEditionApplies ∧
    (buildOrImproveBridgeOrCulvertToCrossLake ∧ ¬ qualifyingEnvironmentQualityAuthorization)

/-- Section 88. Prohibition on construction of bridges and culverts on specified roads or trails. -/
def bridgeOrCulvertConstructionProhibited (context : OriginalContext)
    (buildingBridgeOrCulvert winterRoadOrFellingOrHaulingTrail : Prop) : Prop :=
  context.originalEditionApplies ∧
    (buildingBridgeOrCulvert ∧ winterRoadOrFellingOrHaulingTrail)

/-- Section 89. Prohibition at spawning grounds or in the first 100 metres upstream of a mapped spawning ground, subject to s. 91. -/
def spawningGroundCrossingWorkProhibited (context : OriginalContext)
    (coveredConstructionOrRemovableInstallation inSpawningGround withinProtectedUpstreamZone qualifyingSection91Authorization : Prop) : Prop :=
  context.originalEditionApplies ∧
    (coveredConstructionOrRemovableInstallation ∧ (inSpawningGround ∨ withinProtectedUpstreamZone) ∧ ¬ qualifyingSection91Authorization)

/-- Section 90. Site-adapted sediment limitation duty where covered work enters the regulated area. -/
def sedimentLimitationDutyApplies (context : OriginalContext)
    (coveredWorkInSalmonidWatercourse entirelyOutsideUpperBankLimits qualifyingSection91Authorization : Prop) : Prop :=
  context.originalEditionApplies ∧
    (coveredWorkInSalmonidWatercourse ∧ ¬ entirelyOutsideUpperBankLimits ∧ ¬ qualifyingSection91Authorization)

/-- Section 91. Authorization-based exception for both provisions. -/
def authorizationDisappliesSections89And90 (context : OriginalContext)
    (projectAuthorizationUnderQ2Section31_5Or164Or201 coversWork : Prop) : Prop :=
  context.originalEditionApplies ∧
    (projectAuthorizationUnderQ2Section31_5Or164Or201 ∧ coversWork)

/-- Section 92. Schedule 5 timing gate and exceptions. -/
def schedule5WorkPeriodRestrictionApplies (context : OriginalContext)
    (coveredWorkAtSchedule5Watercourse allWorkOutsideUpperBankLimits allBedWorkUnder72Hours qualifyingAlternativeAuthorization : Prop) : Prop :=
  context.originalEditionApplies ∧
    (coveredWorkAtSchedule5Watercourse ∧ ¬ allWorkOutsideUpperBankLimits ∧ ¬ allBedWorkUnder72Hours ∧ ¬ qualifyingAlternativeAuthorization)

/-- Section 93. Legal trigger for fish passage and sediment obligations during temporary diversion. -/
def temporaryDiversionObligationsApply (context : OriginalContext)
    (coveredTemporaryDiversionUse section103SituationPresent : Prop) : Prop :=
  context.originalEditionApplies ∧
    (coveredTemporaryDiversionUse ∧ ¬ section103SituationPresent)

/-- Section 94. Specified materials condition or applicable mitigation alternative. -/
def salmonidTemporaryWorksMaterialsConditionMet (context : OriginalContext)
    (prescribedCleanMaterialCondition sedimentMitigationExceptionApplies : Prop) : Prop :=
  context.originalEditionApplies ∧
    (prescribedCleanMaterialCondition ∨ sedimentMitigationExceptionApplies)

/-- Section 95. Applicable stabilization and slope rules with a distinct exception. -/
def crossingEmbankmentRequirementsMet (context : OriginalContext)
    (requiredEmbankmentStabilization slopeConditionMetOrExceptionApplies : Prop) : Prop :=
  context.originalEditionApplies ∧
    (requiredEmbankmentStabilization ∧ slopeConditionMetOrExceptionApplies)

/-- Section 96. Bed stabilization and water passage, with fish passage where required. -/
def bedStabilizationAndFlowRequirementsMet (context : OriginalContext)
    (upstreamAndDownstreamStabilized waterFlowEnsured fishFlowRequired fishFlowEnsured : Prop) : Prop :=
  context.originalEditionApplies ∧
    (upstreamAndDownstreamStabilized ∧ waterFlowEnsured ∧ (fishFlowRequired → fishFlowEnsured))

/-- Section 97. Stability and water-flow duties for qualifying users and operators. -/
def regularCrossingUserDutiesApply (context : OriginalContext)
    (specifiedActor regularlyUsesCoveredCrossingRoad : Prop) : Prop :=
  context.originalEditionApplies ∧
    (specifiedActor ∧ regularlyUsesCoveredCrossingRoad)

/-- Section 98. Minimum clearance of 1.5 metres on qualifying routes. -/
def canoeAndTrappingRouteClearanceComplies (context : OriginalContext)
    (qualifyingRoute coveredBridgeOrCulvertWork : Prop) (clearanceMillimetres : Nat) : Prop :=
  context.originalEditionApplies ∧
    (qualifyingRoute ∧ coveredBridgeOrCulvertWork ∧ 1500 ≤ clearanceMillimetres)

/-- Section 99. Winter work triggers post-flood inspection and seven-day correction duty for defects. -/
def winterCulvertFollowupTimely (context : OriginalContext)
    (winterWork inspectionAfterSpringFlood inspectionByJune30 : Prop) (daysToCorrection : Nat) : Prop :=
  context.originalEditionApplies ∧
    (winterWork ∧ inspectionAfterSpringFlood ∧ inspectionByJune30 ∧ daysToCorrection ≤ 7)

/-- Section 100. Maximum 300 mm projection following stabilization. -/
def culvertEndProjectionWithinLimit (context : OriginalContext)
    (coveredCulvertWork : Prop) (projectionMillimetres : Nat) : Prop :=
  context.originalEditionApplies ∧
    (coveredCulvertWork ∧ projectionMillimetres ≤ 300)

/-- Section 101. 48-hour deadline for providing pre-work calculations on request. -/
def peakFlowCalculationsProvidedTimely (context : OriginalContext)
    (ministerRequested calculationsBeforeWork suppliedCalculations : Prop) (elapsedHours : Nat) : Prop :=
  context.originalEditionApplies ∧
    (ministerRequested ∧ calculationsBeforeWork ∧ suppliedCalculations ∧ elapsedHours ≤ 48)

/-- Section 102. At most two parallel conduits. -/
def parallelConduitCountWithinLimit (context : OriginalContext)
    (conduits : Nat) : Prop :=
  context.originalEditionApplies ∧
    (conduits ≤ 2)

/-- Section 103. Fish passage requirement applies unless a qualifying statutory fact is established. -/
def freeFlowOfFishRequired (context : OriginalContext)
    (coveredCulvertCrossing statutoryExceptionEstablished : Prop) : Prop :=
  context.originalEditionApplies ∧
    (coveredCulvertCrossing ∧ ¬ statutoryExceptionEstablished)

/-- Section 104. Separate requirements for crossings classified under s. 103. -/
def culvertStandardsWhenFishPassageNotRequiredApply (context : OriginalContext)
    (coveredCulvertInstallation fishPassageNotRequiredUnderSection103 : Prop) : Prop :=
  context.originalEditionApplies ∧
    (coveredCulvertInstallation ∧ fishPassageNotRequiredUnderSection103)

/-- Section 105. Ordinary fish-passage requirements and prohibited class, subject to s. 106. -/
def ordinaryFishPassageCulvertConditionsMet (context : OriginalContext)
    (fishPassageRequired circularConduit meetsSchedule9 smoothWallConduit : Prop) : Prop :=
  context.originalEditionApplies ∧
    (fishPassageRequired ∧ circularConduit ∧ meetsSchedule9 ∧ ¬ smoothWallConduit)

/-- Section 106. Two permitted alternatives where Schedule 9 cannot be met. -/
def fishPassageCulvertAlternativePermitted (context : OriginalContext)
    (schedule9CannotBeMet schedule10AlternativeComplies otherwiseAuthorizedAlternative : Prop) : Prop :=
  context.originalEditionApplies ∧
    (schedule9CannotBeMet ∧ (schedule10AlternativeComplies ∨ otherwiseAuthorizedAlternative))

/-- Section 107. Compliance route for bridges and arched culverts regardless of watercourse slope or fish-passage classification. -/
def archRouteAvailable (context : OriginalContext)
    (bridgeOrArchedCulvert meetsSection108 : Prop) : Prop :=
  context.originalEditionApplies ∧
    (bridgeOrArchedCulvert ∧ meetsSection108)

/-- Section 108. Bridge or arch conditions normally apply, with authorization exception. -/
def ordinaryBridgeOrArchConditionsApply (context : OriginalContext)
    (coveredWork authorizationForOtherConditions : Prop) : Prop :=
  context.originalEditionApplies ∧
    (coveredWork ∧ ¬ authorizationForOtherConditions)

/-- Section 109. Schedule 12 bridge requirements supplement s. 108. -/
def additionalBridgeScheduleApplies (context : OriginalContext)
    (authorizedBridgeConstructionOrImprovement repairsBridge : Prop) : Prop :=
  context.originalEditionApplies ∧
    (authorizedBridgeConstructionOrImprovement ∨ repairsBridge)

/-- Section 110. Permitted locations include roads intended to close permanently in less than three years. -/
def removableStructureLocationEligible (context : OriginalContext)
    (fellingOrHaulingTrail winterRoad shortTermRoadPermanentlyClosed : Prop) : Prop :=
  context.originalEditionApplies ∧
    (fellingOrHaulingTrail ∨ winterRoad ∨ shortTermRoadPermanentlyClosed)

/-- Section 111. Year-round permission for qualifying non-contact removable structures. -/
def noncontactOutsideBankStructureAllowedYearRound (context : OriginalContext)
    (supportsOutsideUpperBankLimit noContactWithWatercourse : Prop) : Prop :=
  context.originalEditionApplies ∧
    (supportsOutsideUpperBankLimit ∧ noContactWithWatercourse)

/-- Section 112. Six-month or three-year removal deadline by location for qualifying outside-bank structures. -/
def outsideBankStructureRemovalTimely (context : OriginalContext)
    (inFellingOrHaulingTrail inWinterOrPermanentlyClosedRoad withinSixCalendarMonths withinThreeCalendarYears : Prop) : Prop :=
  context.originalEditionApplies ∧
    ((inFellingOrHaulingTrail ∧ withinSixCalendarMonths) ∨ (inWinterOrPermanentlyClosedRoad ∧ withinThreeCalendarYears))

end QuebecLaw.ForestStandards2017.Provisions085To112
