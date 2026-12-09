import QuebecLaw.Property.AdministrationPowersAndDuties

namespace QuebecLaw.Property

example : article1303MustContinueUseOrOperation true = true := rfl
example : article1303ChangeDestinationPermitted (.court false) = false := rfl
example : article1304InvestmentCompliant true false = false := rfl
example : article1304ChangeableInvestments = [.madeBeforeTakingOffice, .madeByAdministrator] := rfl
example : article1305TransactionPermitted .onerousAlienation false true .none = true := rfl
example : article1305TransactionPermitted .hypothec false true .none = false := rfl
example : article1306ObjectiveRequired .increasePatrimony true = true := rfl
example : article1307ActPermitted .investment false = false := rfl
example : article1308DutiesAndPowersRespected true true false = false := rfl
example : article1308ExemptFromLiabilityForLoss .normalAndAuthorizedUse = true := rfl
example : article1309ConductCompliant ⟨true, true, false, true, true⟩ = false := rfl
example : article1310ConductCompliant ⟨true, false, false, true, true⟩ = true := rfl
example : article1310ConductCompliant ⟨true, false, false, false, true⟩ = false := rfl
example : article1311DisclosureRequired .rightAgainstBeneficiaryOrInProperty false true =
    some .legallyDesignatedTrustSupervisor := rfl
example : article1311DisclosureRequired (.enterpriseInterest true) true false = none := rfl
example : article1311DisclosureCompliant false true = false := rfl
example : article1312TransactionPermitted (.acquireRightInPropertyOrAgainstBeneficiary true)
    false false false = true := rfl
example : article1312TransactionPermitted .contractAffectingAdministeredProperty false true false =
    false := rfl
example : article1313PropertySeparationCompliant true = false := rfl
example : article1314UseForOwnBenefitPermitted .informationObtainedThroughAdministration
    true false = true := rfl
example : article1315GratuitousDispositionPermitted false true false = false := rfl
example : article1315MayRenounceBeneficiaryOrPatrimonyRight false = false := rfl
example : article1316ProceedingAvailable .intervene true false = false := rfl
example : article1317ImpartialityDutyDischarged true true false = false := rfl
example : article1318CourtMayReduce .adultUnderTutorshipOrProtectionMandate = true := rfl
example : article1319PersonalLiability .trustPatrimony true =
    .excludedToContractingThirdPersons := rfl
example : article1319PersonalLiability .own true =
    .remainsSubjectToThirdPersonsOtherRights := rfl
example : article1320ExcessPowersLiability true false true = false := rfl
example : article1320ExcessPowersLiability true false false = true := rfl

end QuebecLaw.Property
