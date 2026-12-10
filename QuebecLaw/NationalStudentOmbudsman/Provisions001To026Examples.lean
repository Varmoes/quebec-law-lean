import QuebecLaw.NationalStudentOmbudsman.Provisions001To026

namespace QuebecLaw.NationalStudentOmbudsman.Provisions001To026

private def applicable : Context := ⟨fun _ => True⟩

example : nationalAppointment applicable True True True True 5 := by
  simp [nationalAppointment, applicable]

example : ¬ nationalAppointment applicable True True True True 6 := by
  simp [nationalAppointment, applicable]

example : ¬ selectionCommitteeDesignation applicable True False True True True := by
  simp [selectionCommitteeDesignation, applicable]

example : statutoryParent applicable False True False := by
  simp [statutoryParent, applicable]

example : ¬ statutoryParent applicable False True True := by
  simp [statutoryParent, applicable]

example : referUnresolvedComplaint applicable False True 10 := by
  simp [referUnresolvedComplaint, applicable]

example : ¬ referUnresolvedComplaint applicable False True 9 := by
  simp [referUnresolvedComplaint, applicable]

example : complaintProcessorWrittenOpinion applicable True True True 15 := by
  simp [complaintProcessorWrittenOpinion, applicable]

example : ¬ complaintProcessorWrittenOpinion applicable True True True 16 := by
  simp [complaintProcessorWrittenOpinion, applicable]

end QuebecLaw.NationalStudentOmbudsman.Provisions001To026
