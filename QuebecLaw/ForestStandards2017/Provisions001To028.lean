namespace QuebecLaw.ForestStandards2017.Provisions001To028

/-- Sections 165 and 167 set April 1, 2018 as commencement for forestry activities.
    The caller verifies whether the original, unamended text governs the event. -/
def originalEditionApplies (verifiedOriginalEdition : Prop) (dateYYYYMMDD : Nat) : Prop :=
  verifiedOriginalEdition ∧ 20180401 ≤ dateYYYYMMDD

/-- Section 1. Geographic status turns on Schedule 1. -/
def territorialScope (originalEdition stateForest withinMappedTerritory : Prop) : Prop :=
  originalEdition ∧ stateForest ∧ withinMappedTerritory

/-- Section 2. Selected definitional criteria for an accommodation centre. -/
def accommodationCentreDefinition (originalEdition commercialBuildingsOnSingleBlock : Prop)
    (accommodationPersonsPerDay : Nat) : Prop :=
  originalEdition ∧ commercialBuildingsOnSingleBlock ∧ 15 ≤ accommodationPersonsPerDay

/-- Section 3. A qualifying statutory or regulatory exception must be established separately. -/
def developmentActivityProhibitedAtListedSite (originalEdition forestDevelopment
    siteListed qualifyingException : Prop) : Prop :=
  originalEdition ∧ forestDevelopment ∧ siteListed ∧ ¬ qualifyingException

/-- Section 4. Work in the regulated archaeological sector has cumulative protective conditions. -/
def archaeologicalSectorWorkComplies (originalEdition regulatedArchaeologicalSector
    sitePermissionException soilLeftIntact harvestingTrees : Prop) (frozenDepthCm : Nat) : Prop :=
  (originalEdition ∧ regulatedArchaeologicalSector ∧ ¬ sitePermissionException) →
    soilLeftIntact ∧ (harvestingTrees → 35 ≤ frozenDepthCm)

/-- Section 5. Use a legally verified protected area given the difference between Gazette editions. -/
def developmentProhibitedAtCoveredTrappingCamp (originalEdition permanentlyInstalledCoveredCamp
    withinVerifiedProtectedArea permitException : Prop) : Prop :=
  originalEdition ∧ permanentlyInstalledCoveredCamp ∧ withinVerifiedProtectedArea ∧ ¬ permitException

inductive Section6PermitClass where
  | qualifyingMiningRights | wildlifeRecreationAgriculture | publicUtility
  deriving DecidableEq

/-- Section 6. The public-utility exemption additionally covers paragraph 11. -/
def listedSiteExemptionApplies (originalEdition applicablePermitConditions : Prop)
    (permitClass : Section6PermitClass) (paragraph : Nat) : Prop :=
  originalEdition ∧ applicablePermitConditions ∧
    ((2 ≤ paragraph ∧ paragraph ≤ 10) ∨ (13 ≤ paragraph ∧ paragraph ≤ 21) ∨
      (permitClass = .publicUtility ∧ paragraph = 11))

/-- Sections 7 and 8. Minimum widths for independently classified protected strips. -/
def siteStripWidthComplies (originalEdition coveredSection7Site : Prop) (widthMetres : Nat) :
    Prop :=
  (originalEdition ∧ coveredSection7Site) → 60 ≤ widthMetres

def siteOrCorridorStripWidthComplies (originalEdition coveredSection8SiteOrCorridor : Prop)
    (widthMetres : Nat) : Prop :=
  (originalEdition ∧ coveredSection8SiteOrCorridor) → 30 ≤ widthMetres

inductive Schedule2StandClass where
  | partA | partB
  deriving DecidableEq

/-- Section 9 and section 28 ordinary partial-harvest caps and corresponding residual floors.
    Percent and density inputs use whole units. -/
