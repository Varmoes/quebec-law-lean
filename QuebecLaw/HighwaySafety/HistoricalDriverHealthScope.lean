namespace QuebecLaw.HighwaySafety.HistoricalDriverHealthScope

/-- C-24.2, r. 8 was replaced by r. 40.1 on October 18, 2015. -/
def replacementDateYYYYMMDD : Nat := 20151018

/-- Resolve the applicable archived version and any transitional rule for the facts before applying these predicates. -/
structure HistoricalContext where
  archivedVersionApplies : Prop

/-- Section 1. Models the non-articulated heavy vehicle definition. -/
def isNonArticulatedHeavyVehicle (ctx : HistoricalContext)
    (axles netMassKg : Nat) (commercialOrEquipmentVehicle : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (commercialOrEquipmentVehicle ∧ ((axles = 2 ∧ 4500 ≤ netMassKg) ∨
  3 ≤ axles))

/-- Section 2. Models priority over less restrictive applicable provisions. -/
def isMostRestrictiveApplicableStandard (ctx : HistoricalContext)
    (rank : Nat) (applicableRanks : Nat → Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (applicableRanks rank ∧ ∀ other, applicableRanks other → other ≤
  rank)

/-- Section 3. Models the two statutory assessment requirements as verified facts. -/
def visionAssessmentMeetsHistoricalStandard (ctx : HistoricalContext)
    (distanceAssessmentConforms fieldAssessmentConforms : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (distanceAssessmentConforms ∧ fieldAssessmentConforms)

/-- Section 5. Models the general road-vehicle acuity threshold. -/
def generalAcuityEssentiallyInconsistent (ctx : HistoricalContext)
    (bothEyesExaminedTogether acuityBelow6_15 : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (bothEyesExaminedTogether ∧ acuityBelow6_15)

/-- Section 6. Models the stricter threshold for enumerated vehicles. -/
def specifiedVehicleAcuityEssentiallyInconsistent (ctx : HistoricalContext)
    (coveredVehicle bothEyesExaminedTogether acuityBelow6_9 : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (coveredVehicle ∧ bothEyesExaminedTogether ∧ acuityBelow6_9)

/-- Section 8. Models the three conjunctive limits for a covered vehicle. -/
def specifiedVehicleFieldEssentiallyInconsistent (ctx : HistoricalContext)
    (horizontal above below : Nat) (coveredVehicle bothEyesExaminedTogether : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (coveredVehicle ∧ bothEyesExaminedTogether ∧ horizontal < 150 ∧
  above < 10 ∧ below < 20)

/-- Section 10. Models the combined horizontal and vertical threshold and the bilateral alternative. -/
def generalFieldEssentiallyInconsistent (ctx : HistoricalContext)
    (horizontal above below left right : Nat) (bothEyesExaminedTogether : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (bothEyesExaminedTogether ∧ ((horizontal < 100 ∧ above < 10 ∧
  below < 20) ∨ (left < 30 ∧ right < 30)))

/-- Section 13. Models the glasses requirement and private vehicle exception. -/
def mustUseDrivingGlassesForFieldMeasurement (ctx : HistoricalContext)
    (dioptricPowerGreaterThan10 privateVehicle : Prop) (netMassKg : Nat) : Prop :=
  ctx.archivedVersionApplies ∧ (dioptricPowerGreaterThan10 ∧ ¬ (privateVehicle ∧ netMassKg <
  2500))

/-- Section 14. Models the historical traffic-light recognition criterion. -/
def colourVisionEssentiallyInconsistent (ctx : HistoricalContext)
    (severeDeficiency preventsDistinguishingTrafficLights : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (severeDeficiency ∧ preventsDistinguishingTrafficLights)

/-- Section 15. Models the historical classification for uncorrected primary-position diplopia. -/
def uncorrectedDiplopiaEssentiallyInconsistent (ctx : HistoricalContext)
    (primaryPosition diplopiaUncorrected : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (primaryPosition ∧ diplopiaUncorrected)

/-- Section 16. Models the alternative classification where the occluded eye is needed to meet the standards. -/
def occludedDiplopiaEssentiallyInconsistent (ctx : HistoricalContext)
    (primaryPosition diplopiaCorrectedByOcclusion visionInEyeNeededForRequirements : Prop) :
    Prop :=
  ctx.archivedVersionApplies ∧ (primaryPosition ∧ diplopiaCorrectedByOcclusion ∧
  visionInEyeNeededForRequirements)

/-- Section 17. Models the residual relative inconsistency class. -/
def otherVisionReductionRelativelyInconsistent (ctx : HistoricalContext)
    (qualifyingVisualCondition outsideSections3Through16 reducedVisualFunction : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (qualifyingVisualCondition ∧ outsideSections3Through16 ∧
  reducedVisualFunction)

/-- Section 18. Models the statutory threshold for the better ear and specified vehicles. -/
def hearingLossEssentiallyInconsistent (ctx : HistoricalContext)
    (coveredVehicle betterEarAverageLossExceeds40 prescribedFrequencies : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (coveredVehicle ∧ betterEarAverageLossExceeds40 ∧
  prescribedFrequencies)

/-- Section 19. Models the legal consequence of the verified severe condition. -/
def severePeripheralVertigoEssentiallyInconsistent (ctx : HistoricalContext)
    (hasSeverePeripheralVertigo : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (hasSeverePeripheralVertigo)

/-- Section 20. Models the legal consequence of the verified slight condition. -/
def slightPeripheralVertigoRelativelyInconsistent (ctx : HistoricalContext)
    (hasSlightPeripheralVertigo : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (hasSlightPeripheralVertigo)

/-- Section 21. Models the statutory Class III characterization. -/
def fitsCardiacClassIII (ctx : HistoricalContext)
    (markedLimitation comfortableOnlyAtRest : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (markedLimitation ∧ comfortableOnlyAtRest)

/-- Section 22. Models legal classification based on verified Class IV disturbance. -/
def cardiacDisturbanceEssentiallyInconsistent (ctx : HistoricalContext)
    (disturbancePlacesPersonInClassIV : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (disturbancePlacesPersonInClassIV)

end QuebecLaw.HighwaySafety.HistoricalDriverHealthScope
