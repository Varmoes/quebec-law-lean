import QuebecLaw.FinancialSector.TribunalHearingAndEvidence

namespace QuebecLaw.FinancialSector.TribunalHearingAndEvidence

example : ¬ selfRecusalSuspends True True False := fun h => h.2.1 trivial
example : filedRecusalSuspends True False := ⟨trivial, id⟩
example : withdrawalCompliant False False False True := Or.inr trivial
example : ¬ hearingLocationCompliant True False True := fun h => h.1 trivial
example : remoteWitnessCompliant True True True False True True :=
  ⟨trivial, trivial, trivial, Or.inr ⟨trivial, trivial⟩⟩
example : ¬ attendeeSoundRecordingPermitted True True := fun h => h.2 trivial
example : subpoenaCompliant True True 5 True True True :=
  ⟨trivial, trivial, Or.inr ⟨trivial, trivial⟩, fun _ => trivial⟩
example : ¬ expertDisclosureCompliant True none 0 29 :=
  fun h => (by decide : ¬ 30 ≤ 29) h.2
example : ¬ hearsayAdmissible False True := And.left
example : instrumentPleadingRequired False False := fun h => h.elim id id
example : ¬ decisionTransmissionCompliant True True False True := fun h => h.2.1 trivial
example : transitionalRulesApply 20230331 True := ⟨Nat.le_refl _, trivial⟩
example : ¬ replacedPreviousRulesOn 20230330 := by unfold replacedPreviousRulesOn rulesInForceOn commencementDate; decide

end QuebecLaw.FinancialSector.TribunalHearingAndEvidence
