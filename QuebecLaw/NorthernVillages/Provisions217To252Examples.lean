import QuebecLaw.NorthernVillages.Provisions217To252

namespace QuebecLaw.NorthernVillages.Provisions217To252

example : baselinePublicTenderRequired True 100000 := ⟨trivial, by decide⟩
example : ¬ baselineWrittenInvitationsRequired True 20000 :=
  fun h => (by decide : ¬ 20000 < 20000) h.2.1
example : insuranceTenderRenewalAvailable True 2 5 :=
  ⟨trivial, by decide, by decide, by decide⟩
example : soleSupplierNoticeTimely True 15 := ⟨trivial, by decide⟩
example : municipalTenderComplaintDecisionTimingComplies True True 7 :=
  ⟨trivial, trivial, by decide⟩
example : ¬ governmentProcurementChannelExceptionApplies True True False := fun h => h.2.2
example : ordinaryTradeStockAndRentTaxCeilingsPercent = (1, 8) := rfl

end QuebecLaw.NorthernVillages.Provisions217To252
