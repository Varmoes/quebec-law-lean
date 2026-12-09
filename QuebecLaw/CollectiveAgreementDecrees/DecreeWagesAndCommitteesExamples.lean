import QuebecLaw.CollectiveAgreementDecrees.DecreeWagesAndCommittees

namespace QuebecLaw.CollectiveAgreementDecrees.DecreeWagesAndCommittees

example : decreeWageRecoverable 20 15 = 5 := rfl
example : ¬ favorableEmploymentTermValid True True False := fun valid => valid.1 trivial
example : ¬ legacyDebtPreservedAndSolidary (.alienationOrConcession true) True :=
  fun debt => (by decide : true ≠ false) debt.2
example : decreeConditionsContinue (.alienationOrConcession true) True := trivial
example : ¬ authorizedSupervision .existingCommittee True True False :=
  fun supervision => supervision.2.2
example : ministerMayAddMembers True 2 2 := ⟨trivial, rfl, by decide⟩
example : ¬ ministerMayAddMembers True 3 3 :=
  fun additions => (by decide : ¬ 3 + 3 ≤ 4) additions.2.2

end QuebecLaw.CollectiveAgreementDecrees.DecreeWagesAndCommittees
