import QuebecLaw.EnvironmentQuality.Provisions496To540

namespace QuebecLaw.EnvironmentQuality.Provisions496To540

example : finalReportPublicationComplies True True 15 := ⟨trivial, trivial, by decide⟩

example : ¬ finalReportPublicationComplies True True 16 :=
  fun h => (by decide : ¬ 16 ≤ 15) h.2.2

example : landUseRestrictionNoticeRequired False True := Or.inr trivial

example : ¬ omittedInstrumentPaymentClauseAvailable True True False True := fun h => h.2.2.1

example : orderCostClaimSuspended True False := ⟨trivial, id⟩

example : interventionCostsClaimAvailable True False False True :=
  ⟨trivial, Or.inr (Or.inr trivial)⟩

end QuebecLaw.EnvironmentQuality.Provisions496To540
