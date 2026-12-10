import QuebecLaw.PublicInquiryCommissions.Provisions001To020

namespace QuebecLaw.PublicInquiryCommissions.Provisions001To020

example : inquiryAdjournmentLimit True False 7 := by
  simp [inquiryAdjournmentLimit]

example : ¬ inquiryAdjournmentLimit True False 8 := by
  simp [inquiryAdjournmentLimit]

example : witnessHearingMajority True 2 3 := by
  simp [witnessHearingMajority]

example : ¬ witnessHearingMajority True 2 4 := by
  simp [witnessHearingMajority]

example : ¬ witnessAnswerUseBar True True True False := by
  simp [witnessAnswerUseBar]

example : witnessAnswerUseBar True True True True := by
  simp [witnessAnswerUseBar]

example : ¬ summonedWitnessExpenseAllowance True True 16000 := by
  simp [summonedWitnessExpenseAllowance]

example : summonedWitnessExpenseAllowance True True 16001 := by
  simp [summonedWitnessExpenseAllowance]

example : certifiedInquiryEvidenceCopyFee True True 300 30 := by
  simp [certifiedInquiryEvidenceCopyFee]

example : ¬ certifiedInquiryEvidenceCopyFee False True 300 30 := by
  simp [certifiedInquiryEvidenceCopyFee]

end QuebecLaw.PublicInquiryCommissions.Provisions001To020
