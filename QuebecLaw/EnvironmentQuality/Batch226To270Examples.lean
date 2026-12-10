import QuebecLaw.EnvironmentQuality.Batch226To270

namespace QuebecLaw.EnvironmentQuality.Batch226To270

example : nonObjectionCertificateRequired False True := Or.inr trivial

example : ¬ cessationGate True False := fun h => h.2

example : groundsSystemGate False False True :=
  Or.inr ⟨id, trivial⟩

example : exclusiveWaterPlantPrivilegeGate True True True 25 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ¬ exclusiveWaterPlantPrivilegeGate True True True 26 :=
  fun h => (by decide : ¬ 26 ≤ 25) h.2.2.2

example : ¬ qualifiesAsWetland True True False True :=
  fun h => h.2.2 trivial

example : zoneReevaluationIntervalConforms 10 := by unfold zoneReevaluationIntervalConforms; decide
example : ¬ zoneReevaluationIntervalConforms 11 := by unfold zoneReevaluationIntervalConforms; decide

example : wetlandAuthorizationMustBeRefused True := trivial

end QuebecLaw.EnvironmentQuality.Batch226To270
