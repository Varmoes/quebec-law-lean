namespace QuebecLaw.ForestStandards2017.Provisions113To140

/-- Independently verified application of the original O.C. 473-2017 edition to the facts. -/
structure HistoricalContext where
  originalEditionApplies : Prop

/-- Original O.C. 473-2017, s. 113. Legal conditions for light trail crossings. -/
def lightCrossingPermissionGate (historical : HistoricalContext) (trailNotIntendedForMotorizedAtvs freeFlowMaintained supportsOutsideBanks : Prop) : Prop :=
  historical.originalEditionApplies ∧ (trailNotIntendedForMotorizedAtvs ∧ freeFlowMaintained ∧ supportsOutsideBanks)

/-- Original O.C. 473-2017, s. 114. Immediate stabilization obligation for listed disturbances. -/
def immediateStabilizationRequired (historical : HistoricalContext) (coveredAreaDisruptedDuringListedWorks : Prop) : Prop :=
  historical.originalEditionApplies ∧ (coveredAreaDisruptedDuringListedWorks)

/-- Original O.C. 473-2017, s. 115. Road-work completion signage and visibility duty. -/
def endOfRoadWorkSignageSatisfied (historical : HistoricalContext) (postedRequiredSignsAtEnd compliesWithApplicableStandards visibleEvenAtNight : Prop) : Prop :=
  historical.originalEditionApplies ∧ (postedRequiredSignsAtEnd ∧ compliesWithApplicableStandards ∧ visibleEvenAtNight)

/-- Original O.C. 473-2017, s. 116. Sign maintenance duty for covered regular road users. -/
def regularRoadUserSignMaintenanceRequired (historical : HistoricalContext) (coveredForestOperatorOrOtherListedManager regularlyUsesRoad : Prop) : Prop :=
  historical.originalEditionApplies ∧ (coveredForestOperatorOrOtherListedManager ∧ regularlyUsesRoad)

/-- Original O.C. 473-2017, s. 117. Vehicle loaded mass cannot exceed posted bridge limit. -/
def loadedVehicleWithinPostedBridgeLimit (historical : HistoricalContext) (loadedMass postedMaximumMass : Nat) : Prop :=
  historical.originalEditionApplies ∧ (loadedMass ≤ postedMaximumMass)

/-- Original O.C. 473-2017, s. 118. Division’s scope covers sandpits used for enumerated forest-road work. -/
def sandpitDivisionApplies (historical : HistoricalContext) (sandpitUsedForListedForestRoadWork : Prop) : Prop :=
  historical.originalEditionApplies ∧ (sandpitUsedForListedForestRoadWork)

/-- Original O.C. 473-2017, s. 119. Strict operating, storage and runoff destination setbacks in consistent metres. -/
def sandpitWetlandDistanceRequirementsSatisfied (historical : HistoricalContext) (operatingAreaDistance organicMatterStorageDistance runoffReceivingVegetationDistance : Nat) : Prop :=
  historical.originalEditionApplies ∧ (30 < operatingAreaDistance ∧ 30 < organicMatterStorageDistance ∧ 20 < runoffReceivingVegetationDistance)

/-- Original O.C. 473-2017, s. 120. Restoration before lease expiry and natural regeneration outcome. -/
def surfaceMiningLeaseRestorationTimely (historical : HistoricalContext) (restoredBeforeLeaseExpiry conditionsConduciveToNaturalRegeneration : Prop) : Prop :=
  historical.originalEditionApplies ∧ (restoredBeforeLeaseExpiry ∧ conditionsConduciveToNaturalRegeneration)

/-- Original O.C. 473-2017, s. 121. Setbacks in metres to numbered road, dwelling, qualifying campground and municipal intake. -/
def sandpitProtectedSiteDistancesSatisfied (historical : HistoricalContext) (numberedRoadDistance dwellingDistance campgroundDistance municipalIntakeDistance : Nat) (developedCampgroundAtLeastEightSites : Prop) : Prop :=
  historical.originalEditionApplies ∧ (35 ≤ numberedRoadDistance ∧ 150 ≤ dwellingDistance ∧ (developedCampgroundAtLeastEightSites → 150 ≤ campgroundDistance) ∧ 1000 ≤ municipalIntakeDistance)

