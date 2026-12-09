import QuebecLaw.MunicipalCourts.Amendments

namespace QuebecLaw.MunicipalCourts.Amendments

example : suspensionOrderEffectiveDay 100 = 115 := rfl
example : abolitionOrderEffectiveDay 100 (some 120) = 120 := rfl

example : receivingCourtRetainsTransferredCase True True := by
  simp [receivingCourtRetainsTransferredCase]

example : ¬ abolitionOrWithdrawalBylawSubmissionComplies True True False := by
  simp [abolitionOrWithdrawalBylawSubmissionComplies]

example : ¬ forcedAbolitionNoticeComplies True True True 0 := by
  simp [forcedAbolitionNoticeComplies]

example : fileTransferDestination .successorOrJoiningExisting = .receivingMunicipalCourt := rfl

example : executionDestinationAvailable .withdrawal .formerMunicipalCourt := by
  simp [executionDestinationAvailable]

example : ¬ executionDestinationAvailable .abolition .formerMunicipalCourt := by
  simp [executionDestinationAvailable]

end QuebecLaw.MunicipalCourts.Amendments
