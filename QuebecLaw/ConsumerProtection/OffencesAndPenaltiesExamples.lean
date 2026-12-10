import QuebecLaw.ConsumerProtection.OffencesAndPenalties

namespace QuebecLaw.ConsumerProtection.OffencesAndPenalties

example : ¬ correctionOrderMayIssue True True True True False False := by
  simp [correctionOrderMayIssue]

example : penalPrescriptionYears .plannedObsolescence227Point0Point4 = 5 := by rfl
example : penalPrescriptionYears .otherActOrRegulationOffence = 2 := by rfl

example : ¬ localPenalProceedingAuthorized True (.municipality True True) := by
  simp [localPenalProceedingAuthorized, LocalProsecutor.territorialAuthority]

example : ¬ localPenalProceedingAuthorized True (.creeNationGovernment True True True) := by
  simp [localPenalProceedingAuthorized, LocalProsecutor.territorialAuthority]

example : ¬ officeHasMandate .repealedH := by simp [officeHasMandate, OfficeMandate.assigned]
example : ¬ appointmentTermCompliant .otherMember 4 := by
  simp [appointmentTermCompliant, OfficeRole.maximumTermYears]

end QuebecLaw.ConsumerProtection.OffencesAndPenalties
