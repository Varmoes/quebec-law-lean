import QuebecLaw.WorkforceArchive.Schedules

namespace QuebecLaw.WorkforceArchive

example : ¬ repealClauseLists .vocationalTraining1977 ⟨11, none⟩ True := by
  simp [repealClauseLists]

example : repealClauseLists .vocationalTraining1980 ⟨42, some "2"⟩ False := by
  simp [repealClauseLists]

example : ¬ repealClauseLists .constructionBenefits ⟨19, none⟩ False := by
  simp [repealClauseLists]

example : annualPayrollMatches True [15000, 22000] 37000 := by
  simp [annualPayrollMatches]

example : ¬ quebecAttendanceForWages True False True True True := by
  simp [quebecAttendanceForWages]

example : quebecAttendanceForWages True True True True True := by
  simp [quebecAttendanceForWages]

example : ¬ serviceWagesDeemedPaidInQuebec True ⟨True, True, True, True, True, True, True, True⟩ := by
  simp [serviceWagesDeemedPaidInQuebec]

end QuebecLaw.WorkforceArchive
