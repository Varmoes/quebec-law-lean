import QuebecLaw.CivilProcedure.SmallClaimsEnforcementAndClassAuthorization

namespace QuebecLaw.CivilProcedure

example : ¬ article563_applicationOrProofBasedOnJudgmentDismissed True True False True :=
  fun dismissal => dismissal.2.2.1

example : ¬ article564_judicialReviewException True False := fun exception => exception.2

example : ¬ article565_executionTransferGround 1500000 := fun ground => Nat.lt_irrefl _ ground

example : article566_creditorMayPrepareNotice True := trivial

example : ¬ article567_executionCostClaimable False := id

example : ¬ article568_revocationApplicationRequirements True True False 29 :=
  fun requirements => requirements.2.2.1

example : article569_filingFeeRequirementMet False True := Or.inr trivial

example : ¬ article570_mediationMayBeMandatory True True :=
  fun mandatory => mandatory.2 trivial

example : ¬ article571_entityMaySeekRepresentation .partnership True False :=
  fun representation => representation.2

example : ¬ article572_mayAssignDespiteRecusalGround True False := fun assignment => assignment.2

example : article573_centralRegistryRequirements True (fun _ => True) :=
  ⟨trivial, fun _ => trivial⟩

example : ¬ article574_authorizationApplicationRequirements True True True 29 :=
  fun requirements => (by decide : ¬ 30 ≤ 29) requirements.2.2.2

example : ¬ article575_authorizationCriteria True True True False := fun criteria => criteria.2.2.2

example : article576_optOutAllowed False True True := Or.inr ⟨trivial, trivial⟩

example : ¬ article577_mayAuthorizeReplacementPlaintiff True True False True :=
  fun authorization => authorization.2.2.1

example : article578_classAuthorizationAppealPermitted False .authorizationDeniedApplicantAppeals :=
  trivial

example : ¬ article578_classAuthorizationAppealPermitted False .authorizationDeniedClassMemberAppeals :=
  id

end QuebecLaw.CivilProcedure
