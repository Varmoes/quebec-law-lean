import QuebecLaw.BuildingAct.ResidentialGuaranteeSchedule

namespace QuebecLaw.BuildingAct.ResidentialGuaranteeSchedule

example : ¬ correctiveWorkRequired True True True True := by
  simp [correctiveWorkRequired]

example : registrationTrigger True ⟨some 8, some 3, none⟩ 3 := by
  simp [registrationTrigger, RegistrationEvents.occurredDays]

example : ¬ registrationTrigger True ⟨some 8, some 3, none⟩ 8 := by
  simp [registrationTrigger, RegistrationEvents.occurredDays]

example : ¬ registrationTrigger True ⟨none, none, none⟩ 3 := by
  simp [registrationTrigger, RegistrationEvents.occurredDays]

example : ¬ partialPaymentReportingComplies True True False := by
  simp [partialPaymentReportingComplies]

end QuebecLaw.BuildingAct.ResidentialGuaranteeSchedule
