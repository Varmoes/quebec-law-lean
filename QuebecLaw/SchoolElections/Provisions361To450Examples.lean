import QuebecLaw.SchoolElections.Provisions361To450

namespace QuebecLaw.SchoolElections.Provisions361To450

example : authorizationApplicationWindow 20 := by
  simp [authorizationApplicationWindow]

example : ¬ authorizationApplicationWindow 45 := by
  simp [authorizationApplicationWindow]

example : ¬ intervenorInvoiceRequired 2499 := by
  simp [intervenorInvoiceRequired]

example : intervenorInvoiceRequired 2500 := by
  simp [intervenorInvoiceRequired]

example : ¬ boardAttendanceSuspendedForMissingReturn True True False 9 := by
  simp [boardAttendanceSuspendedForMissingReturn]

example : boardAttendanceSuspendedForMissingReturn True True False 10 := by
  simp [boardAttendanceSuspendedForMissingReturn]

example : electionFineSection221Base false true = (3000, 30000) := rfl

example : ¬ inApplicableEdition False (expenseReturnTiming 90) := by
  simp [inApplicableEdition]

end QuebecLaw.SchoolElections.Provisions361To450
