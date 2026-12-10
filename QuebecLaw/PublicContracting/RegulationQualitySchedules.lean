namespace QuebecLaw.PublicContracting.RegulationQualitySchedules

/-- Supply Schedule 1 and construction Schedule 4. Each tender must reach
    the disclosed acceptable level on every selected criterion. -/
def lowestPriceQualityGate (editionApplies levelsSpecifiedForEveryCriterion : Prop)
    (meetsAcceptableLevel : List Bool) : Prop :=
  editionApplies ∧ levelsSpecifiedForEveryCriterion ∧
    3 ≤ meetsAcceptableLevel.length ∧ meetsAcceptableLevel.all id = true

/-- Supply Schedule 2 and construction Schedule 5. Weights are whole percentages
    for this bounded grid check. -/
def adjustedPriceGridRequirements (editionApplies levelsSpecifiedForEveryCriterion : Prop)
    (wholePercentWeights : List Nat) : Prop :=
  editionApplies ∧ levelsSpecifiedForEveryCriterion ∧
    3 ≤ wholePercentWeights.length ∧ wholePercentWeights.sum = 100

def criterionHasAcceptableScore (score : Nat) : Prop :=
  70 ≤ score ∧ score ≤ 100

/-- An evaluation criterion with a whole-percentage weight and an integer score. -/
structure ScoredCriterion where
  weightPercent : Nat
  points : Nat
  hasDisclosedMinimum : Bool

/-- The weighted score in hundredths of a point. Retains the fraction until comparison. -/
def weightedScoreHundredths (criteria : List ScoredCriterion) : Nat :=
  (criteria.map fun criterion => criterion.weightPercent * criterion.points).sum

/-- A disclosed per-criterion minimum is additional to the final score of 70. -/
def adjustedTenderQualityGate (criteria : List ScoredCriterion) : Prop :=
  (∀ criterion ∈ criteria, criterion.points ≤ 100 ∧
    (criterion.hasDisclosedMinimum = true → criterionHasAcceptableScore criterion.points)) ∧
  7000 ≤ weightedScoreHundredths criteria

inductive DisclosedMarginRange
  | supply | constructionWork | mixedConstructionAndProfessionalServices

/-- K in basis points, with the increased maximum only for the listed mixed contracts. -/
def disclosedMarginAllowed (range : DisclosedMarginRange) (basisPoints : Nat) : Prop :=
  1500 ≤ basisPoints ∧ basisPoints ≤ match range with
    | .supply | .constructionWork => 3000
    | .mixedConstructionAndProfessionalServices => 4000

/-- Scaled numerator of 1 + K × (score − 70) / 30, for an eligible quality score.
    The common denominator is 30,000,000. -/
def qualityFactorNumerator (scoreHundredths marginBasisPoints : Nat) : Nat :=
  30000000 + marginBasisPoints * (scoreHundredths - 7000)

/-- Compare exact adjusted prices by cross multiplication. Statutory applicability,
    the disclosed grid, both tenders' quality gates and the margin bounds are separate inputs. -/
def adjustedPriceNoGreater (leftPriceCents leftScoreHundredths rightPriceCents
    rightScoreHundredths marginBasisPoints : Nat) : Prop :=
  leftPriceCents * qualityFactorNumerator rightScoreHundredths marginBasisPoints ≤
    rightPriceCents * qualityFactorNumerator leftScoreHundredths marginBasisPoints

end QuebecLaw.PublicContracting.RegulationQualitySchedules
