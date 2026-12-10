import QuebecLaw.MunicipalTransitAuthorities.Provisions115To149

namespace QuebecLaw.MunicipalTransitAuthorities.Provisions115To149

example : securitySignerAuthorized True 20001231 False False True True := by
  simp [securitySignerAuthorized, historicalScope]

example : ¬ securitySignerAuthorized True 20011231 False False True True := by
  simp [securitySignerAuthorized, historicalScope]

example : ministerialReportTransmissionInTime True 20000415 True 415 := by
  simp [ministerialReportTransmissionInTime, historicalScope]

example : ¬ ministerialReportTransmissionInTime True 20000416 True 416 := by
  simp [ministerialReportTransmissionInTime, historicalScope]

example : ¬ auditorDisqualified True 20001231 False False False True true := by
  simp [auditorDisqualified, historicalScope]

example : ¬ fineWithinStatutoryCeiling True 20001231 false 101 := by
  simp [fineWithinStatutoryCeiling, historicalScope]

example : fineWithinStatutoryCeiling True 20001231 true 500 := by
  simp [fineWithinStatutoryCeiling, historicalScope]

example : ¬ passengerBusPermitBar True 20001231 True True True true := by
  simp [passengerBusPermitBar, historicalScope]

end QuebecLaw.MunicipalTransitAuthorities.Provisions115To149
