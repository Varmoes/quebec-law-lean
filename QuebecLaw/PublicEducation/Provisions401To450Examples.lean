import QuebecLaw.PublicEducation.Provisions401To450

namespace QuebecLaw.PublicEducation.Provisions401To450

example : ¬ generalSchoolRegulationHumanitarianExemptionGate True True True True False := by
  simp [generalSchoolRegulationHumanitarianExemptionGate]

example : ¬ regularClassSpecialEducationIntegrationCondition True True True False := by
  simp [regularClassSpecialEducationIntegrationCondition]

example : oversubscribedSchoolEnrolmentCriteriaProcedurallyCompliant True True True True 15 := by
  simp [oversubscribedSchoolEnrolmentCriteriaProcedurallyCompliant]

example : ¬ oversubscribedSchoolEnrolmentCriteriaProcedurallyCompliant True True True True 14 := by
  simp [oversubscribedSchoolEnrolmentCriteriaProcedurallyCompliant]

example : ¬ studentTransferOrExpulsionProcedureCompliant True True True True True 11 := by
  simp [studentTransferOrExpulsionProcedureCompliant]

example : ¬ studentExpulsionNotificationDutiesSatisfied True True True True False := by
  simp [studentExpulsionNotificationDutiesSatisfied]

example : vocationalAdultTeacherConsultationProcedureCompliant True True False False True := by
  simp [vocationalAdultTeacherConsultationProcedureCompliant]

example : ¬ schoolCentreSupplementaryActivityManagementDelegationAvailable True True True True True := by
  simp [schoolCentreSupplementaryActivityManagementDelegationAvailable]

example : ¬ schoolChildcareParentsCommitteeDutySatisfied True True True True True True 6 := by
  simp [schoolChildcareParentsCommitteeDutySatisfied]

example : schoolChildcareParentsCommitteeDutySatisfied True True True True True True 3 := by
  simp [schoolChildcareParentsCommitteeDutySatisfied]

end QuebecLaw.PublicEducation.Provisions401To450
