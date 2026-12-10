import QuebecLaw.UniversiteDuQuebec.Provisions001To038

namespace QuebecLaw.UniversiteDuQuebec.Provisions001To038Examples

open QuebecLaw.UniversiteDuQuebec.Provisions001To038

example : ¬ universityPresidentAppointment False True True True 5 :=
  fun appointment => appointment.1

example : ¬ universityExpropriationGate True True True True :=
  fun permit => permit.2.2.2 True.intro

example : universityExecutiveCommitteeComposition True True True 6 :=
  ⟨True.intro, True.intro, True.intro, by decide, by decide⟩

example : ¬ universityExecutiveCommitteeComposition True True True 7 :=
  fun council => (by decide : ¬ 7 ≤ 6) council.2.2.2.2

example : academicCouncilBylawApprovalAndCommencement True True True True 19990401 19990401 :=
  ⟨True.intro, True.intro, True.intro, True.intro, rfl⟩

example : ¬ constituentUniversityUnauthorizedContractEffect True True True False True :=
  fun rule => rule.2 ⟨True.intro, True.intro, id⟩ True.intro

end QuebecLaw.UniversiteDuQuebec.Provisions001To038Examples
