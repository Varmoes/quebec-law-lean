import QuebecLaw.Railways.TransportationFees

open QuebecLaw.Railways.TransportationFees

example : certificateIssueFee True 6511 := by simp [certificateIssueFee]
example : ¬ certificateIssueFee False 6511 := by simp [certificateIssueFee]
example : wholeHourMediationFee True 3 396 := by simp [wholeHourMediationFee]
example : ¬ wholeHourMediationFee True 3 395 := by simp [wholeHourMediationFee]
