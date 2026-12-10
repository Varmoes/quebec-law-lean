import QuebecLaw.HistoricalPublicBargaining.Provisions052To102

namespace QuebecLaw.HistoricalPublicBargaining.Provisions052To102

private def verified : HistoricalApplicability := ⟨True⟩

example : statutorySalaryScaleYear verified 2022 2024 :=
  ⟨trivial, Or.inr (by decide)⟩

example : ¬ statutorySalaryScaleYear verified 2022 2025 :=
  fun h => h.2.elim (by decide) (by decide)

example : ¬ annualSalaryScaleRegulation verified True True True True 100 99 :=
  fun h => (by decide : ¬ 100 ≤ 99) h.2.2.2.2.2

example : ¬ localAgreementFilingAndRenegotiation verified True True True True False :=
  fun h => h.2.2.2 ⟨trivial, trivial⟩

example : jointMediatorRulingRequest verified True True 60 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ¬ jointMediatorRulingRequest verified True False 60 :=
  fun h => h.2.2.1

example : replacementMediatorRulingRequest verified True True 60 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ¬ mediatorRecommendationsPublication verified True True True 9 :=
  fun h => (by decide : ¬ 9 = 10) (h.2 trivial).2.2

example : ¬ mediatorRemedyBar verified True True True :=
  fun h => h.2.2.2 trivial

example : legacyCollectiveAgreementContinuance verified False True True :=
  ⟨trivial, Or.inr trivial, trivial⟩

example : ¬ localClauseContinues ⟨False⟩ True False := fun h => h.1

end QuebecLaw.HistoricalPublicBargaining.Provisions052To102
