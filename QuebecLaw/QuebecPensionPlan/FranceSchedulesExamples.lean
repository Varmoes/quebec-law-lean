import QuebecLaw.QuebecPensionPlan.FranceSchedules

namespace QuebecLaw.QuebecPensionPlan.FranceSchedules

example : ¬ newFrenchSchemeCoverage True True False := by
  simp [newFrenchSchemeCoverage]

example : eligibleInsurancePeriods [1, 2, 3] [2, 3, 4] (fun n => 1 < n) = [2, 3, 4] := by
  decide

example : preserveSharedCostPension 100 40 50 := by
  simp [preserveSharedCostPension]

example : ¬ preserveSharedCostPension 100 40 60 := by
  simp [preserveSharedCostPension]

example : ¬ chapterTwoRepealApplies True True := by
  simp [chapterTwoRepealApplies]

example : ¬ receivingAgencyUseAllowed False False False False False := by
  simp [receivingAgencyUseAllowed]

example : receivingPartyOnwardReleaseAllowed False False True False False := by
  simp [receivingPartyOnwardReleaseAllowed]

example : ordinaryCommencementMonth 11 = 13 := rfl
example : disabilityTransitionCommencementYear 2017 = 2018 := rfl
example : arrangementCommencementMonth (ordinaryCommencementMonth 11) = 13 := rfl

example : ¬ inApplicableEdition False (frenchFamilyBenefit True False False) := by
  simp [inApplicableEdition]

end QuebecLaw.QuebecPensionPlan.FranceSchedules
