namespace QuebecLaw.MiningTax

/-- Repeal schedule for 1975, c. 30 as in force on December 31, 1977.
    Section labels carry the suffix separately so that 103a can be preserved explicitly. -/
def consolidationRepeals (verifiedScheduleApplies namedPredecessorProvision
    revisedD15InForce : Prop) (sectionNumber : Nat) (suffix : String) : Prop :=
  verifiedScheduleApplies ∧ namedPredecessorProvision ∧ revisedD15InForce ∧
    ¬ ((suffix = "" ∧
      ((98 ≤ sectionNumber ∧ sectionNumber ≤ 106) ∨ sectionNumber = 108 ∨ sectionNumber = 109)) ∨
      (sectionNumber = 103 ∧ suffix = "a"))

namespace HistoricalAllowance

/-- The excluded diamond-drilling classifications under former r. 1, s. 2. -/
inductive DrillingPurpose
  | drainage | pilotHole | ventilation | waterSupply | backfill | grouting | other

def drillingExcluded (purpose : DrillingPurpose) : Prop :=
  match purpose with
  | .other => False
  | _ => True

/-- Former r. 1, s. 1(a) and (b). Covered works and location are verified findings. -/
def diamondDrillingEligible (verifiedVersionApplies onUndergroundMineSite : Prop)
    (purpose : DrillingPurpose) : Prop :=
  verifiedVersionApplies ∧ onUndergroundMineSite ∧ ¬ drillingExcluded purpose

def geologicalWorkEligible (verifiedVersionApplies coveredWorkOnMiningSite : Prop) : Prop :=
  verifiedVersionApplies ∧ coveredWorkOnMiningSite

/-- Former r. 1, s. 1(c). Uses verified measurements in whole square metres and metres. -/
def explorationDriftEligible (verifiedVersionApplies qualifyingExplorationWork : Prop)
    (faceArea nearestOpeningDistance surfaceDistance : Nat) : Prop :=
  verifiedVersionApplies ∧ qualifyingExplorationWork ∧
    faceArea ≤ 20 ∧ 150 ≤ nearestOpeningDistance ∧ 200 ≤ surfaceDistance

/-- Former r. 1, s. 3. Classification of direct costs is specific to the kind
    of covered work. For subcontracted work the charge is assessed separately. -/
def drillingOrGeologicalCostEligible (verifiedVersionApplies coveredWork selfPerformed
    statutoryDirectCost subcontractorOverallCharge : Prop) : Prop :=
  verifiedVersionApplies ∧ coveredWork ∧
    ((selfPerformed ∧ statutoryDirectCost) ∨ (¬ selfPerformed ∧ subcontractorOverallCharge))

/-- Former r. 1, s. 4. Classification uses the statutory direct-cost categories. -/
def explorationDriftCostEligible (verifiedVersionApplies coveredWork statutoryDirectCost : Prop) :
    Prop :=
  verifiedVersionApplies ∧ coveredWork ∧ statutoryDirectCost

/-- Former r. 1, s. 5. The first statement starts on March 28, 1979.
    Subsequent fiscal-year reporting and proof by plans are distinct duties. -/
def reportingComplies (verifiedVersionApplies initialStatementCoversPrescribedPeriod
    eachLaterStatementComplete hasExplorationDrift qualifyingPlansProduced : Prop) : Prop :=
  verifiedVersionApplies ∧ initialStatementCoversPrescribedPeriod ∧ eachLaterStatementComplete ∧
    (hasExplorationDrift → qualifyingPlansProduced)

end HistoricalAllowance
end QuebecLaw.MiningTax
