import QuebecLaw.FinancialSector.AuthoritySuccessionAndEmployment

namespace QuebecLaw.FinancialSector.AuthoritySuccessionAndEmployment

example : succeedsToRightsAndObligations .securitiesCommission False := trivial
example : ¬ authorityBecomesParty .inspectorGeneral True False := And.right
example : documentationTransfersAutomatically .depositInsuranceBoard = true := rfl
example : documentationTransfersAutomatically .inspectorGeneral = false := rfl
example : ¬ transitionAssignmentApplies .securitiesCommission True True False := fun h => h.2.2
example : depositBoardTransfer True True 20060131 := ⟨trivial, trivial, by unfold treasuryDecisionTimely; decide⟩
example : ¬ depositBoardTransfer True True 20060201 :=
  fun h => (by decide : ¬ 20060201 < 20060201) h.2.2
example : otherInspectorTransferToRegistrar True True False := ⟨trivial, And.right⟩
example : reserveEntitlement True True := ⟨trivial, trivial⟩
example : ¬ temporaryAuthorityAssignmentRequired False True True := fun h => h.2 trivial
example : continuedSecuritiesEmployeeRule true 21 = true := rfl
example : continuedSecuritiesEmployeeRule true 22 = false := rfl

end QuebecLaw.FinancialSector.AuthoritySuccessionAndEmployment
