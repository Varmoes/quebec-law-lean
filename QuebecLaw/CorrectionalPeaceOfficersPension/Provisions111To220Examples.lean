import QuebecLaw.CorrectionalPeaceOfficersPension.Provisions111To220

namespace QuebecLaw.CorrectionalPeaceOfficersPension.Provisions111To220

example : pensionableSalaryFloor True 7000 := by
  unfold pensionableSalaryFloor
  decide

example : ¬ pensionableSalaryFloor True 6999 := by
  unfold pensionableSalaryFloor
  decide

example : enhancedSpouseElectionReduction True 10000 9800 := by
  unfold enhancedSpouseElectionReduction
  decide

example : ordinaryRefundWaitingPeriod True 211 := by
  unfold ordinaryRefundWaitingPeriod
  decide

example : ¬ ordinaryRefundWaitingPeriod True 210 := by
  unfold ordinaryRefundWaitingPeriod
  decide

example : ¬ ordinaryRefundWaitingPeriod False 211 := by
  unfold ordinaryRefundWaitingPeriod
  decide

example : timelySpouseWaiverNotice True True True 4 5 := by
  unfold timelySpouseWaiverNotice
  decide

example : ¬ timelySpouseWaiverNotice True True True 5 5 := by
  unfold timelySpouseWaiverNotice
  decide

end QuebecLaw.CorrectionalPeaceOfficersPension.Provisions111To220
