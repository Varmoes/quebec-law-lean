import QuebecLaw.TaxAdministration.Provisions349To435

namespace QuebecLaw.TaxAdministration.Provisions349To435

example : improperRecordUseFineRange false true = (15000, 150000) := rfl
example : unauthorizedRecordAccessFineRange true = (1000, 10000) := rfl

example : penalPrescriptionYears false = 5 := rfl
example : penalPrescriptionYears true = 8 := rfl

example : ordinaryAssessmentObjectionTiming True 90 := by
  simp [ordinaryAssessmentObjectionTiming]

example : ¬ ordinaryAssessmentObjectionTiming True 91 := by
  simp [ordinaryAssessmentObjectionTiming]

example : ¬ assessmentContestationGate True False False false 179 := by
  simp [assessmentContestationGate]

example : assessmentContestationGate True False False false 180 := by
  simp [assessmentContestationGate]

example : ¬ singleApplicantAssessmentJoinder True 2 2 := by
  simp [singleApplicantAssessmentJoinder]

example : ¬ inApplicableEdition False (courtProcedureDefault False) := by
  simp [inApplicableEdition]

end QuebecLaw.TaxAdministration.Provisions349To435