def ordinaryPartialHarvestLimits (standClass : Schedule2StandClass)
    (harvestPercent residualMerchantableStemsPerHectare residualBasalAreaPerHectare : Nat) : Prop :=
  harvestPercent ≤ 40 ∧
    (match standClass with
      | .partA => 700 ≤ residualMerchantableStemsPerHectare
      | .partB => 16 ≤ residualBasalAreaPerHectare)

def woodlandStripPartialHarvestAvailable (originalEdition adjacentOperations
    ordinaryLimitsMetOrApplicablePrescription uniformlySpacedResidualTrees : Prop) : Prop :=
  originalEdition ∧ adjacentOperations ∧ ordinaryLimitsMetOrApplicablePrescription ∧
    uniformlySpacedResidualTrees

/-- Section 10. The minimum separation is strict. -/
def corridorNewRoadComplies (originalEdition affectedStrip deforestationWithinRoadWidth : Prop)
    (nearestOtherRoadOrTrailMetres : Nat) : Prop :=
  (originalEdition ∧ affectedStrip) →
    250 < nearestOtherRoadOrTrailMetres ∧ deforestationWithinRoadWidth

/-- Section 11. A covered utility permit disapplies sections 7 through 10. -/
def woodlandStripRequirementsExcluded (originalEdition publicUtilityForestryPermit : Prop) :
    Prop :=
  originalEdition ∧ publicUtilityForestryPermit

/-- Sections 12 and 13. Visual settings around the separately enumerated places. -/
def section12VisualSettingComplies (originalEdition eligibleSection12Location : Prop)
    (widthMetres : Nat) : Prop :=
  (originalEdition ∧ eligibleSection12Location) → 1500 ≤ widthMetres

def section13VisualSettingComplies (originalEdition eligibleSection13Location : Prop)
    (widthMetres : Nat) : Prop :=
  (originalEdition ∧ eligibleSection13Location) → 3000 ≤ widthMetres

/-- Section 14. Partial cutting must retain continuous cover unless the permit exception applies. -/
def partialCuttingProhibited (originalEdition visualSettingOrHeritageLandscape
    continuousCoverMaintained publicUtilityForestryPermit : Prop) : Prop :=
  originalEdition ∧ visualSettingOrHeritageLandscape ∧ ¬ continuousCoverMaintained ∧
    ¬ publicUtilityForestryPermit

def totalCuttingProhibitedInHeritageLandscape (originalEdition designatedHeritageLandscape
    publicUtilityForestryPermit : Prop) : Prop :=
  originalEdition ∧ designatedHeritageLandscape ∧ ¬ publicUtilityForestryPermit

/-- Sections 15 and 16. Percent refers to productive forest area in qualifying stands. -/
def islandRetentionComplies (originalEdition : Prop) (areaHa qualifyingRetainedPercent : Nat) :
    Prop :=
  (originalEdition ∧ 250 ≤ areaHa ∧ areaHa ≤ 500) → 30 ≤ qualifyingRetainedPercent

def designatedTerritoryRetentionComplies (originalEdition coveredDesignatedTerritoryOrPart :
    Prop) (qualifyingRetainedPercent : Nat) : Prop :=
  (originalEdition ∧ coveredDesignatedTerritoryOrPart) → 30 ≤ qualifyingRetainedPercent

/-- Sections 17 and 18. Trail use and protection obligations. -/
def trailHaulingProhibited (originalEdition listedTrail haulingOrTrucking : Prop) : Prop :=
  originalEdition ∧ listedTrail ∧ haulingOrTrucking

def trailProtectionComplies (originalEdition developmentAffectedTrail fallenTreesRemoved
    noLoggingResiduePiles damagedByWork restored : Prop) : Prop :=
  (originalEdition ∧ developmentAffectedTrail) →
    fallenTreesRemoved ∧ noLoggingResiduePiles ∧ (damagedByWork → restored)

