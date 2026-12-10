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

example : ¬ registrationAndPremiumGateMet True False True True ⟨some 3, none, none⟩ 3 := by
  simp [registrationAndPremiumGateMet]

example : basicContractorUndertakingsMet True True True False False False False := by
  simp [basicContractorUndertakingsMet]

example : ¬ basicContractorUndertakingsMet True True True True False False False := by
  simp [basicContractorUndertakingsMet]

example : ¬ requestedDocumentsComply True True True False False False False False := by
  simp [requestedDocumentsComply]

example : ¬ endOfWorkNoticesComply True False False False True False := by
  simp [endOfWorkNoticesComply]

example : preservationAndFeesUndertakingsMet True True False True True True := by
  simp [preservationAndFeesUndertakingsMet]

end QuebecLaw.BuildingAct.ResidentialGuaranteeSchedule
