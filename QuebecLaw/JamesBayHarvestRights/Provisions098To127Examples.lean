import QuebecLaw.JamesBayHarvestRights.Provisions098To127

namespace QuebecLaw.JamesBayHarvestRights.Provisions098To127

example : chairAppointmentAuthorityForCycleYear ⟨2, by decide⟩ = "Makivik Corporation" := rfl
example : ordinaryCommitteeQuorum True 5 := ⟨trivial, by decide⟩
example : ¬ ordinaryCommitteeQuorum False 9 := fun h => h.1
example : committeeDecisionCarries 3 3 True := Or.inr ⟨rfl, trivial⟩
example : requestedMeetingConvocationTimely True 5 20 := ⟨trivial, by decide, by decide⟩
example : secretariatStaffingComplies True True 4 := Or.inr ⟨trivial, trivial⟩
example : ¬ speciesListChangePermitted True False := fun h => h.2

end QuebecLaw.JamesBayHarvestRights.Provisions098To127
