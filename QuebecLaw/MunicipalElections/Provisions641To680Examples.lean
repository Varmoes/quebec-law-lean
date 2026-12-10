import QuebecLaw.MunicipalElections.Provisions641To680

namespace QuebecLaw.MunicipalElections.Provisions641To680

example : privateIntervenorApplicationFiledTimely 20 True := by
  simp [privateIntervenorApplicationFiledTimely]

example : ¬ privateIntervenorApplicationFiledTimely 41 True := by
  simp [privateIntervenorApplicationFiledTimely]

example : ¬ intervenorExpenseVoucherComplies 25 False := by
  simp [intervenorExpenseVoucherComplies]

example : ¬ limitedRegimeContributionDisclosed 50 := by
  simp [limitedRegimeContributionDisclosed]

example : limitedRegimeGiftAndOwnContributionLimits 200 800 True := by
  simp [limitedRegimeGiftAndOwnContributionLimits]

example : qualifiedReferendumVoter False False False False False False False True := by
  simp [qualifiedReferendumVoter]

example : ¬ referendumVoteExerciseComplies True False False := by
  simp [referendumVoteExerciseComplies]

end QuebecLaw.MunicipalElections.Provisions641To680
