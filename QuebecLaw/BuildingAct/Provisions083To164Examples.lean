import QuebecLaw.BuildingAct.Provisions083To164

namespace QuebecLaw.BuildingAct.Provisions083To164

example : ¬ multipleLicenceGuarantorProhibition True 2 True := by
  simp [multipleLicenceGuarantorProhibition]

example : licenceApplicationRulingTimely True 60 := by
  simp [licenceApplicationRulingTimely]

example : ¬ licenceApplicationRulingTimely False 60 := by
  simp [licenceApplicationRulingTimely]

example : ¬ restrictedContractPerformanceMustCease True True True False True False False := by
  simp [restrictedContractPerformanceMustCease]

example : restrictedContractPerformanceMustCease True True True True True True False := by
  simp [restrictedContractPerformanceMustCease]

example : ¬ ordinaryLicenceCessationAfterGuarantorDeparture True true 90 False := by
  simp [ordinaryLicenceCessationAfterGuarantorDeparture]

example : ordinaryLicenceCessationAfterGuarantorDeparture True false 90 False := by
  simp [ordinaryLicenceCessationAfterGuarantorDeparture]

example : ¬ adverseLicenceDecisionProcedureSatisfied True True True 9 := by
  simp [adverseLicenceDecisionProcedureSatisfied]

example : provisionalAppointmentObservationsSafeguardSatisfied True False True 10 True := by
  simp [provisionalAppointmentObservationsSafeguardSatisfied]

example : ¬ compensationSubrogationLimit True True 500 501 := by
  simp [compensationSubrogationLimit]

example : ¬ inspectionCertificateRequired True True True True := by
  simp [inspectionCertificateRequired]

end QuebecLaw.BuildingAct.Provisions083To164
