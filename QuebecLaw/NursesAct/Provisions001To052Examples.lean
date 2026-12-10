import QuebecLaw.NursesAct.Provisions001To052

namespace QuebecLaw.NursesAct.Provisions001To052

example (law : Applicability) (verified : law.verifiedArchivedApplicability) :
    boardComposition law 15 True True True :=
  ⟨verified, rfl, trivial, trivial, trivial⟩

example (law : Applicability) (verified : law.verifiedArchivedApplicability) :
    sectionFinancialIntervention law 15 10 True False :=
  ⟨verified, Or.inl trivial, by decide, by decide, by decide⟩

example (law : Applicability) :
    ¬ sectionBylawDisallowance law 15 9 True True := by
  intro disallowed
  exact (by decide : ¬ 2 * 15 ≤ 3 * 9) disallowed.2.2.2.2.2

example (law : Applicability) (verified : law.verifiedArchivedApplicability) :
    regionalEnrolmentRoute law True False False True True True :=
  ⟨verified, trivial, Or.inr ⟨trivial, trivial, trivial⟩⟩

example (law : Applicability) : ¬ certifiedBylawTransmission law 11 True := by
  intro transmission
  exact (by decide : ¬ 11 ≤ 10) transmission.2.1

example (law : Applicability) (verified : law.verifiedArchivedApplicability) :
    reservedActivityLegalGate law False False True False :=
  ⟨verified, Or.inr (Or.inr (Or.inl trivial))⟩

example (law : Applicability) :
    ¬ specializedNurseAuthority law True False True True := by
  intro authorized
  exact authorized.2.2.1

end QuebecLaw.NursesAct.Provisions001To052
