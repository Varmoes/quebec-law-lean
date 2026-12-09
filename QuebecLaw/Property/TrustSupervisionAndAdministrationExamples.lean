import QuebecLaw.Property.TrustSupervisionAndAdministration

namespace QuebecLaw.Property

example : article1285RenunciationRequiresNotarialActEnMinute .privatePurpose = true := rfl
example : article1286RecipientGroup (.fruitsAndRevenues false true) =
    .secondRankFruitsAndRevenueBeneficiaries := rfl
example : article1287Supervisors true .socialPurpose true =
    [.settlorsHeirs, .beneficiariesIncludingFutureBeneficiaries, .legallyDesignatedPersonOrBody] :=
  rfl
example : article1288StatementRequired .personal true = false := rfl
example : article1289RepresentationRoute .privatePurpose false false true =
    .publicCuratorMayExerciseForPrivateTrust := rfl
example : article1290ActorMaySeek .beneficiary (.impugnAct false) = false := rfl
example : article1291CourtMayAuthorizeActingInTrusteesPlace .beneficiary (.refusesOrNeglects true) =
    false := rfl
example : article1292SolidarilyLiable .settlor false true = false := rfl
example : article1293TransferMayIncreasePatrimony .will true = true := rfl
example : article1294JudicialOptions .socialPurpose true true false =
    [.terminateTrust, .substituteClosestSocialPurpose] := rfl
example : article1295NoticeRecipients true false true false =
    [.settlor, .trustee, .beneficiary, .settlorsHeirs] := rfl
example : article1296TrustTerminates .courtConfirmsPurposeImpossible = true := rfl
example : articles1297And1298PropertyRecipient .privatePurpose false false =
    .settlorOrHeirsForRemainingProperty := rfl
example : articles1297And1298PropertyRecipient .socialPurpose true false = .socialPurposeSuccessor := rfl
example : article1298DesignationRequirementsMet true true true true false = false := rfl
example : article1299ThisTitleApplies true = false := rfl
example : article1300RemunerationEntitlement false false = false := rfl
example : article1301SimpleAdministrationActRequired false true = true := rfl
example : SimpleAdministrationRightOrDuty.collectClaimsAndGiveAcquittance ∈ article1302RightsAndDuties :=
  by decide

end QuebecLaw.Property
