import QuebecLaw.PublicProsecutions.Implementation

namespace QuebecLaw.PublicProsecutions.Implementation

example : termReplacementScope True True := by simp [termReplacementScope]

example : ¬ termInsertionScope False True := by simp [termInsertionScope]

example : ¬ formerReferenceTransition True True True := by simp [formerReferenceTransition]

example : ¬ transitionalDirectorEligibility False True := by simp [transitionalDirectorEligibility]

example : employeeTransition True True := by simp [employeeTransition]

example : ¬ pendingProceedingContinuation False True := by simp [pendingProceedingContinuation]

end QuebecLaw.PublicProsecutions.Implementation
