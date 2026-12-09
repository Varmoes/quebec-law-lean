import QuebecLaw.WorkplaceTrainees.ScopeAndProtectedLeave

namespace QuebecLaw.WorkplaceTrainees.ScopeAndProtectedLeave

example : qualifyingTraining true false true = true := by decide
example : crossBorderTrainingCovered true false false = false := by decide
example : crossBorderTrainingCovered true false true = true := by decide
example : trainingTermAbsolutelyNull true true true = false := by decide
example : generalHolidayAbsenceAvailable .goodFriday true .july2 = true := by decide
example : nationalHolidayJuneDay true false = 25 := by decide
example : nationalHolidayEntitlement true true true = .adjacentWorkingDay := by decide
example : remainingAnnualLeaveDays true 8 = 2 := by decide
example : bereavementLeaveDays .spousesChild = 5 := by decide
example : bereavementLeaveDays .spousesParent = 1 := by decide
example : parentalEventLeaveDays (.pregnancyTermination 19) 0 = 0 := by decide
example : parentalEventLeaveDays (.pregnancyTermination 20) 15 = 5 := by decide
example : parentalEventLeaveDays .surrogacyChildEntrusted 16 = 0 := by decide

end QuebecLaw.WorkplaceTrainees.ScopeAndProtectedLeave
