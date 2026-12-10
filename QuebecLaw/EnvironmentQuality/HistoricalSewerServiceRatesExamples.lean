import QuebecLaw.EnvironmentQuality.HistoricalSewerServiceRates

namespace QuebecLaw.EnvironmentQuality.HistoricalSewerServiceRates

example : ¬ restorationRequired36 ⟨False⟩ True := by simp [restorationRequired36]
example : ¬ restorationCharge36 ⟨True⟩ True 1001 := by simp [restorationCharge36]
example : objectionTimely42 ⟨True⟩ True 10 := by simp [objectionTimely42]
example : halfSubscriptionUnits45 2 = 4 := rfl
example : applicationAndPermitForms49 .sewer = (7, 9) := rfl
example : administrativePenaltyDollars .s62 false = 10000 := rfl
example : fineDollars .s68 true = (10000, 1000000) := rfl
example : optionalImprisonmentMonths .s67 false = none := rfl
example : ¬ residualOffenceGround69 ⟨True⟩ True True := by simp [residualOffenceGround69]

end QuebecLaw.EnvironmentQuality.HistoricalSewerServiceRates
