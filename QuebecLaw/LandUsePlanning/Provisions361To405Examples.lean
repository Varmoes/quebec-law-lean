import QuebecLaw.LandUsePlanning.Provisions361To405

namespace QuebecLaw.LandUsePlanning.Provisions361To405

example : ordinaryCombinedContributionWithinLimit 6 4 100 := by
  unfold ordinaryCombinedContributionWithinLimit
  decide

example : ¬ ordinaryCombinedContributionWithinLimit 7 4 100 := by
  unfold ordinaryCombinedContributionWithinLimit
  decide

example : valuationContestationFilingComplies True True 30 := ⟨trivial, trivial, by decide⟩
example : municipalRefundPrincipal 10 7 = 3 := rfl
example : ownerAdditionalPrincipal 10 7 = 0 := rfl
example : ¬ buildingPermitGate True True True True False := fun h => h.2.2.2 trivial
example : planningMeetingNoticeTimely True 7 := ⟨trivial, by decide⟩

end QuebecLaw.LandUsePlanning.Provisions361To405
