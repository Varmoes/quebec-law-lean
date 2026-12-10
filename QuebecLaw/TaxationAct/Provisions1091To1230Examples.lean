import QuebecLaw.TaxationAct.Provisions1091To1230

namespace QuebecLaw.TaxationAct.Provisions1091To1230

private def verified : Context := ⟨fun _ => True⟩

example : signedActualStubAccrual verified True 10 12 1 2 1 (-2) :=
  ⟨trivial, trivial, by decide, by decide⟩

example : ordinaryHalfInclusionRate verified True True 300 150 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : weightedInclusionFractionDvii verified 4 3 3 (13 / 20) :=
  ⟨trivial, by decide, by decide⟩

example : ¬ weightedInclusionFractionBv verified 0 0 0 := by
  intro h
  exact h.2.1 rfl

example : firstPrescribedFormElectionTiming verified True True 100 100 :=
  ⟨trivial, trivial, trivial, rfl⟩

example : ¬ zeroTaxableCapitalGainOnQualifyingGift ⟨fun _ => False⟩ True True 0 := by
  intro h
  exact h.1

end QuebecLaw.TaxationAct.Provisions1091To1230
