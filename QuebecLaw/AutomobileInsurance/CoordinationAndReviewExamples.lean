import QuebecLaw.AutomobileInsurance.CoordinationAndReview

namespace QuebecLaw.AutomobileInsurance.CoordinationAndReview

example : expertReportReimbursement true true 500 300 = some 300 := rfl
example : expertReportReimbursement false true 500 300 = none := rfl
example : interestStartOnSuccessfulReview true true 32 = some 32 := rfl
example : januaryRevalorizationRequired (.regulatory false true) = false := rfl
example : yearlyCpiTenths [10345, 10345] 100 = some 1035 := rfl
example : yearlyCpiTenths [] 100 = none := rfl
example : cpiRatioThousandths 2001 2000 = some 1001 := rfl
example : cpiRatioThousandths 100 0 = none := rfl
example : revalorizedDollars 1050 1000 = 11 := rfl

example : ¬ reconsiderationAuthorized True False True .essentialFact := by
  unfold reconsiderationAuthorized
  decide

example : ¬ directTribunalContestTimely True True False 61 := by
  unfold directTribunalContestTimely
  decide

example : tribunalDelayStartingDay 0 (some 20) = 20 := rfl
example : tribunalDelayDays true = 180 := rfl
example : overpaymentDebt 30 50 = 0 := rfl

example : ¬ priorPaymentProtectedAfterReview True True False True := by
  unfold priorPaymentProtectedAfterReview
  decide

example : priorPaymentProtectedAfterReconsideration True False := by
  unfold priorPaymentProtectedAfterReconsideration
  decide

end QuebecLaw.AutomobileInsurance.CoordinationAndReview
