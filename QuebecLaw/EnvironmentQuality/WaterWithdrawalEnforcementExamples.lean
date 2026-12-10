import QuebecLaw.EnvironmentQuality.WaterWithdrawalEnforcement

namespace QuebecLaw.EnvironmentQuality.WaterWithdrawalEnforcement

example : ordinaryReportIntervalYears 1 = 9 := rfl
example : ¬ coveredActivityProhibited True True True := fun h => h.2.2 trivial
example : administrativePenaltyDollars .s95_1 false = 3500 := rfl
example : offenceFineBounds .s90 false = (7500, 1500000) := rfl
example : maximumImprisonmentMonths .s94 true = some 36 := rfl
example : legacyCommencementNoticeComplies True True 30 := fun _ => ⟨trivial, by decide⟩
example : evaluationIntervalYears false = 5 := rfl
example : ¬ predecessorProvisionPreserved True False := fun h => h.2

end QuebecLaw.EnvironmentQuality.WaterWithdrawalEnforcement
