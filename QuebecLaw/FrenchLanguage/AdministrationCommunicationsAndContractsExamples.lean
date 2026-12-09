import QuebecLaw.FrenchLanguage.AdministrationCommunicationsAndContracts

namespace QuebecLaw.FrenchLanguage

example : section17WrittenInterAdministrationCommunicationCompliant true false = false := rfl
example : section18InternalCommunicationCompliant .oral true false true = true := rfl
example : section18_1PersonnelCommunicationCompliant .written true false false = false := rfl
example : section18_2OtherLanguagePermitted false = false := rfl
example : section19AssemblyRecordCompliant .minutes true false = false := rfl
example : section20Applies true true = false := rfl
example : section20StaffingKnowledgeCompliant .promotion true false = false := rfl
example : section20OfficeResponseAvailable .notEstablishedOrSubmitted .requestAgencyModification =
    false := rfl
example : section20OfficeResponseAvailable .consideredUnsatisfactoryByOffice .requestAgencyModification =
    true := rfl
example : section20AgencyCriteriaDutyComplied true false = false := rfl
example : section20_1PublicationCompliant true true false = false := rfl
example : section21DefaultLanguageCompliant .loan .frenchAndOther = true := rfl
example : section21DefaultLanguageCompliant .contractOrRelatedSubcontract .frenchAndOther = false :=
  rfl
example : schoolBoardSuspensionApplies .section21 true true false = true := rfl
example : schoolBoardSuspensionApplies .section21_3 true true true = false := rfl
example : section21_1LanguageCompliant .canadianIntergovernmentalUnderM_30 .exclusivelyOther =
    false := rfl
example : section21_2IndigenousAffairsAgreementLanguageCompliant .frenchAndOther = true := rfl
example : section21_3GoverningSource .sentByOnePartyToAnotherUnderContractOrAgreement
    .indigenousAffairsAgreementUnder21_2 = .indigenousAffairsAgreementUnder21_2 := rfl
example : section21_3CommunicationExemptFrom16And16_1 true = true := rfl
example : section21_4OtherVersionMayBeAttached true false .naturalPersonNotResidentInQuebec =
    true := rfl
example : section21_4OtherVersionMayBeAttached false false .naturalPersonNotResidentInQuebec =
    false := rfl
example : section21_5ExclusivelyOtherLanguagePermitted (.tradingPlatformForOtherMovable true true) =
    false := rfl
example : section21_5ExclusivelyOtherLanguagePermitted (.insurancePolicy true false true) =
    true := rfl
example : section21_6ExclusivelyOtherLanguagePermitted (.relatedToContractUnder21 false true) =
    false := rfl
example : section21_6ExclusivelyOtherLanguagePermitted
    .initiationByPartyUnder21_4FirstParagraphSubparagraph1 = true := rfl
example : section21_7FrenchVersionRequiredForPersonnel true true true = false := rfl
example : schoolBoardSuspensionApplies .section21_7 false true false = false := rfl
example : section21_8OtherLanguageAndExemptionFrom16And16_1 true false = false := rfl
example : section21_9LanguageCompliant .seekPermitOrSimilarAuthorization true .exclusivelyOther
    true false false = false := rfl
example : section21_9LanguageCompliant .seekNonContractualSubsidyOrOtherFinancialAssistance true
    .frenchAndOther true false false = true := rfl
example : section21_10SupplyProductRequirementsMet true true false = false := rfl
example : section21_11AgencyObtainedServiceCompliant true true true false = false := rfl
example : schoolBoardSuspensionApplies .section21_11 true true false = true := rfl
example : section21_12ProductException true = true := rfl
example : section21_12ServiceException true true = false := rfl

end QuebecLaw.FrenchLanguage
