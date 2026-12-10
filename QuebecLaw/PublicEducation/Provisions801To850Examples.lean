import QuebecLaw.PublicEducation.Provisions801To850

namespace QuebecLaw.PublicEducation.Provisions801To850

example : ¬ dwellingInspectionEntryAuthorized ⟨True⟩ True True True False False := by
  simp [dwellingInspectionEntryAuthorized]

example : ¬ initialAdministrativeSuspensionWithinAuthority ⟨True⟩ True True True True 7 := by
  simp [initialAdministrativeSuspensionWithinAuthority]

example : reprisalFineWithinBounds ⟨True⟩ True false true 500000 := by
  simp [reprisalFineWithinBounds, fineInRange]

example : ¬ reprisalFineWithinBounds ⟨True⟩ True false true 500001 := by
  simp [reprisalFineWithinBounds, fineInRange]

example : ¬ localEducationAuthorityMayProsecute ⟨True⟩ True True True True := by
  simp [localEducationAuthorityMayProsecute]

end QuebecLaw.PublicEducation.Provisions801To850
