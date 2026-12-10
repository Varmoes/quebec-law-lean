import QuebecLaw.RealEstateBrokerage.MinisterialOrdersAndPenalties

namespace QuebecLaw.RealEstateBrokerage.MinisterialOrdersAndPenalties

example : provisionalOrderAvailable True 15 := ⟨trivial, Nat.le_refl _⟩
example : statutoryPenaltyDollars false = 1000 := rfl
example : continuingFailureCount 3 = some 3 := rfl
example : duplicatePenaltyBar True True True True := ⟨trivial, trivial, trivial, trivial⟩
example : ¬ officerSolidarilyLiable True True True := fun h => h.2.2 trivial
example : recoveryCertificateAvailable .organizationConsidersEvasionAttempt True 0 :=
  ⟨trivial, trivial⟩
example : repeatFine (brokerageFine true) = ⟨6000, 300000⟩ := rfl
example : ¬ penalPrescriptionOpen True False := And.right
example : formEffectiveDate 5 (some 6) = 6 := rfl

end QuebecLaw.RealEstateBrokerage.MinisterialOrdersAndPenalties
