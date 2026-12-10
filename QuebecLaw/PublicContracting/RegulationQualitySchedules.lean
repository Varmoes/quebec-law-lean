namespace QuebecLaw.PublicContracting.RegulationQualitySchedules

/-- Supply Schedule 1 and construction Schedule 4. Each tender must reach
    the disclosed acceptable level on every selected criterion. -/
def lowestPriceQualityGate (editionApplies levelsSpecifiedForEveryCriterion : Prop)
    (meetsAcceptableLevel : List Bool) : Prop :=
  editionApplies ∧ levelsSpecifiedForEveryCriterion ∧
    3 ≤ meetsAcceptableLevel.length ∧ meetsAcceptableLevel.all id = true

/-- Supply Schedule 2 and construction Schedule 5. Weights are whole percentages
    for this bounded grid check. Ranking and adjusted price are separate. -/
def adjustedPriceGridRequirements (editionApplies levelsSpecifiedForEveryCriterion : Prop)
    (wholePercentWeights : List Nat) : Prop :=
  editionApplies ∧ levelsSpecifiedForEveryCriterion ∧
    3 ≤ wholePercentWeights.length ∧ wholePercentWeights.sum = 100

def criterionHasAcceptableScore (score : Nat) : Prop :=
  70 ≤ score ∧ score ≤ 100

end QuebecLaw.PublicContracting.RegulationQualitySchedules
