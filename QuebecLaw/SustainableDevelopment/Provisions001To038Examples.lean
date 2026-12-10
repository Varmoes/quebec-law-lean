import QuebecLaw.SustainableDevelopment.Provisions001To038

open QuebecLaw.SustainableDevelopment.Provisions001To038

example : ¬ sustainableDevelopment True False True True := by simp [sustainableDevelopment]

example : ¬ extensionOrderEligible True False := by simp [extensionOrderEligible]

example : ¬ strategyContentsComply True True False False True False := by
  simp [strategyContentsComply]

example : reviewDeadlineComplies 7 2 True := by simp [reviewDeadlineComplies]

example : ¬ reviewDeadlineComplies 7 2 False := by simp [reviewDeadlineComplies]

example : publicationRequired .amendment ∧ ¬ premierTablingRequired .amendment := by
  simp [publicationRequired, premierTablingRequired]

example : assistanceRequired True True False True := by simp [assistanceRequired]

example : statutoryReportDeadlineYear 2 = 2033 := rfl
