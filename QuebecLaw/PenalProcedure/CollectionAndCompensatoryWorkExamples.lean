import QuebecLaw.PenalProcedure.CollectionAndCompensatoryWork

namespace QuebecLaw.PenalProcedure.CollectionAndCompensatoryWork

example : roundedPortionHours 7 2 = 3 := by decide

example : roundedPortionHours 11 3 = 4 := by decide

example : ¬ workHourLimitComplies False 1501 := by simp [workHourLimitComplies]

example : ¬ workDeadlineComplies False 1000000 13 := by simp [workDeadlineComplies]

example : workCreditComplies 30000 60 15 7500 := by simp [workCreditComplies]

example : ¬ committalOrderSafeguardsSatisfied True False True := by
  simp [committalOrderSafeguardsSatisfied]

end QuebecLaw.PenalProcedure.CollectionAndCompensatoryWork
