import QuebecLaw.MunicipalElections.Provisions481To520

namespace QuebecLaw.MunicipalElections.Provisions481To520

example : ¬ ReservePartyName399_1 True True True 7 := by simp [ReservePartyName399_1]
example : OrdinaryIndependentExpiry402 2025 = 20271231 := rfl
example : ¬ VoluntaryIndependentWithdrawal403 True False := by simp [VoluntaryIndependentWithdrawal403]
example : InsolventPartyProration409 100 80 40 32 := by simp [InsolventPartyProration409]
example : ¬ OpportunityToBeHeardRequired422 True True False False := by
  simp [OpportunityToBeHeardRequired422]
example : BelowValueContributionCents427 true 10000 4000 = 6000 := rfl
example : ¬ MayContribute429 True True True False := by simp [MayContribute429]
example : ¬ OrdinaryContributionCap431 True 10001 := by simp [OrdinaryContributionCap431]

end QuebecLaw.MunicipalElections.Provisions481To520
