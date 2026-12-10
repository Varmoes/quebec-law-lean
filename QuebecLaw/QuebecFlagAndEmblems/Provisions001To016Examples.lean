import QuebecLaw.QuebecFlagAndEmblems.Provisions001To016

namespace QuebecLaw.QuebecFlagAndEmblems.Provisions001To016

private def verified : Context := ⟨fun _ => True⟩

example : flagConformsToStatutoryDescription verified True True True 9 6 := by
  simp [flagConformsToStatutoryDescription, verified]
example : ¬ flagConformsToStatutoryDescription verified True True True 0 0 := by
  simp [flagConformsToStatutoryDescription]
example : isQuebecFlagDay verified 2000 1 21 := by simp [isQuebecFlagDay, verified]
example : ¬ isQuebecFlagDay verified 1999 1 21 := by simp [isQuebecFlagDay]
example : isNamedStatutoryEmblem verified .bird "snowy owl" "Nyctea scandiaca" := by
  simp [isNamedStatutoryEmblem, statutoryEmblemNames, verified]
example : emblemUseProhibited verified True False True := by simp [emblemUseProhibited, verified]
example : ¬ emblemUseProhibited verified True False False := by simp [emblemUseProhibited]
example : emblemOffenceFineWithinBounds verified True True 50000 := by
  simp [emblemOffenceFineWithinBounds, verified]
example : ¬ emblemOffenceFineWithinBounds verified True True 50001 := by
  simp [emblemOffenceFineWithinBounds]
example : ¬ governmentDesignationRequired ⟨fun _ => False⟩ := by simp [governmentDesignationRequired]

end QuebecLaw.QuebecFlagAndEmblems.Provisions001To016
