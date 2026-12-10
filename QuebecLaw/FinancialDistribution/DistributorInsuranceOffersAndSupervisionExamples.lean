import QuebecLaw.FinancialDistribution.DistributorInsuranceOffersAndSupervision

namespace QuebecLaw.FinancialDistribution.DistributorInsuranceOffersAndSupervision

example : ¬ ordinaryProductOfferCompliant True True False := fun h => h.2.2
example : specificConsentNoticeRequired True True := ⟨trivial, trivial⟩
example : ¬ summaryPresentationCompliant True True True True True True False :=
  fun h => h.2.2.2.2.2.1 trivial
example : ¬ coveredRemunerationCompliant True False False 179 :=
  fun h => (by decide : ¬ 180 ≤ 179) h.2.1
example : transitionalGuideWindow 20200612 := ⟨by decide, Nat.le_refl _⟩
example : ¬ legacyGuideWebsiteEquivalent 20200613 True True :=
  fun h => (by decide : ¬ 20200613 ≤ 20200612) h.1.2

end QuebecLaw.FinancialDistribution.DistributorInsuranceOffersAndSupervision
