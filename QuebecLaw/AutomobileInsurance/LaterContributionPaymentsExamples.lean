import QuebecLaw.AutomobileInsurance.LaterContributionPayments

namespace QuebecLaw.AutomobileInsurance.LaterContributionPayments

private def historical : HistoricalContext := ⟨True⟩
private def unverified : HistoricalContext := ⟨False⟩

example : ¬ driverCreditAvailable unverified True True True True := by
  simp [driverCreditAvailable, unverified]

example : learnerIssueContribution historical 100 5 400 := ⟨trivial, rfl⟩

example : combinedLivelihoodRestrictedCharge historical 100 200 7 3 300 := by
  exact ⟨trivial, rfl, rfl⟩

example : roundsContributionToCents historical 1005 101 := ⟨trivial, rfl⟩

example : indexedContributionMatches historical 10000 1025 10250 := ⟨trivial, rfl⟩

example : ¬ motorcycle2017CapComplies historical 2017 37872 True := by
  simp [motorcycle2017CapComplies, historical]

example : formerRegulationSaved historical False True False False := by
  simp [formerRegulationSaved, historical]

end QuebecLaw.AutomobileInsurance.LaterContributionPayments
