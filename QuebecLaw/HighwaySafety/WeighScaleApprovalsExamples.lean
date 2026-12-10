import QuebecLaw.HighwaySafety.WeighScaleApprovals

namespace QuebecLaw.HighwaySafety.WeighScaleApprovals

example : ¬ approvedScale ⟨False⟩ True False := by simp [approvedScale]

example : approvedScale ⟨True⟩ False True := by simp [approvedScale]

example : ¬ zeroBeforeWeighing ⟨True⟩ False True := by simp [zeroBeforeWeighing]

example : procedureSection .wheelLoadIV false true = "15.1" := rfl

example : procedureSection .longPlatform true false = "8" := rfl

example : sumMeasuredLoads [125, 250, 100] = 475 := rfl

example : ("AMOS", "88055-111-SUD") ∈ platformEntries .doublePlatform := by decide

example : ("TROIS-PISTOLES", "11040-132-EST") ∈ platformEntries .longPlatform := by decide

example : ("STONEHAM", "22035-175-NORD") ∈ platformEntries .multiplePlatform := by decide

example : listedWheelLoadScale .wheelLoadIV "INTERCOMP" "LP-600" 111132 = true := rfl

example : listedWheelLoadScale .wheelLoadV "HAENNI" "WL-101" 25848 = true := rfl

example : listedWheelLoadScale .wheelLoadV "HAENNI" "WL-101" 25849 = false := rfl

example : listedWheelLoadScale .wheelLoadV "HAENNI" "WL-101" 25850 = true := rfl

example : listedWheelLoadScale .wheelLoadV "HAENNI" "WL-103" 25850 = false := rfl

end QuebecLaw.HighwaySafety.WeighScaleApprovals
