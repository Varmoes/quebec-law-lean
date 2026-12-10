import QuebecLaw.AccessAndPrivacy.ScopeAndAccess

namespace QuebecLaw.AccessAndPrivacy.ScopeAndAccess

example : publicDocumentInScope True True False True :=
  ⟨trivial, trivial, Or.inr trivial⟩

example : ¬ (ExclusionFacts.mk False False False False False False True False).excluded := by
  intro excluded
  rcases excluded with h | h | h | h | h | h | h
  · exact h
  · exact h
  · exact h
  · exact h
  · exact h
  · exact h
  · exact h.2

example : adoptionFileCommissionException True .section128Point1 :=
  ⟨trivial, Or.inr (Or.inr rfl)⟩

example : ¬ adoptionFileCommissionException True .section123Paragraph6 := by
  intro h
  rcases h.2 with wrong | wrong | wrong <;> contradiction

example : ¬ publicBody True True := fun h => h.2 trivial

example : municipalBody False False False True False True False False :=
  ⟨id, Or.inr (Or.inr (Or.inr (Or.inl ⟨trivial, Or.inr trivial⟩)))⟩

example : committeeAuthority .governmentDepartment = .deputyMinister := rfl

example : ¬ generalAccessRight True True False True := fun h => h.2.2.2 trivial

example : ¬ copyAvailable True True False := fun h => h.2.1 trivial

example : reasonableAccommodationRequired True True True :=
  ⟨trivial, trivial, trivial⟩

end QuebecLaw.AccessAndPrivacy.ScopeAndAccess
