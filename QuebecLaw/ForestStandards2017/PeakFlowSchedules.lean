namespace QuebecLaw.ForestStandards2017.PeakFlowSchedules

/-- Schedule 6 standard: instantaneous ten-year peak.
    Schedule 7 standard: HP-40 twenty-year maximum daily flow. -/
inductive PeakFlowStandard
  | rationalTenYearInstantaneous
  | hp40TwentyYearDaily
  deriving DecidableEq

/-- Section 101, schedules 6 and 7. Area is expressed in whole square metres. -/
def originalPeakFlowStandardApplies (areaSquareMetres : Nat) (standard : PeakFlowStandard)
    (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧
    match standard with
    | .rationalTenYearInstantaneous => areaSquareMetres ≤ 60_000_000
    | .hp40TwentyYearDaily => 60_000_000 < areaSquareMetres

/-- Both schedules require delineation of the basin at the crossing from a 1:20,000 map. -/
def originalPeakFlowBasinDelineationComplies (mapScaleDenominator : Nat)
    (verifiedOriginalEditionApplies topographicMap basinSupplyingWatercourseAtCrossing : Prop) :
    Prop :=
  verifiedOriginalEditionApplies ∧ topographicMap ∧ basinSupplyingWatercourseAtCrossing ∧
    mapScaleDenominator = 20_000

/-- Alternative grounds for validation within the range applicable to Schedule 6. -/
def originalSchedule6PeakFlowValidationComplies (areaSquareMetres : Nat)
    (verifiedOriginalEditionApplies previousFloodLevelSigns comparableMeasuredBasinNearby : Prop) :
    Prop :=
  originalPeakFlowStandardApplies areaSquareMetres .rationalTenYearInstantaneous
    verifiedOriginalEditionApplies ∧
    (25_000_000 ≤ areaSquareMetres → previousFloodLevelSigns ∨ comparableMeasuredBasinNearby)

/-- Alternative grounds for validation within the range applicable to Schedule 7. -/
def originalSchedule7PeakFlowValidationComplies (areaSquareMetres : Nat)
    (verifiedOriginalEditionApplies previousFloodLevelSigns comparableMeasuredBasinNearby : Prop) :
    Prop :=
  originalPeakFlowStandardApplies areaSquareMetres .hp40TwentyYearDaily
    verifiedOriginalEditionApplies ∧
    (areaSquareMetres ≤ 150_000_000 → previousFloodLevelSigns ∨ comparableMeasuredBasinNearby)

/-- Schedule 7. Minimum weighting for exceptional climatic events, in basis points. -/
def originalSchedule7ExceptionalEventWeightComplies (additionalWeightBasisPoints : Nat)
    (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ 500 ≤ additionalWeightBasisPoints

end QuebecLaw.ForestStandards2017.PeakFlowSchedules
