import QuebecLaw.TaxationAct.Provisions8661To8687

namespace QuebecLaw.TaxationAct.Provisions8661To8687

private def verified : Context := ⟨fun _ => True⟩

example : intellectualPropertyDeductionRecapture verified True True 50 20 30 :=
  ⟨trivial, trivial, trivial, rfl⟩

example : ¬ finalProtectionDenialTriggersRecapture verified True True True :=
  fun h => h.2.2.2 trivial

example : subsequentDirectRecaptureCap verified True True 100 30 70 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : documentChangeAssessmentBalanceDueDay verified True True 40 50 40 :=
  ⟨trivial, trivial, trivial, rfl⟩

end QuebecLaw.TaxationAct.Provisions8661To8687
