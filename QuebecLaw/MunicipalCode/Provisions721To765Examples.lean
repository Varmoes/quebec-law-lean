import QuebecLaw.MunicipalCode.Provisions721To765

namespace QuebecLaw.MunicipalCode.Provisions721To765

example : municipalityDeemedToApproveExpenditureBylaw True True False := ⟨trivial, trivial, id⟩
example : ¬ municipalityDeemedToApproveExpenditureBylaw True True True := fun h => h.2.2 trivial
example : ¬ managementBoardQuorum 3 6 := by
  unfold managementBoardQuorum
  decide
example : ¬ boardMemberMustVote True False False := fun h => h.1 trivial
example : ¬ boardRemoteParticipationAllowed True True True True False := fun h => h.2.2.2 trivial
example : boardRemoteParticipationAllowed True True True False False :=
  ⟨trivial, trivial, trivial, id⟩
example : ¬ nonAuctionAlienationNoticeRequired True 50000 :=
  fun h => (by decide : ¬ 50000 < 50000) h.2
example : boardBudgetAdoptedByRequiredMunicipalShare 4 6 := by
  unfold boardBudgetAdoptedByRequiredMunicipalShare
  decide
example : boardCoOwnershipBudgetApprovalRequired 5 10 := by
  unfold boardCoOwnershipBudgetApprovalRequired
  decide
example : ¬ managementBoardBorrowingAllowed True True True False := fun h => h.2.2.2
example : boardDebtSignaturesDeemedValid False True True := ⟨trivial, .inr trivial⟩
example : ¬ borrowingApprovalProceduresApplyToReserve True True := fun h => h.2 trivial

end QuebecLaw.MunicipalCode.Provisions721To765
