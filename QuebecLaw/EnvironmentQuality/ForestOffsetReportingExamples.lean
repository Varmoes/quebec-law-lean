import QuebecLaw.EnvironmentQuality.ForestOffsetReporting

open QuebecLaw.EnvironmentQuality.ForestOffsetReporting

example : projectReportComplies 8 True ∧ ¬ projectReportComplies 9 True := by
  unfold projectReportComplies
  decide

example : ¬ verificationEngagementComplies .statutoryBisannual 4 True True False True := by
  unfold verificationEngagementComplies consecutiveVerificationLimit
  decide

example : ¬ designatedVerifierComplies False True True True False := by
  unfold designatedVerifierComplies
  decide

example : ¬ significantProjectOutcomeError 500 ∧ significantProjectOutcomeError 501 := by
  unfold significantProjectOutcomeError
  decide

example : ¬ uncorrectableQuantificationPositiveOpinionGate True True False := by
  unfold uncorrectableQuantificationPositiveOpinionGate
  decide

example : ¬ aggregateThirtyPercentThreshold 1 4 ∧ aggregateThirtyPercentThreshold 2 4 := by
  unfold aggregateThirtyPercentThreshold
  decide

example : specifiedFineDollars false = (25000, 1500000) := rfl

example : falseInformationIndividualAlternativeImprisonmentMonths = 18 := rfl
