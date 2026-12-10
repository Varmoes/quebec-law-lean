import QuebecLaw.GatineauCharter.Provisions001To060

namespace QuebecLaw.GatineauCharter.Provisions001To060

example : citySucceedsToPredecessor "Ville de Hull" 20011231 := by
  unfold citySucceedsToPredecessor
  decide

example : ¬ citySucceedsToPredecessor "Ville de Hull" 20020101 := by
  unfold citySucceedsToPredecessor
  decide

example : artsAuditReportTimely True True True 120 := by simp [artsAuditReportTimely]
example : ¬ artsAuditReportTimely True True True 121 := by simp [artsAuditReportTimely]

example : ¬ artsJurisdictionOverOtherMunicipality True True False := by
  simp [artsJurisdictionOverOtherMunicipality]

example : officePresidentDesignationGate True 10 15 := by simp [officePresidentDesignationGate]
example : ¬ officePresidentDesignationGate True 9 15 := by simp [officePresidentDesignationGate]
example : officeDisqualification False True true := by simp [officeDisqualification]
example : ¬ officeDisqualification False True false := by simp [officeDisqualification]
example : officeActivityReportDue True 0 := by simp [officeActivityReportDue]

end QuebecLaw.GatineauCharter.Provisions001To060
