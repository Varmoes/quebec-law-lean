import QuebecLaw.ProfessionalCode.ProfessionalTechnologistsTrainingCommittee

namespace QuebecLaw.ProfessionalCode.ProfessionalTechnologistsTrainingCommittee

example : compositionValid 2 1 2 True True := by
  unfold compositionValid
  decide

example : mustConveneOnRequest 3 := by
  unfold mustConveneOnRequest
  decide

example : ¬ quorumMet 2 2 0 := by
  unfold quorumMet
  decide

example : transmissionSatisfied False (fun _ => True) (fun _ => False) := by
  intro recipient
  exact ⟨True.intro, False.elim⟩

example : firstCommitteeExceptionApplies True 1 1 := by
  unfold firstCommitteeExceptionApplies
  decide

example : appointmentTermYears true = 2 ∧ appointmentTermYears false = 3 :=
  ⟨rfl, rfl⟩

end QuebecLaw.ProfessionalCode.ProfessionalTechnologistsTrainingCommittee
