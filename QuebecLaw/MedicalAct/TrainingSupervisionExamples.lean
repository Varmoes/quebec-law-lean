import QuebecLaw.MedicalAct.TrainingSupervision

namespace QuebecLaw.MedicalAct.TrainingSupervision

private def verifiedPlacement : Applicability := ⟨True, True⟩

example : secretaryClosesAndNotifies verifiedPlacement True False True :=
  ⟨⟨trivial, trivial⟩, trivial, Or.inr trivial⟩

example : secretaryRefersFileToSyndic verifiedPlacement True True :=
  ⟨⟨trivial, trivial⟩, trivial, trivial⟩

example : ¬ syndicWrittenDecision verifiedPlacement True False False :=
  fun h => h.2.2 id

example : ¬ sanctionHearingGate verifiedPlacement .suspendOrWithdrawTrainingCard False :=
  fun h => h.2

example : decisionEnforceabilityDate verifiedPlacement 125 125 True :=
  ⟨⟨trivial, trivial⟩, trivial, rfl⟩

example : applicationForReliefFromSanction verifiedPlacement 100 110 True True True False :=
  ⟨⟨trivial, trivial⟩, trivial, trivial, trivial, id, by decide⟩

example : ¬ applicationForReliefFromSanction verifiedPlacement 100 109 True True True False :=
  fun h => (by decide : ¬ 100 + 10 ≤ 109) h.2.2.2.2.2

end QuebecLaw.MedicalAct.TrainingSupervision
