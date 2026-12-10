import QuebecLaw.GeneralAndVocationalColleges.Provisions043To083

namespace QuebecLaw.GeneralAndVocationalColleges.Provisions043To083

example : specialFailureFeesChargeable True True True True 2 :=
  ⟨trivial, trivial, trivial, trivial, by decide⟩

example : ¬ specialFailureFeesChargeable True True True True 1 :=
  fun h => (by decide : ¬ 2 ≤ 1) h.2.2.2.2

example : temporarySpendingWithinMonthlyAllowance True True 100 1200 :=
  ⟨trivial, trivial, by decide⟩

example : ¬ legacySinkingFundDateGate True 19910401 :=
  fun h => (by decide : ¬ 19910401 < 19910401) h.2

example : post1991SinkingFundGate True True True 19910401 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ¬ temporaryAdministrationAuthorized True True True 121 :=
  fun h => (by decide : ¬ 121 ≤ 120) h.2.2.2

example : temporaryAdministrationExtensionAuthorized True True 90 :=
  ⟨trivial, trivial, by decide⟩

example : regionalCollegeCrossReferenceApplies True True "30.0.1" :=
  ⟨trivial, trivial, Or.inr (Or.inr (Or.inr rfl))⟩

end QuebecLaw.GeneralAndVocationalColleges.Provisions043To083
