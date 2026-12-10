import QuebecLaw.NaturalGasStorageAndPipelines.Provisions152To201

namespace QuebecLaw.NaturalGasStorageAndPipelines.Provisions152To201Examples

open QuebecLaw.NaturalGasStorageAndPipelines.Provisions152To201

example : ¬ storageTitleSuspensionEffectiveDate False 20260612 20260612 :=
  fun effect => effect.1

example : preDecisionNoticeAndObservationsDuty True True True 15 :=
  ⟨True.intro, fun _ => ⟨True.intro, by decide⟩⟩

example : ¬ preDecisionNoticeAndObservationsDuty True True True 14 :=
  fun duty => (by decide : ¬ 15 ≤ 14) (duty.2 True.intro).2

example : ¬ duplicateMonetaryPenaltyBar True True True True True 2 :=
  fun bar => (by decide : ¬ 2 ≤ 1) (bar.2 ⟨True.intro, True.intro, True.intro, True.intro⟩)

example : section190MonetaryPenalty True True false 10000 :=
  ⟨True.intro, True.intro, rfl⟩

example : administrativePenaltyPrescription True True False True :=
  ⟨True.intro, fun _ => True.intro, fun ordinary => ordinary True.intro⟩

end QuebecLaw.NaturalGasStorageAndPipelines.Provisions152To201Examples
