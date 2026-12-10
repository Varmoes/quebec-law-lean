import QuebecLaw.TaxationAct.Provisions3411To3610

open Std.Internal (Rat)

namespace QuebecLaw.TaxationAct.Provisions3411To3610

private def verifiedEdition : Applicability :=
  ⟨True, True⟩

example : requestedValuationReviewDuty verifiedEdition 120 210 True True :=
  ⟨⟨trivial, trivial⟩, trivial, trivial, by decide, by decide⟩

example : ¬ requestedValuationReviewDuty verifiedEdition 120 211 True True :=
  fun h => (by decide : ¬ (211 ≤ 120 + 90)) h.2.2.2.2

example : ¬ returnedPropertyReportingDuty verifiedEdition 50 True :=
  fun h => (by decide : ¬ ((50 : Rat) < 50)) h.2.2

example : majorCulturalGiftCredit verifiedEdition 400 100 True True True :=
  ⟨⟨trivial, trivial⟩, trivial, trivial, trivial, by decide⟩

example : ¬ feeThresholdMet verifiedEdition 80 20 :=
  fun h => (by decide : ¬ ((100 : Rat) < 80 + 20)) h.2

example : eyeglassFramesCap verifiedEdition 200 True True := by
  exact (show eyeglassFramesCap verifiedEdition 200 True True from
    ⟨⟨trivial, trivial⟩, trivial, trivial, by decide⟩)

example : eligibleTaxationYear verifiedEdition True False False :=
  ⟨⟨trivial, trivial⟩, trivial, id, id⟩

example : coveredBenefit2004Addition verifiedEdition 10000 1840 True True :=
  ⟨⟨trivial, trivial⟩, trivial, trivial, by decide⟩

example : baseRate2009Through2016 verifiedEdition 2009 2016 (119 / 1000) :=
  ⟨⟨trivial, trivial⟩, by decide, by decide, rfl⟩

end QuebecLaw.TaxationAct.Provisions3411To3610
