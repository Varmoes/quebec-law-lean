import QuebecLaw.CivilProcedure.ExecutionDutiesAndNotices

namespace QuebecLaw.CivilProcedure

example : article669_voluntaryDepositNetOfSupportAmount 50 15 = 35 := rfl

example : ¬ article670_damagesExposure True True := fun exposure => exposure.2 trivial

example : article671_handoverExecution False False False True True .immovable :=
  Or.inr ⟨trivial, trivial⟩

example : ¬ article672_suretyshipJudgmentRequirements True False := fun requirements => requirements.2

example : article673_securityMayBeContested False True .substituteSecurity := Or.inr trivial

example : ¬ article674_acceptedSuretyshipEffects True True False :=
  fun effects => (effects trivial).2

example : ¬ article675_renderingOfAccountExecution True False := fun execution => execution.2

example : ¬ article676_accountRequirements True True True True True False :=
  fun account => account.2.2.2.2 trivial

example : article677_challengeGroundsDeemedValid True True False := ⟨trivial, trivial, id⟩

example : ¬ article678_accountingPartyParticipation True True True :=
  fun participation => (participation trivial).1 trivial

example : ¬ article679_creditorMayUndertakeForcedExecution True False := fun authority => authority.2

example : ¬ article680_executionInstructionsRequirements .seizureAndDisposition True True False :=
  fun instructions => instructions.2.2

example : article681_executionBeginsOnNoticeFiling 10 = 10 := rfl

example : ¬ article682_joiningCreditorRequirements True False True :=
  fun requirements => (requirements trivial).1

example : ¬ article683_participantDuties True True True True False :=
  fun duties => (duties ⟨trivial, trivial⟩).2.2

example : ¬ article684_disclosureOrderEnforceable True False True :=
  fun enforceable => enforceable.2

example : ¬ article685_bailiffLiabilityProtection .propertyRemoval True False False True :=
  fun protection => protection.2.2.2 trivial

example : ¬ article686_priorSpecialClerkAuthorizationRequired True False :=
  fun requirement => requirement trivial

end QuebecLaw.CivilProcedure
