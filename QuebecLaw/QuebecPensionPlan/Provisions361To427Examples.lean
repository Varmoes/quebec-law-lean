import QuebecLaw.QuebecPensionPlan.Provisions361To427

namespace QuebecLaw.QuebecPensionPlan.Provisions361To427

private def applicable : Context := ⟨fun _ => True⟩

example : reviewDecisionContestTimely applicable 60 := ⟨trivial, by decide⟩

example : ¬ reviewDecisionContestTimely applicable 61 := fun h => (by decide : ¬ 61 ≤ 60) h.2

example : originalDecisionContestAfterSilence applicable 180 True True False 90 :=
  ⟨trivial, not_false, Or.inl ⟨trivial, rfl⟩, fun _ => trivial, by decide⟩

example : ¬ quebecAgencyDisclosureAllowed applicable True True True True False :=
  fun h => h.2.2.2.2 trivial

example : contributionAdjustmentRequired applicable 2036 2039 (-31) (-31) True False := by
  unfold contributionAdjustmentRequired contributionAdjustmentTrigger applicable
  exact ⟨trivial, Or.inl ⟨by decide, by decide, trivial, Or.inl ⟨by decide, by decide⟩⟩, not_false⟩

example : totalAdjustmentBeforeRounding applicable false 55 290 20 := ⟨trivial, by decide⟩

example : firstAdditionalRateAdjusted applicable 2 10 240 240 :=
  ⟨trivial, by decide, by decide, by decide, by decide⟩

example : annualAdditionalBenefitAdjustment applicable 10 10005 0 := ⟨trivial, by decide⟩

example : ¬ historicalRepaymentEligible applicable False 60 True True False := fun h => h.2.1

end QuebecLaw.QuebecPensionPlan.Provisions361To427
