import QuebecLaw.Family.FiliationRecordsAdministration

namespace QuebecLaw.Family

example : article542_10RegisterCustodian = .employmentAndSocialSolidarity := rfl
example : article542_10RegisterContents =
    [.entitledInformationAndDocuments, .thirdPersonWishesAboutContact] := rfl
example : article542_11MustDiscloseToRequester .surrogacyAllPartiesDomiciledInQuebec
    (.firstDegreeDescendant true) true true true = true := rfl
example : article542_11MustDiscloseToRequester .thirdPersonReproductiveMaterial
    .personBornOfProject true true false = false := rfl
example : article542_11MustDiscloseToPhysician .thirdPersonReproductiveMaterial false true true =
    false := rfl
example : article542_11MayInvestigate true = true := rfl
example : article542_12MustDiscloseToRequester .surrogacyBirthParentDomiciledOutsideQuebec
    .personBornOfProject true true true = true := rfl
example : article542_12MustDiscloseToPhysician .surrogacyAllPartiesDomiciledInQuebec true true true =
    false := rfl
example : article542_12RegistryDutiesDischarged true false = false := rfl
example : article542_13MayRequireFromPublicBody .healthAndSocialServices true false = false := rfl
example : article542_13MayAccessJudicialFile .employmentAndSocialSolidarity true true = true := rfl
example : article542_14RegistrarMustDepositAgreement true false true = false := rfl
example : article542_14RegistrarEntriesCompliant false true true true = false := rfl
example : article542_15InformationToCollect .assistedCentreMaterialFromOutsideQuebec =
    .nameContactAndRegulatedProfileToExtentKnown := rfl
example : article542_15InformationToCollect .assistedCentreMaterialFromQuebec =
    .centreAssignedIdentifier := rfl
example : article542_15TransmissionCompliant true true = true := rfl
example : article542_15RegistrarEntriesCompliant false true true true true = false := rfl
example : article542_16HealthMinisterMustRegister false = false := rfl
example : article542_16RegistrationCompliant true true false = false := rfl
example : article542_17DeemingApplies true true false = true := rfl
example : article542_17DeemingApplies true true true = false := rfl
example : article542_17BirthParentTransmissionCompliant true true = true := rfl
example : article542_17RegistrarEntriesCompliant true true true true false = false := rfl
example : article542_18MayObtainNecessaryMedicalInformation true true false true = true := rfl
example : article542_18AuthorityMustDiscloseIdentificationAndContact true false false false =
    false := rfl
example : article542_18AuthorityMustDiscloseIdentificationAndContact true true true true =
    false := rfl
example : article542_18AuthorityMustDiscloseIdentificationAndContact true true true false =
    true := rfl
example : article542_18PrivacyDutiesDischarged true true false = false := rfl

end QuebecLaw.Family
