import QuebecLaw.TransportAct.Provisions236To279

namespace QuebecLaw.TransportAct.Provisions236To279

example : additionalTariffFine 90 100 = 10 := rfl
example : additionalTariffFine 105 100 = 5 := rfl
example : fineForSection48_15FirstParagraph True 750 := ⟨trivial, by decide, by decide⟩
example : ¬ fineForSection48_14 True 751 := fun h => (by decide : ¬ 751 ≤ 750) h.2.2
example : statementOfOffenceVoided True True True 72 := ⟨trivial, trivial, trivial, by decide⟩
example : ¬ administratorAppointmentAvailable True True False :=
  fun h => h.2.elim (fun noConflict => noConflict trivial) id
example : administratorAppointmentAvailable True True True := ⟨trivial, Or.inr trivial⟩
example : administrationCostChargedToOwner 500 200 100 = 600 := rfl
example : precompletionSiteTransferProhibited True True False := ⟨trivial, trivial, id⟩

end QuebecLaw.TransportAct.Provisions236To279
