import QuebecLaw.PublicEducation.Provisions551To600

namespace QuebecLaw.PublicEducation.Provisions551To600

example : ¬ englishCentreCollectsExclusively True True True True True True :=
  fun h => h.2.2.1 True.intro

example : residualAssessmentShareMatches 100000 25000 25 100 True True True True True :=
  ⟨True.intro, True.intro, True.intro, True.intro, True.intro, by decide, by decide, by decide⟩

example : ¬ thirdPartySchoolTaxSubrogationEffective True True False True :=
  fun h => h.2.2.2

example : ordinarySchoolTaxPaymentTiming 300 300 121 true True False True :=
  ⟨True.intro, False.elim, True.intro, by decide, rfl⟩

example : ¬ ordinarySchoolTaxPaymentTiming 299 300 121 true True False True :=
  fun h => (by decide : ¬ 300 ≤ 299) h.2.2.2.1

example : schoolTaxOrInterestWaiverAvailable 199 True True :=
  ⟨True.intro, True.intro, by decide⟩

example : ¬ schoolTaxOrInterestWaiverAvailable 200 True True :=
  fun h => (by decide : ¬ 200 < 200) h.2.2

example : ¬ movableSchoolTaxRecoveryAvailable True True True True True :=
  fun h => h.2.2.2.2 True.intro

example : schoolCentreAuctionBidWithinCap 1500 1000 100 100 300 True True True :=
  ⟨True.intro, True.intro, True.intro, by decide⟩

end QuebecLaw.PublicEducation.Provisions551To600
