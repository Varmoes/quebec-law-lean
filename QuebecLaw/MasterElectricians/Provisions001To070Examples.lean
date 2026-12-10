import QuebecLaw.MasterElectricians.Provisions001To070

namespace QuebecLaw.MasterElectricians.Provisions001To070

private def verified : Context := ⟨fun _ => True⟩
private def unverified : Context := ⟨fun _ => False⟩

example : ¬ corporationHasLegalPersonality unverified := by
  simp [corporationHasLegalPersonality, unverified]

example : memberLiabilityCapped verified True True 100 100 := by
  simp [memberLiabilityCapped, verified]

example : ¬ memberLiabilityCapped verified True True 101 100 := by
  simp [memberLiabilityCapped]

example : meetingMotionAdopted verified True True 5 5 := by
  simp [meetingMotionAdopted, verified]

example : ¬ meetingMotionAdopted verified True False 5 5 := by
  simp [meetingMotionAdopted]

example : executiveMemberDeemedResigned verified False 3 := by
  simp [executiveMemberDeemedResigned, verified]

example : ¬ executiveMemberDeemedResigned verified True 3 := by
  simp [executiveMemberDeemedResigned]

example : ¬ entityOffencePresumedAgainstOfficer verified True True True True := by
  simp [entityOffencePresumedAgainstOfficer]

example : specialPartnerOfficerPresumptionExcluded verified True := by
  simp [specialPartnerOfficerPresumptionExcluded, verified]

example : bidContractPenaltyRecoverable verified True True True 1000 50 := by
  simp [bidContractPenaltyRecoverable, verified]

example : ¬ bidContractPenaltyRecoverable verified True False True 1000 50 := by
  simp [bidContractPenaltyRecoverable]

end QuebecLaw.MasterElectricians.Provisions001To070
