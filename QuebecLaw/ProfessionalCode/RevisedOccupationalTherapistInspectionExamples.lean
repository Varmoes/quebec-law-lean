import QuebecLaw.ProfessionalCode.RevisedOccupationalTherapistInspection

namespace QuebecLaw.ProfessionalCode.RevisedOccupationalTherapistInspection

example : ¬archivedApplicability True 20261102 := by simp [archivedApplicability]
example : ¬committeeMemberEligible True False 4 := by simp [committeeMemberEligible]
example : ¬consecutiveAppointmentPermitted 3 := by simp [consecutiveAppointmentPermitted]
example : decisionAdopted 2 4 True := by simp [decisionAdopted]
example : ¬questionnaireResponseCompliant True True 10 32 := by
  simp [questionnaireResponseCompliant, withinDays]
example : noticeBeforeRequestedMeetingCompliant True False 10 10 := by
  simp [noticeBeforeRequestedMeetingCompliant]
example : ¬committeeObservationTimely 10 26 := by simp [committeeObservationTimely, withinDays]
example : predecessorProcedureContinues True True := by simp [predecessorProcedureContinues]

end QuebecLaw.ProfessionalCode.RevisedOccupationalTherapistInspection
