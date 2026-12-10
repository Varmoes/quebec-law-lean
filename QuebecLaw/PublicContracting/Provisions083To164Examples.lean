import QuebecLaw.PublicContracting.Provisions083To164

namespace QuebecLaw.PublicContracting.Provisions083To164

example : ¬ scheduleConvictionRefusalRequired True True True True := by
  simp [scheduleConvictionRefusalRequired]

example : ¬ ordinaryPreRefusalNoticeSatisfied True 9 := by
  simp [ordinaryPreRefusalNoticeSatisfied]

example : ¬ ordinaryPaymentRequired True True := by
  simp [ordinaryPaymentRequired]

example : ¬ forcedExecutionFilingGate True True True False := by
  simp [forcedExecutionFilingGate]

example : ordinaryContractPublicationThresholdMet True 25000 := by
  simp [ordinaryContractPublicationThresholdMet]

end QuebecLaw.PublicContracting.Provisions083To164
