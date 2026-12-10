import QuebecLaw.QuebecCityCharter.Provisions051To100

namespace QuebecLaw.QuebecCityCharter.Provisions051To100

example : wardCouncilLegalName "Saint-Roch" = "Le conseil de quartier de Saint-Roch" := by decide
example : ¬ wardCouncilHeadOfficeLocationAllowed False True False := by
  simp [wardCouncilHeadOfficeLocationAllowed]
example : wardRegistryChangeNotificationTimely 60 True := by
  simp [wardRegistryChangeNotificationTimely]
example : ¬ wardRegistryChangeNotificationTimely 61 True := by
  simp [wardRegistryChangeNotificationTimely]
example : ¬ consultationPolicyPublicNoticeTimely 14 := by simp [consultationPolicyPublicNoticeTimely]
example : artsCouncilOrdinaryAppointmentGate True False True True 6 9 := by
  simp [artsCouncilOrdinaryAppointmentGate]

end QuebecLaw.QuebecCityCharter.Provisions051To100
