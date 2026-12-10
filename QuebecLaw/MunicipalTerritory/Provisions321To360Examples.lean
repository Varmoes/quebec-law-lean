import QuebecLaw.MunicipalTerritory.Provisions321To360

namespace QuebecLaw.MunicipalTerritory.Provisions321To360

example : ¬ SpellingCorrection210_19 True True True 59 := by simp [SpellingCorrection210_19]
example : NameChangeEffectiveDate210_20 20260201 (some 20260301) = 20260301 := rfl
example : RCMPopulation210_22 [200, 300] 10 = 510 := rfl
example : ¬ CouncilWardenMajority210_26 True True True 5 10 := by simp [CouncilWardenMajority210_26]
example : ¬ DirectElectionBylaw210_29_1 True True := by simp [DirectElectionBylaw210_29_1]
example : ConstitutionOpinion210_31 True 45 := by simp [ConstitutionOpinion210_31]
example : ¬ ConstitutionOpinion210_31 True 46 := by simp [ConstitutionOpinion210_31]
example : AmalgamationOpinion210_44 True True 60 := by simp [AmalgamationOpinion210_44]
example : ¬ AmalgamationOpinion210_44 True True 61 := by simp [AmalgamationOpinion210_44]

end QuebecLaw.MunicipalTerritory.Provisions321To360
