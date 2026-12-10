import QuebecLaw.MunicipalElections.Provisions361To400

namespace QuebecLaw.MunicipalElections.Provisions361To400

example : provisionalAttendanceDeduction 2 1000 20 := by simp [provisionalAttendanceDeduction]
example : ¬ criminalConvictionDisqualification True True 23 48 29 := by
  simp [criminalConvictionDisqualification]
example : ¬ noncontrollingShareInterestException True True 10 100 := by
  simp [noncontrollingShareInterestException]
example : ¬ constructionMaterialsExceptionCompliant True 500001 := by
  simp [constructionMaterialsExceptionCompliant]
example : ¬ dignityDisqualificationApplies True True 31 (some 30) := by
  simp [dignityDisqualificationApplies, Nat.min_def]
example : ¬ provisionalIncapacityEndsByDate [30, 20] 19 := by
  simp [provisionalIncapacityEndsByDate]
example : provisionalIncapacityEndsByDate [30, 20] 20 := by
  simp [provisionalIncapacityEndsByDate]
example : compositionChangeNewTermMayBegin True True False True := by
  simp [compositionChangeNewTermMayBegin]
example : ¬ parentalNonattendanceProtected True 127 := by simp [parentalNonattendanceProtected]
example : ¬ termEndContestationAdmissible True True True 11 := by
  simp [termEndContestationAdmissible]
example : ¬ judicialTermConfirmationTimely True False 15 := by
  simp [judicialTermConfirmationTimely]

end QuebecLaw.MunicipalElections.Provisions361To400
