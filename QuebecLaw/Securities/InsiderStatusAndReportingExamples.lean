import QuebecLaw.Securities.InsiderStatusAndReporting

namespace QuebecLaw.Securities.InsiderStatusAndReporting

example : ¬ exceedsInsiderVotingThreshold 10 100 := by simp [exceedsInsiderVotingThreshold]
example : exceedsInsiderVotingThreshold 11 100 := by simp [exceedsInsiderVotingThreshold]

example : deemedToControlNonOwnedSecurities False True := by
  simp [deemedToControlNonOwnedSecurities]

example : ¬ transactionChangesControl False True False False := by
  simp [transactionChangesControl]

example : insiderPresumptionStart 20260101 20260301 = 20260301 := by decide

example : ¬ officerOrDirectorPresumedInsider True True True False := by
  simp [officerOrDirectorPresumedInsider]

example : ¬ reorganizationTriggersSection94 False True False := by
  simp [reorganizationTriggersSection94]

example : ¬ retrospectiveReportComplies True True False := by
  simp [retrospectiveReportComplies]

end QuebecLaw.Securities.InsiderStatusAndReporting
