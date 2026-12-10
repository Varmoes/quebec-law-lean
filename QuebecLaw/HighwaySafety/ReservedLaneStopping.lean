/-! Partial model of C-24.2, r. 29.1. -/
namespace QuebecLaw.HighwaySafety.ReservedLaneStopping

inductive GoodsOperation where
  | loading | unloading | loadingAndUnloading | unrelated

/-- Section 1, using the alternatives stated in French and in section 6. -/
def GoodsOperation.qualifies : GoodsOperation → Prop
  | .loading | .unloading | .loadingAndUnloading => True
  | .unrelated => False

inductive LanePosition where
  | farRight | farLeft | interior

/-- Section 2. The silhouette and P-160 conformity are independent factual inputs. -/
def laneEligible (position : LanePosition) (oneWay compliantP160 listedSilhouette : Prop) : Prop :=
  compliantP160 ∧ listedSilhouette ∧
    (position = .farRight ∨ (position = .farLeft ∧ oneWay))

def distanceCompliant (centimetres : Nat) : Prop := centimetres ≤ 30

structure StopFacts where
  section4SignedZone : Prop
  section5SafetyAscertainedBeforeEntry : Prop
  section6WholeCentimetresFromNearEdge : Nat
  section6FacesTrafficDirection : Prop
  section6TwoContiguousLanesWithoutRaisedSeparation : Prop
  section6InApplicableOuterLane : Prop
  section6WithinPostedHours : Prop
  section6NoLongerThanRequired : Prop
  section6EmergencyLightsThroughout : Prop
  section7ReentersAdjacentLane : Prop
  section7SignalsBeforeReentry : Prop
  section7SafetyAscertainedBeforeReentry : Prop

/-- Sections 3–7. The distance input includes the statutory 30 cm endpoint. -/
def StopFacts.conditionsSatisfied (facts : StopFacts) : Prop :=
  facts.section4SignedZone ∧ facts.section5SafetyAscertainedBeforeEntry ∧
    distanceCompliant facts.section6WholeCentimetresFromNearEdge ∧ facts.section6FacesTrafficDirection ∧
    (facts.section6TwoContiguousLanesWithoutRaisedSeparation → facts.section6InApplicableOuterLane) ∧
    facts.section6WithinPostedHours ∧ facts.section6NoLongerThanRequired ∧
    facts.section6EmergencyLightsThroughout ∧ facts.section7ReentersAdjacentLane ∧
    facts.section7SignalsBeforeReentry ∧ facts.section7SafetyAscertainedBeforeReentry

/-- Dates are valid civil dates encoded as YYYYMMDD. The end date is the
fifth anniversary from the French section 8, assuming no intervening change. -/
def withinArchivedEffectPeriod (date : Nat) : Prop :=
  20260115 ≤ date ∧ date < 20310115

/-- The conclusion concerns only paragraph 7.1 of section 386. -/
def section386Paragraph71Suspended
    (date : Nat) (roadVehicleDriverStoppedInReservedLane : Prop) (operation : GoodsOperation)
    (position : LanePosition) (oneWay compliantP160 listedSilhouette : Prop)
    (facts : StopFacts) : Prop :=
  withinArchivedEffectPeriod date ∧ roadVehicleDriverStoppedInReservedLane ∧
    operation.qualifies ∧ laneEligible position oneWay compliantP160 listedSilhouette ∧
    facts.conditionsSatisfied

end QuebecLaw.HighwaySafety.ReservedLaneStopping
