import QuebecLaw.IndustrialAccidents.MedicalExaminationsAndEvaluationBureau

namespace QuebecLaw.IndustrialAccidents

example : commissionMayReferMedicalReportToBureau true = true := by decide
example : quebecHealthInsuranceBoardRemunerationResponse true true = some .recoverPayment :=
  by decide
example : industrialInjuryRecordSender .publicUnderG1_021 true true = some .santeQuebec := by decide
example : industrialInjuryRecordSender .institutionUnderS5 true true = some .treatingInstitution :=
  by decide
example : industrialInjuryRecordResponseTimely 7 = false := by decide
example : lateIndustrialInjuryRecordForfeitsServicePayment true true false = false := by decide
example : employerMayRequireIndustrialInjuryExamination true true [.diagnosis] = true := by decide
example : employerMayRequireIndustrialInjuryExamination true true [] = false := by decide
example : industrialInjuryWorkerMustAttendEmployerExamination true true false = false := by decide
example : employerMedicalContestRequirementsMet true true true [.diagnosis] 30 = true := by decide
example : employerMedicalContestRequirementsMet true true true [.diagnosis] 31 = false := by decide
example : attendingProfessionalSupplementaryReportCompliant true true true true 30 = true :=
  by decide
example : commissionMedicalBureauReferralUnder212_1Compliant true true false = false := by decide
example : medicalEvaluationBureauRosterRemainsInForce false = true := by decide
example : medicalEvaluationBureauConcurrentMembershipProhibited true .other = false := by decide

end QuebecLaw.IndustrialAccidents