/-- Section 19. Preserves the authorized crossing route and covered mining-permit exception. -/
def indigenousPortageDevelopmentProhibited (originalEdition coveredPortageTrail
    roadConstructionOrImprovementCrossing permitException : Prop) : Prop :=
  originalEdition ∧ coveredPortageTrail ∧ ¬ roadConstructionOrImprovementCrossing ∧
    ¬ permitException

/-- Sections 20 and 21. Statutory protected-area classes, with coverage verified externally. -/
def coveredTrappingGroundCampgroundDevelopmentProhibited (originalEdition section20Campground
    withinCoveredArea permitException : Prop) : Prop :=
  originalEdition ∧ section20Campground ∧ withinCoveredArea ∧ ¬ permitException

def otherCoveredCampgroundDevelopmentProhibited (originalEdition section21BeaverReserveCampground
    withinCoveredArea permitException : Prop) : Prop :=
  originalEdition ∧ section21BeaverReserveCampground ∧ withinCoveredArea ∧ ¬ permitException

/-- Section 22. Independently verify the scope of regulated land adjoining a water body. -/
def gatheringAreaDevelopmentProhibited (originalEdition coveredIndigenousGatheringOrSojournArea
    withinRegulatedArea permitException : Prop) : Prop :=
  originalEdition ∧ coveredIndigenousGatheringOrSojournArea ∧ withinRegulatedArea ∧ ¬ permitException

/-- Section 23. The exception applies to the listed project-permit category. -/
def indigenousAreaRequirementsExcluded (originalEdition wildlifeRecreationOrAgriculturePermit :
    Prop) : Prop :=
  originalEdition ∧ wildlifeRecreationOrAgriculturePermit

/-- Section 24. Recognition must precede mapping of the identified trail or area. -/
def recognizedSiteMappingComplies (originalEdition coveredSite bandCouncilRecognized
    shownInForestPlanningLayers : Prop) : Prop :=
  (originalEdition ∧ coveredSite ∧ bandCouncilRecognized) → shownInForestPlanningLayers

/-- Section 25. Lakebed travel exception turns on a qualifying crossing and legal authorization. -/
def lakebedLoggingMachineTravelProhibited (originalEdition onLakebed
    qualifyingCrossingWork certificateBasedOnListedQ2Authority : Prop) : Prop :=
  originalEdition ∧ onLakebed ∧ ¬ (qualifyingCrossingWork ∧ certificateBasedOnListedQ2Authority)

/-- Section 26. Distinguishes qualifying travel exceptions from fish-habitat authorization. -/
def watercourseLoggingMachineTravelComplies (originalEdition onWatercourseBed
    verifiedInstallationRemovalOrOtherStatutoryException throughFishHabitat
    priorHabitatAuthorization : Prop) : Prop :=
  (originalEdition ∧ onWatercourseBed) →
    verifiedInstallationRemovalOrOtherStatutoryException ∧
    (throughFishHabitat → priorHabitatAuthorization)

/-- Section 27. Width is measured from the applicable statutory line. -/
def wetlandOrWaterBodyStripComplies (originalEdition listedWetlandOrWaterBody
    measuredFromApplicableLine connectedToResidualForest : Prop) (widthMetres : Nat) : Prop :=
  (originalEdition ∧ listedWetlandOrWaterBody) →
    measuredFromApplicableLine ∧ connectedToResidualForest ∧ 20 ≤ widthMetres

/-- Section 28. Standard partial-harvest route and the adjacent-prescription alternative. -/
def riparianPartialHarvestAvailable (originalEdition evenlySpacedResidualTrees
    ordinaryLimitsMet adjacentPrescriptionAppliesAndObserved : Prop)
    (slopePercent : Nat) : Prop :=
  originalEdition ∧ evenlySpacedResidualTrees ∧
    ((slopePercent < 30 ∧ ordinaryLimitsMet) ∨ adjacentPrescriptionAppliesAndObserved)

end QuebecLaw.ForestStandards2017.Provisions001To028
