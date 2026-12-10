import QuebecLaw.ProvincialElections.Provisions671To760

namespace QuebecLaw.ProvincialElections.Provisions671To760

example : jointPartyPublicityAuthorization True True 300 350 1000 := by
  simp [jointPartyPublicityAuthorization]

example : ¬ jointPartyPublicityAuthorization True True 301 350 1000 := by
  simp [jointPartyPublicityAuthorization]

example : itemizeElectionExpenseVoucher True False 19999 := by
  simp [itemizeElectionExpenseVoucher]

example : ¬ itemizeElectionExpenseVoucher True False 20000 := by
  simp [itemizeElectionExpenseVoucher]

example : candidateReimbursementVoteEligibility True False 15 100 := by
  simp [candidateReimbursementVoteEligibility]

example : ¬ candidateReimbursementVoteEligibility True False 14 100 := by
  simp [candidateReimbursementVoteEligibility]

example : privateIntervenorFilingWindow True True 13 := by
  simp [privateIntervenorFilingWindow]

example : ¬ privateIntervenorFilingWindow True True 28 := by
  simp [privateIntervenorFilingWindow]

example : ¬ provincialCorruptPracticeVoidElection True True False True True True := by
  simp [provincialCorruptPracticeVoidElection]

example : ¬ appealFinalProvincialContestation False True True 15 := by
  simp [appealFinalProvincialContestation]

end QuebecLaw.ProvincialElections.Provisions671To760
