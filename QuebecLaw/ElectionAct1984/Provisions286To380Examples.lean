import QuebecLaw.ElectionAct1984.Provisions286To380

namespace QuebecLaw.ElectionAct1984.Provisions286To380

example : runnerUpCloseRecount True True 1 1000 := by
  simp [runnerUpCloseRecount]

example : ¬ runnerUpCloseRecount True True 1 999 := by
  simp [runnerUpCloseRecount]

example : recountMotionDeadline True True 4 := by
  simp [recountMotionDeadline]

example : ¬ recountMotionDeadline True True 5 := by
  simp [recountMotionDeadline]

example : authorizedEntityRepresentativeLimit True 1 1 True := by
  simp [authorizedEntityRepresentativeLimit]

example : ¬ authorizedEntityRepresentativeLimit True 1 1 False := by
  simp [authorizedEntityRepresentativeLimit]

example : monetaryContributionPaymentThreshold True False 10000 := by
  simp [monetaryContributionPaymentThreshold]

example : ¬ monetaryContributionPaymentThreshold True False 10001 := by
  simp [monetaryContributionPaymentThreshold]

example : ¬ annualElectorContributionCeiling False 300000 := by
  simp [annualElectorContributionCeiling]

end QuebecLaw.ElectionAct1984.Provisions286To380