/-- Original O.C. 473-2017, s. 122. Minimum setback from specified reserve, park and protected habitat boundaries. -/
def sandpitProtectedBoundaryDistanceSatisfied (historical : HistoricalContext) (distanceMetres : Nat) : Prop :=
  historical.originalEditionApplies ∧ (100 ≤ distanceMetres)

/-- Original O.C. 473-2017, s. 123. Sandpit bottom stays above groundwater. -/
def sandpitBottomAboveGroundwaterAtAllTimes (historical : HistoricalContext) (bottomAboveGroundwaterAtAllTimes : Prop) : Prop :=
  historical.originalEditionApplies ∧ (bottomAboveGroundwaterAtAllTimes)

/-- Original O.C. 473-2017, s. 124. Piling area prohibited in right-of-way and adjacent statutory strip. -/
def roadCorridorPilingProhibitionApplies (historical : HistoricalContext) (inRoadRightOfWay inThirtyMetreStripAlongCorridor : Prop) : Prop :=
  historical.originalEditionApplies ∧ (inRoadRightOfWay ∨ inThirtyMetreStripAlongCorridor)

/-- Original O.C. 473-2017, s. 125. Piling area frontage and depth limits in covered cuts. -/
def partialCutPilingLimitsSatisfied (historical : HistoricalContext) (pilingLength roadFrontage depthMetres : Nat) (withinWhiteTailedDeerYard : Bool) : Prop :=
  historical.originalEditionApplies ∧ (100 * pilingLength ≤ (if withinWhiteTailedDeerYard then 20 else 25) * roadFrontage ∧ depthMetres ≤ 30)

/-- Original O.C. 473-2017, s. 126. Piling area depth cap in covered whole-tree total cuts. -/
def wholeTreeCutPilingDepthSatisfied (historical : HistoricalContext) (depthMetres : Nat) : Prop :=
  historical.originalEditionApplies ∧ (depthMetres ≤ 30)

/-- Original O.C. 473-2017, s. 127. Restoration duty with limited planned-reuse exception. -/
def pilingRestorationDutyApplies (historical : HistoricalContext) (carriedOutCutAndSetUpPilingArea section125PilingArea plannedReuseWithinTwentyFiveYears : Prop) : Prop :=
  historical.originalEditionApplies ∧ (carriedOutCutAndSetUpPilingArea ∧ ¬ (section125PilingArea ∧ plannedReuseWithinTwentyFiveYears))

/-- Original O.C. 473-2017, s. 128. Camp and organic-matter setbacks in metres. -/
def forestCampProtectedSiteSetbacksSatisfied (historical : HistoricalContext) (campDistance organicMatterDistance : Nat) : Prop :=
  historical.originalEditionApplies ∧ (30 ≤ campDistance ∧ 20 < organicMatterDistance)

/-- Original O.C. 473-2017, s. 129. Cleanup, redistribution and natural regeneration at end of camp use. -/
def forestCampClosureDutySatisfied (historical : HistoricalContext) (installationsEquipmentAndWasteRemoved piledOrganicMatterRedistributed conditionsConduciveToNaturalRegeneration : Prop) : Prop :=
  historical.originalEditionApplies ∧ (installationsEquipmentAndWasteRemoved ∧ piledOrganicMatterRedistributed ∧ conditionsConduciveToNaturalRegeneration)

/-- Original O.C. 473-2017, s. 130. Setback for covered building and motorized equipment. -/
def sugarBushFacilityProtectedSiteSetbackSatisfied (historical : HistoricalContext) (distanceMetres : Nat) : Prop :=
  historical.originalEditionApplies ∧ (30 ≤ distanceMetres)

/-- Original O.C. 473-2017, s. 131. 30 percent qualifying residual forest floor in harvesting reference unit. -/
def qualifyingResidualForestShareSatisfied (historical : HistoricalContext) (totalProductiveArea qualifyingResidualArea : Nat) : Prop :=
  historical.originalEditionApplies ∧ (30 * totalProductiveArea ≤ 100 * qualifyingResidualArea)

