import QuebecLaw.ProvincialElections.Provisions401To490

namespace QuebecLaw.ProvincialElections.Provisions401To490

open QuebecLaw.ProvincialElections.Provisions001To080 (Context)

private def applicable : Context := ⟨fun _ => True⟩
private def unverified : Context := ⟨fun _ => False⟩

example : nominationFilingWindow applicable true True True 18 840 := by
  simp [nominationFilingWindow, applicable]

example : ¬ nominationFilingWindow applicable true True True 18 841 := by
  simp [nominationFilingWindow, applicable]

example : nominationFilingWindow applicable false True True 16 840 := by
  simp [nominationFilingWindow, applicable]

example : ¬ minimumNominationSignatures applicable 99 True True := by
  simp [minimumNominationSignatures, applicable]

example : ¬ candidateWithdrawalDeclaration applicable True True True False 2 := by
  simp [candidateWithdrawalDeclaration, applicable]

example : ¬ outOfDivisionOfficeVotingDay applicable 7 := by
  simp [outOfDivisionOfficeVotingDay, applicable]

example : outsideQuebecVotingDuration applicable True False True 12 := by
  simp [outsideQuebecVotingDuration, applicable]

example : ¬ outsideQuebecVotingDuration applicable True False False 12 := by
  simp [outsideQuebecVotingDuration, applicable]

example : ¬ outsideQuebecVotingDuration unverified True True False 12 := by
  simp [outsideQuebecVotingDuration, unverified]

end QuebecLaw.ProvincialElections.Provisions401To490
