import QuebecLaw.AdministrativeLabourTribunal.CommissionAndTribunalTransitions

namespace QuebecLaw.AdministrativeLabourTribunal.CommissionAndTribunalTransitions

example : tenderContinuesUnderInitiationRules .occupationalHealthAndSafety 20151231 :=
  ⟨rfl, by decide⟩
example : ¬ tenderContinuesUnderInitiationRules .occupationalHealthAndSafety 20160101 :=
  fun applicable => (by decide : ¬ 20160101 < 20160101) applicable.2
example : ¬ instrumentDeemedMadeByCNESST .payEquity True True :=
  fun deemed => deemed.2.2 trivial
example : commissionDepartureTerms .healthSafetyViceChair = .allowanceOnly := rfl
example : reintegratedUnderAppointmentInstrument .labourStandardsViceChair = false := rfl
example : appointmentExceptedFromSection141SecondParagraph True 20160101 := ⟨trivial, rfl⟩
example : transitionalApprovedEstimates true false ⟨1, 5⟩ ⟨2, 7⟩ = some ⟨3, 12⟩ := rfl
example : transitionalApprovedEstimates true true ⟨1, 5⟩ ⟨2, 7⟩ = none := rfl
example : ordinaryMemberQualificationsExcused True True := ⟨trivial, trivial⟩
example : ¬ ohsAdvocateOrNotaryQualificationExcused .labourRelations True True :=
  fun excused => (by decide : PredecessorTribunal.labourRelations ≠ .employmentInjuries) excused.1
example : administrativeOfficeEndsOn .labourRelations .president = 20151231 := rfl

end QuebecLaw.AdministrativeLabourTribunal.CommissionAndTribunalTransitions
