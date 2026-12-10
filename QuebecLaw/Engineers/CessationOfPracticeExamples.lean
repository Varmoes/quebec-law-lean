import QuebecLaw.Engineers.CessationOfPractice

namespace QuebecLaw.Engineers.CessationOfPractice

example : historicalApplicability True 20230322 False :=
  ⟨trivial, Or.inl (by decide)⟩

example : ¬ historicalApplicability True 20230323 False :=
  fun h => h.2.elim (by decide) False.elim

example : historicalApplicability True 20230323 True :=
  ⟨trivial, Or.inr trivial⟩

example : ¬ cessationScope True True True True :=
  fun h => h.2.2.1 trivial

example : eligiblePermanentTransferee True True False True True :=
  ⟨trivial, trivial, Or.inr ⟨trivial, trivial⟩⟩

example : permanentEventResponseCompliant True True True True False 15 :=
  ⟨trivial, trivial, by decide, fun _ => trivial, fun h => False.elim (h trivial)⟩

example : ¬ minimumRetentionElapsed True True 13 9 :=
  fun h => h.2.elim (fun h₁ => (by decide : ¬ 10 ≤ 9) h₁.2)
    (fun h₂ => h₂.1 trivial)

example : ¬ temporaryCustodianHasNoticeDuty True True 6 :=
  fun h => (by decide : ¬ 6 < 6) h.2.2

example : temporaryCustodianHasNoticeDuty True True 7 :=
  ⟨trivial, trivial, by decide⟩

example : restrictionCustodianFoundTimely True True 15 :=
  ⟨trivial, trivial, by decide⟩

end QuebecLaw.Engineers.CessationOfPractice
