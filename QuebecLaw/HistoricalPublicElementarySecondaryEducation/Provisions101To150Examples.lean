import QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions101To150

namespace QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions101To150

private def historical : Applicability := ⟨True⟩

example : ¬ pupilCommitteeFormation historical True True True 16 := by
  simp [pupilCommitteeFormation, historical]

example : ¬ principalCommitteeParticipation historical True False True := by
  simp [principalCommitteeParticipation, historical]

example : ordinaryWardDeviation historical 115 1000 10 False := by
  simp [ordinaryWardDeviation, historical]

example : ¬ ordinaryWardDeviation historical 116 1000 10 False := by
  simp [ordinaryWardDeviation, historical]

example : ¬ ordinaryWardDeviation historical 115 1000 10 True := by
  simp [ordinaryWardDeviation, historical]

example : ordinaryWardCount historical 25000 16 := by
  simp [ordinaryWardCount, historical]

example : parentSeatAllocation historical 22 5 5 := by
  simp [parentSeatAllocation, historical]

example : ¬ commissionerEligibilityOnPollDay historical True 5 True True := by
  simp [commissionerEligibilityOnPollDay, historical]

example : voterEligibilityOnPollDay historical True 0 True True := by
  simp [voterEligibilityOnPollDay, historical]

example : ¬ clericalErrorAffectsValidity historical True False := by
  simp [clericalErrorAffectsValidity, historical]

example : ¬ candidateNominationFiling historical True 9 := by
  simp [candidateNominationFiling, historical]

example : ¬ regularCommissionerElectionDate ⟨False⟩ True True := by
  simp [regularCommissionerElectionDate]

end QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions101To150
