namespace QuebecLaw.ForestStandards2017

inductive CommercialSpeciesGroup
  | partASoftwood
  | partAHardwood
  | partBSoftwood
  | partBHardwood

/-- Schedule 2. The entries are English Gazette labels. Field identification and the
    equivalence of unlisted aliases are independent findings. -/
def commercialSpeciesLabels : CommercialSpeciesGroup → List String
  | .partASoftwood =>
    ["White spruce", "Black spruce", "Red spruce", "Norway spruce", "Tamarack",
      "Jack pine", "Canadian hemlock", "Fir", "White cedar"]
  | .partAHardwood =>
    ["White birch", "Balsam poplar", "Big-toothed aspen", "Trembling aspen", "Other poplars"]
  | .partBSoftwood => ["White pine", "Red pine"]
  | .partBHardwood =>
    ["Yellow birch", "Hickory", "Red oak", "Black cherry", "Burr oak", "Swamp white oak",
      "White oak", "Silver maple", "Sugar maple", "Red maple", "Black maple", "Ash",
      "American beech", "Walnut", "American elm", "Slippery elm", "Ironwood", "Basswood"]

def commercialSpeciesListed
    (originalEditionApplies : Prop) (group : CommercialSpeciesGroup) (label : String) : Prop :=
  originalEditionApplies ∧ label ∈ commercialSpeciesLabels group

/-- Schedule 13 uses a distinct class for hardwood and white cedar. -/
inductive RejectedWoodGroup
  | otherSoftwood
  | hardwoodOrWhiteCedar

structure EndSurface where
  rottedArea : Nat
  totalArea : Nat

def EndSurface.meetsThreshold (surface : EndSurface) (numerator denominator : Nat) : Prop :=
  0 < surface.totalArea ∧ surface.rottedArea ≤ surface.totalArea ∧
    numerator * surface.totalArea ≤ denominator * surface.rottedArea

def bothEndsCriterion (group : RejectedWoodGroup) (first last : EndSurface) : Prop :=
  match group with
  | .otherSoftwood => first.meetsThreshold 1 2 ∧ last.meetsThreshold 1 2
  | .hardwoodOrWhiteCedar => first.meetsThreshold 2 3 ∧ last.meetsThreshold 2 3

def oneEndCriterion (group : RejectedWoodGroup) (affectedEnd : EndSurface) : Prop :=
  match group with
  | .otherSoftwood => affectedEnd.meetsThreshold 2 3
  | .hardwoodOrWhiteCedar => affectedEnd.meetsThreshold 3 4

/-- The one-end route applies when the factual finding identifies a single affected end. -/
def rejectedWoodUnderOriginalSchedule
    (originalEditionApplies merchantableDimension singleAffectedEnd : Prop)
    (group : RejectedWoodGroup) (first last : EndSurface) : Prop :=
  originalEditionApplies ∧ merchantableDimension ∧
    (bothEndsCriterion group first last ∨
      (singleAffectedEnd ∧ (oneEndCriterion group first ∨ oneEndCriterion group last)))

/-- Schedule 13. Bucking exception for a log longer than 3.74 m that only meets
    the one-end rejection criterion. Lengths are expressed in millimetres. -/
def longLogMustBeDivided
    (originalEditionApplies merchantableLog meetsOnlyOneEndCriterion : Prop)
    (lengthMm : Nat) : Prop :=
  originalEditionApplies ∧ merchantableLog ∧ meetsOnlyOneEndCriterion ∧ 3740 < lengthMm

def affectedRejectedPartLengthMm : Nat := 2500

end QuebecLaw.ForestStandards2017
