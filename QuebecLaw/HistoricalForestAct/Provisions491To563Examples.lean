import QuebecLaw.HistoricalForestAct.Provisions491To563

namespace QuebecLaw.HistoricalForestAct.Provisions491To563

example : ordinarySeizureRetentionWithinPeriod ⟨True⟩ False False 120 :=
  ⟨trivial, id, Or.inl (by decide)⟩
example : seizedPropertyMustBeReleased ⟨True⟩ False False True False :=
  ⟨trivial, Or.inr (Or.inr (Or.inl trivial))⟩
example : ¬ timberLimitOrGuaranteeCancelled ⟨False⟩ True True 19870401 :=
  fun h => h.1
example : transitionalSupplyAgreementEntitlement ⟨True⟩ True True False False False :=
  ⟨trivial, Or.inl ⟨trivial, trivial⟩⟩
example : ¬ renewalNoticeTimely ⟨True⟩ True True 19870701 :=
  fun h => (by decide : ¬ 19870701 < 19870701) h.2.2.2
example : chapterContinuesUnderSaving ⟨True⟩ False False True True True :=
  ⟨trivial, Or.inr ⟨trivial, trivial, trivial⟩⟩

end QuebecLaw.HistoricalForestAct.Provisions491To563
