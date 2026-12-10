import QuebecLaw.HealthSystemGovernance.Provisions001To100

namespace QuebecLaw.HealthSystemGovernance.Provisions001To100

example (law : Applicability) : ¬ territorialScope law True False := by
  intro applies
  exact applies.2 (Or.inl trivial)

example (law : Applicability) (h : law.verifiedArchivedApplicability) :
    ceasingPostDischargeLodging law False True True :=
  ⟨h, Or.inr ⟨trivial, trivial⟩⟩

example (law : Applicability) : ¬ ceasingPostDischargeLodging law False True False := by
  intro cessation
  rcases cessation.2 with home | alternate
  · exact home
  · exact alternate.2

example (law : Applicability) : ¬ filingSystemFunction law False True True := by
  intro function
  exact function.2.1

example (law : Applicability) (h : law.verifiedArchivedApplicability) :
    boardQuorum law 15 8 True False :=
  ⟨h, by decide, Or.inl trivial⟩

example (law : Applicability) : ¬ boardQuorum law 15 7 True False := by
  intro quorum
  exact (by decide : ¬ 15 < 7 * 2) quorum.2.1

example (law : Applicability) : ¬ institutionDelegationGate law True True := by
  intro delegation
  exact delegation.2.2 trivial

example (law : Applicability) : ¬ confidentialityIncidentNotice law True True False := by
  intro notices
  exact (notices.2 trivial).2

example (law : Applicability) (h : law.verifiedArchivedApplicability) :
    substitutePublicHealthDirectorTrigger law False True False :=
  ⟨h, Or.inr (Or.inl trivial)⟩

end QuebecLaw.HealthSystemGovernance.Provisions001To100
