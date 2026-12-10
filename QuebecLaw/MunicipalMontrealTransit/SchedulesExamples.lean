import QuebecLaw.MunicipalMontrealTransit.Schedules

namespace QuebecLaw.MunicipalMontrealTransit.Schedules

example : listedMunicipalities.length = 132 := rfl

example : "Ville de Bedford" ∈ listedMunicipalities := by decide
example : "Canton de Bedford" ∈ listedMunicipalities := by decide

example : municipalityWithinStatutoryMeaning True False "Ville de Bedford" False :=
  ⟨trivial, id, Or.inl (by decide)⟩

example : municipalityWithinStatutoryMeaning True False "Another municipality" True :=
  ⟨trivial, id, Or.inr trivial⟩

example : predecessorProvisionExcepted 77 2 :=
  Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, Or.inr rfl⟩)))

example : predecessorProvisionRepealed True True 77 3 :=
  ⟨trivial, trivial, by
    unfold predecessorProvisionExcepted
    simp⟩

end QuebecLaw.MunicipalMontrealTransit.Schedules
