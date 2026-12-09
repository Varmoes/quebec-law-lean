import QuebecLaw.CharterRights.ProgramsAndTribunalOrganization

namespace QuebecLaw.CharterRights

example : ¬ section90_mayWithdrawProgramApproval True False := fun withdrawal => withdrawal.2

example : ¬ section91_agreedChangeRequirements True True True True False .modify :=
  fun change => change.2.2.2.2

example : section92_consultationRequirement True False := fun other => other trivial

example : ¬ section93_tribunalOrAttorneyGeneralDisclosureRequirement True True False :=
  fun requirement => (requirement trivial).2

example : section94_settlementNegotiationDisclosureBarred True True False True :=
  ⟨trivial, And.right⟩

example : ¬ section95_compelledTestimonyOrProductionBarred True True True False :=
  fun bar => bar.2.2.1 trivial

example : ¬ section96_civilActionBarred False True False :=
  fun bar => bar.elim id And.right

example : ¬ section97_selectionCommitteePayments False True True :=
  fun payments => payments.1 trivial

example : ¬ section98_amendedDraftRequirements True True False :=
  fun requirements => (requirements trivial).2

example : ¬ section99_regulationRequirements True False := fun requirements => requirements.2

example : section100_humanRightsTribunalEstablished := trivial

example : ¬ section101_tribunalComposition 6 True True :=
  fun composition => (by decide : ¬ 7 ≤ 6) composition.1

example : ¬ section102_oathRequirements True True False True .president :=
  fun oaths => oaths.2.2

example : ¬ section103_governmentMayDesignateAdditionalJudge True False True True True :=
  fun designation => designation.2.1

example : ¬ section104_heardInDivision False .preliminaryOrIncidentalOrSection81Or82 := id

example : section105_bailiffMayReturnService True True := ⟨trivial, trivial⟩

example : section106_ethicsCodeEffectiveDay 10 none = 25 := rfl

example : section106_ethicsCodeEffectiveDay 10 (some 32) = 32 := rfl

example : ¬ section107_replacementPresident True False := fun replacement => replacement.2

example : ¬ section108_overdueApplicationRouting True True False False :=
  fun routing => (routing trivial).elim And.right id

example : ¬ section109_reviewOrInjunctionBarred True True := fun barred => barred.2 trivial

example : ¬ section110_presidentMayAdoptRegulation False True :=
  fun regulation => regulation.1

end QuebecLaw.CharterRights
