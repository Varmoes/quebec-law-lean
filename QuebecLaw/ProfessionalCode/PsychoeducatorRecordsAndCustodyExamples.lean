import QuebecLaw.ProfessionalCode.PsychoeducatorRecordsAndCustody

namespace QuebecLaw.ProfessionalCode.PsychoeducatorRecordsAndCustody

example : ¬ individualRecordRequired True False True := by
  simp [individualRecordRequired]

example : ¬ recordDestructionPermitted True 4 := by
  simp [recordDestructionPermitted]

example : ¬ institutionalRecordQualifies False True True True := by
  simp [institutionalRecordQualifies]

example : ¬ officeConfidentialityEscalationComplies True True False True := by
  simp [officeConfidentialityEscalationComplies]

example : extendedAbsenceRequirements False 5 := by
  simp [extendedAbsenceRequirements]

example : ¬ extendedAbsenceRequirements False 6 := by
  simp [extendedAbsenceRequirements]

example : permanentCessationNoticeComplies True True False False True 15 := by
  simp [permanentCessationNoticeComplies]

example : ¬ temporarySanctionClientNoticeRequired True 6 := by
  simp [temporarySanctionClientNoticeRequired]

example : temporarySanctionClientNoticeRequired True 7 := by
  simp [temporarySanctionClientNoticeRequired]

end QuebecLaw.ProfessionalCode.PsychoeducatorRecordsAndCustody
