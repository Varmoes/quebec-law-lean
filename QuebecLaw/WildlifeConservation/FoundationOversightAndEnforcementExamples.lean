import QuebecLaw.WildlifeConservation.FoundationOversightAndEnforcement

namespace QuebecLaw.WildlifeConservation.FoundationOversightAndEnforcement

example : ¬ federalFisheryRegulationAuthorized False True := And.left
example : pilotProjectDurationCompliant 4 1 := ⟨Nat.le_refl _, Nat.le_refl _⟩
example : ¬ individualProtectiveOrderPermitted .english True True True True True False 91 :=
  fun h => (by decide : ¬ 91 ≤ 90) h.2.2.2
example : individualProtectiveOrderThreat .french True False True := ⟨trivial, Or.inr trivial⟩
example : ¬ individualProtectiveOrderThreat .english True False True := fun h => h.2.1
example : statutoryFine .section165 true = ⟨3000, 15000⟩ := rfl
example : section171_2Fine false true = ⟨6000, 150000⟩ := rfl
example : ¬ penalProceedingTimely true True True False := And.right
example : repeatLicenceMeasureMonths 24 true = 72 := rfl
example : governmentDesignatedMinisterException 43 := Or.inr rfl

end QuebecLaw.WildlifeConservation.FoundationOversightAndEnforcement
