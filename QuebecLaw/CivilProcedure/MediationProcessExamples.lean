import QuebecLaw.CivilProcedure.MediationProcess

open QuebecLaw.CivilProcedure

example : article605ConflictDisclosureRequired false true false = true := rfl
example : article606MayClaimNonCompellability (.mediator true true false) = false := rfl
example : article606DocumentProductionProtected .participant false true false = false := rfl
example : article606InformationOrStatementExcluded true true = true := rfl
example : article607AccessRightBarApplies true = true := rfl
example : article607PersonalInformationObjectionBarApplies true false = false := rfl
example : article607_1CourtMayReferToMediation true true false 45 = true := rfl
example : article607_1CourtMayReferToMediation true true false 46 = false := rfl
example : article607_1ExchangedEvidenceMayBeFiled true true false = false := rfl
example : article608InitiationEffect .unilateralInitiativeWithoutResponse =
    .refusalToParticipate := rfl
example : article609CompanionPermitted true false = false := rfl
example : article609SettlementAuthorityAvailable false true = true := rfl
example : article610MediatorDutiesMet true false = false := rfl
example : article610MaySuspend true = true := rfl
example : article611SeparateCommunicationCompliant false = false := rfl
example : article611RelevantInformationDisclosurePermitted true = true := rfl
