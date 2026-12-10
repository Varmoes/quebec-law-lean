import QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions151To200

namespace QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions151To200

example : ¬ singleWardCandidacy True 2 := by
  simp [singleWardCandidacy]

example : ¬ singleWardCandidacy False 1 := by
  simp [singleWardCandidacy]

example : candidateExpenseReimbursement True True False 15 100 300 300 := by
  simp [candidateExpenseReimbursement]

example : ¬ candidateExpenseReimbursement True True False 14 100 300 300 := by
  simp [candidateExpenseReimbursement]

example : ordinaryPollHours True false 9 19 := by
  simp [ordinaryPollHours]

example : ordinaryPollHours True true 8 20 := by
  simp [ordinaryPollHours]

example : ¬ prepollInspectionAccess True True 14 := by
  simp [prepollInspectionAccess]

example : prepollInspectionAccess True True 15 := by
  simp [prepollInspectionAccess]

example : tiedElectionProcedure True True True True True True := by
  simp [tiedElectionProcedure]

example : ¬ tiedElectionProcedure True True True True False True := by
  simp [tiedElectionProcedure]

example : ¬ contestMotionPresentedInTime True True 31 := by
  simp [contestMotionPresentedInTime]

end QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions151To200
