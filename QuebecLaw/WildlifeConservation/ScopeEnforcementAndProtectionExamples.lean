import QuebecLaw.WildlifeConservation.ScopeEnforcementAndProtection

open QuebecLaw.WildlifeConservation.ScopeEnforcementAndProtection

example : resident 183 True False := Or.inl ⟨trivial, by decide⟩

example : ¬ resident 182 True False := by simp [resident]

example : ¬ identificationEntryAuthorized True True False True := fun h => h.2.2.1

example : unknownOwnerConfiscation 10 True True True :=
  ⟨trivial, trivial, Or.inl ⟨trivial, by decide⟩⟩

example : ¬ unknownOwnerConfiscation 10 True True False := by
  simp [unknownOwnerConfiscation]

example : ¬ confiscationNoticeCompliant 2 True True := by simp [confiscationNoticeCompliant]

example : ¬ quebecOriginPresumed True True := fun h => h.2 trivial

example : separateConsultationRequired True := trivial
