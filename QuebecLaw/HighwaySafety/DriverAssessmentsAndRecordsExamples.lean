import QuebecLaw.HighwaySafety.DriverAssessmentsAndRecords

namespace QuebecLaw.HighwaySafety.DriverAssessmentsAndRecords

example : ¬ demeritDivisionApplies True False True True := by
  unfold demeritDivisionApplies
  decide

example : demeritDivisionApplies False False True True := by
  unfold demeritDivisionApplies
  decide

example : remainingPointsAfterDecisionCorrect True 18 8 10 9 := by
  unfold remainingPointsAfterDecisionCorrect
  decide

example : remainingPointsAfterDecisionCorrect True 11 8 10 3 := by
  unfold remainingPointsAfterDecisionCorrect
  decide

example : ¬ restrictedLicenceApplicationServiceSatisfied 9 True True True := by
  unfold restrictedLicenceApplicationServiceSatisfied
  decide

example : ¬ restrictedLicenceBarApplies True True False False False False False := by
  unfold restrictedLicenceBarApplies
  decide

example : restrictedLicenceBarApplies True True True False False False False := by
  unfold restrictedLicenceBarApplies
  decide

example : restrictedLicenceWithinValidity 1 10 10 := by
  unfold restrictedLicenceWithinValidity
  decide

end QuebecLaw.HighwaySafety.DriverAssessmentsAndRecords
