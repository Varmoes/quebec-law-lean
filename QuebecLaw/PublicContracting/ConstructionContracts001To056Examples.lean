import QuebecLaw.PublicContracting.ConstructionContracts001To056

namespace QuebecLaw.PublicContracting.ConstructionContracts001To056

example : ¬ mandatoryConstructionTenderSecurity 2000000 False :=
  fun h => h.1

example : mandatoryConstructionTenderSecurity 2000000 True :=
  ⟨True.intro, by decide⟩

example : ¬ mandatoryConstructionTenderSecurity 1999999 True :=
  fun h => (by decide : ¬ (2000000 ≤ 1999999)) h.2

example : constructionComplaintDecisionTimingComplies 3 True True True :=
  ⟨True.intro, by decide, True.intro, True.intro⟩

example : ¬ constructionPriceReportCommentsTimely 11 True True :=
  fun h => (by decide : ¬ (11 ≤ 10)) h.2.1

example : constructionContractAwardDay 11 (some 12) 12 True :=
  ⟨True.intro, rfl⟩

example : constructionEnergySavingsWeightedValueNumerator 70 95 80 (-2000) True :=
  ⟨True.intro, by decide⟩

end QuebecLaw.PublicContracting.ConstructionContracts001To056
