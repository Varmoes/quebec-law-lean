import QuebecLaw.EnvironmentQuality.GeneralAdministration

open QuebecLaw.EnvironmentQuality.GeneralAdministration

example : pollutant True True False True :=
  ⟨trivial, trivial, Or.inr trivial⟩

example : ¬ agriculturalComplianceInformationExchange True True .financiereToMinister
    True False True := fun h => h.2.2.2.1

example : regulatoryInformationRequired True False False True :=
  ⟨trivial, Or.inr (Or.inr trivial)⟩

example : ¬ regularBureauAppointmentsCompliant 8 3 True True := by
  simp [regularBureauAppointmentsCompliant]

example : ¬ bureauInquiryAndReport True True := fun h => h.2 trivial

example : environmentalInjunctionStanding False False False True False :=
  Or.inr (Or.inl trivial)

example : ¬ interlocutorySecurityCompliant True 501 := by
  simp [interlocutorySecurityCompliant]