/-- Original O.C. 473-2017, s. 132. Section 131 does not bar deforestation for qualifying road access to another unit. -/
def accessRoadDeforestationExemptFromSection131 (historical : HistoricalContext) (roadToAnotherTerritorialUnit coveredConstructionImprovementOrRepair : Prop) : Prop :=
  historical.originalEditionApplies ∧ (roadToAnotherTerritorialUnit ∧ coveredConstructionImprovementOrRepair)

/-- Original O.C. 473-2017, s. 133. Sugar-bush total cutting distribution thresholds. -/
def sugarBushTotalCutAreaTiersSatisfied (historical : HistoricalContext) (totalHarvestArea areaInCutsUpTo25Ha areaInCutsUpTo50Ha areaInCutsUpTo100Ha : Nat) : Prop :=
  historical.originalEditionApplies ∧ (70 * totalHarvestArea ≤ 100 * areaInCutsUpTo25Ha ∧ 90 * totalHarvestArea ≤ 100 * areaInCutsUpTo50Ha ∧ areaInCutsUpTo100Ha = totalHarvestArea)

/-- Original O.C. 473-2017, s. 134. Balsam-fir total cutting distribution thresholds. -/
def firDomainTotalCutAreaTiersSatisfied (historical : HistoricalContext) (totalHarvestArea areaInCutsUpTo50Ha areaInCutsUpTo100Ha areaInCutsUpTo150Ha : Nat) : Prop :=
  historical.originalEditionApplies ∧ (70 * totalHarvestArea ≤ 100 * areaInCutsUpTo50Ha ∧ 90 * totalHarvestArea ≤ 100 * areaInCutsUpTo100Ha ∧ areaInCutsUpTo150Ha = totalHarvestArea)

/-- Original O.C. 473-2017, s. 135. Scope of areas counted under sections 133 and 134. -/
def totalCutAreaIncludedInAssessment (historical : HistoricalContext) (indicatedInIntegratedPlan plannedHarvestCarriedOutInHarvestYear : Prop) : Prop :=
  historical.originalEditionApplies ∧ (indicatedInIntegratedPlan ∧ plannedHarvestCarriedOutInHarvestYear)

/-- Original O.C. 473-2017, s. 136. Contiguous woodland strip required until qualifying regeneration. -/
def woodlandStripRetentionRequired (historical : HistoricalContext) (betweenTotalCutsOutsideBlockCutting averageRegenerationReachedThreeMetres : Prop) : Prop :=
  historical.originalEditionApplies ∧ (betweenTotalCutsOutsideBlockCutting ∧ ¬ averageRegenerationReachedThreeMetres)

/-- Original O.C. 473-2017, s. 137. Total cutting ban before required regeneration. -/
def totalCuttingInWoodlandStripProhibited (historical : HistoricalContext) (section136WoodlandStrip regenerationEstablishedAsRequired : Prop) : Prop :=
  historical.originalEditionApplies ∧ (section136WoodlandStrip ∧ ¬ regenerationEstablishedAsRequired)

/-- Original O.C. 473-2017, s. 138. Variable size and shape required for block-cutting areas. -/
def blockCuttingAreasMeetVariationRule (historical : HistoricalContext) (variableSize variableForm : Prop) : Prop :=
  historical.originalEditionApplies ∧ (variableSize ∧ variableForm)

/-- Original O.C. 473-2017, s. 139. Block-cut residual forest area and width floors. -/
def blockCutResidualAreaAndWidthSatisfied (historical : HistoricalContext) (residualArea harvestedArea widthMetres : Nat) : Prop :=
  historical.originalEditionApplies ∧ (harvestedArea ≤ residualArea ∧ 200 ≤ widthMetres)

/-- Original O.C. 473-2017, s. 140. Plan must identify site and residual forest and reuse is restricted. -/
def blockCuttingPlanAndReuseSatisfied (historical : HistoricalContext) (siteIndicated residualForestIndicated residualForestReused section142HarvestPermitted : Prop) : Prop :=
  historical.originalEditionApplies ∧ (siteIndicated ∧ residualForestIndicated ∧ (residualForestReused → section142HarvestPermitted))

end QuebecLaw.ForestStandards2017.Provisions113To140
