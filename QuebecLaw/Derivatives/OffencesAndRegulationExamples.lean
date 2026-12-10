import QuebecLaw.Derivatives.OffencesAndRegulation

namespace QuebecLaw.Derivatives.OffencesAndRegulation

example : ¬ materialOrderConductProhibited .trade True True
    ⟨False, False, True, False, False⟩ :=
  fun h => h.2.2 (Or.inr (Or.inl trivial))
example : ¬ registrationRepresentationAllowed True False := And.right
example : portfolioConflictOffence .loanOrGuaranteeToCoveredPerson True True :=
  ⟨trivial, trivial⟩
example : generalFine true 100000 = ⟨200000, 400000⟩ := rfl
example : enhancedFine 3000000 2000000 = ⟨6000000, 12000000⟩ := rfl
example : continuingOffenceCount 2 = some 2 := rfl
example : ¬ recordOpeningCertificateConclusive True True := fun h => h.2 trivial
example : section175Commencement 20250101 (some 20250105) = 20250105 := rfl
example : ¬ governmentNonapplicationExtends True True True := fun h => h.2.2 trivial

end QuebecLaw.Derivatives.OffencesAndRegulation
