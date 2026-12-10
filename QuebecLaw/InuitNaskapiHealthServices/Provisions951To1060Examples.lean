import QuebecLaw.InuitNaskapiHealthServices.Provisions951To1060

namespace QuebecLaw.InuitNaskapiHealthServices.Provisions951To1060

example : institutionEmergencyRemoteMeeting True True True 4 6 := by
  simp [institutionEmergencyRemoteMeeting]

example : ¬ institutionEmergencyRemoteMeeting True True True 3 6 := by
  simp [institutionEmergencyRemoteMeeting]

example : ¬ historicalNordDuQuebecScope True True True False := by
  simp [historicalNordDuQuebecScope]

example : ¬ historicalNordDuQuebecScope False True False False := by
  simp [historicalNordDuQuebecScope]

example : naskapiInstitutionScope True True True := by
  simp [naskapiInstitutionScope]

example : historicalMinisterNotifications True 245 := by
  simp [historicalMinisterNotifications]

end QuebecLaw.InuitNaskapiHealthServices.Provisions951To1060
