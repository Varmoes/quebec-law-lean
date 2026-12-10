import QuebecLaw.MetropolitanTransportAuthority.Provisions001To052

namespace QuebecLaw.MetropolitanTransportAuthority.Provisions001To052

example : ¬ alienationNeedsMinisterialAuthorization True 25000 := by
  simp [alienationNeedsMinisterialAuthorization]
example : alienationNeedsMinisterialAuthorization True 25001 := by
  simp [alienationNeedsMinisterialAuthorization]
example : communityApprovalTimingGate False True True := by simp [communityApprovalTimingGate]
example : ¬ communityApprovalTimingGate False False True := by simp [communityApprovalTimingGate]
example : midyearFarePostingGate True 1 61 121 := by simp [midyearFarePostingGate]
example : ¬ midyearFarePostingGate True 1 62 122 := by simp [midyearFarePostingGate]
example : ¬ reservedLaneApprovalGate False True True := by simp [reservedLaneApprovalGate]
example : metropolitanTransferReimbursementCap 100 40 60 := by simp [metropolitanTransferReimbursementCap]
example : ¬ boardIndependenceGate 15 9 True := by simp [boardIndependenceGate]
example : boardIndependenceGate 15 10 True := by simp [boardIndependenceGate]

end QuebecLaw.MetropolitanTransportAuthority.Provisions001To052
