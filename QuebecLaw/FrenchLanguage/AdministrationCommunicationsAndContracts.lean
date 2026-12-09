namespace QuebecLaw.FrenchLanguage

def section17WrittenInterAdministrationCommunicationCompliant
    (betweenCivilAdministrationBodies exclusivelyFrench : Bool) : Bool :=
  !betweenCivilAdministrationBodies || exclusivelyFrench

inductive AdministrationCommunicationMedium where
  | oral
  | written
  deriving Repr, DecidableEq

def section18InternalCommunicationCompliant (_medium : AdministrationCommunicationMedium)
    (internalToCivilAdministration exclusivelyFrench otherLanguageAllowedUnder18_2 : Bool) : Bool :=
  !internalToCivilAdministration || exclusivelyFrench || otherLanguageAllowedUnder18_2

def section18_1PersonnelCommunicationCompliant (_medium : AdministrationCommunicationMedium)
    (betweenPersonnelInExerciseOfFunctions exclusivelyFrench otherLanguageAllowedUnder18_2 : Bool) :
    Bool :=
  !betweenPersonnelInExerciseOfFunctions || exclusivelyFrench || otherLanguageAllowedUnder18_2

def section18_2OtherLanguagePermitted (agencyExercisedOptionProvidedByDivision : Bool) : Bool :=
  agencyExercisedOptionProvidedByDivision

inductive Section19AssemblyRecord where
  | noticeOfMeeting
  | agenda
  | minutes
  deriving Repr, DecidableEq

def section19AssemblyRecordCompliant (_record : Section19AssemblyRecord)
    (civilAdministrationDeliberativeAssembly exclusivelyFrench : Bool) : Bool :=
  !civilAdministrationDeliberativeAssembly || exclusivelyFrench

inductive Section20StaffingAction where
  | appointment
  | transfer
  | promotion
  deriving Repr, DecidableEq

def section20Applies (recognizedUnder29_1 implementsMeasuresApprovedUnder23 : Bool) : Bool :=
  !recognizedUnder29_1 || !implementsMeasuresApprovedUnder23

def section20StaffingKnowledgeCompliant (_action : Section20StaffingAction)
    (sectionApplies appropriateKnowledgeOfFrench : Bool) : Bool :=
  !sectionApplies || appropriateKnowledgeOfFrench

inductive Section20CriteriaStatus where
  | criteriaAndVerificationProceduresSubmitted
  | notEstablishedOrSubmitted
  | consideredUnsatisfactoryByOffice
  deriving Repr, DecidableEq

inductive Section20OfficeResponse where
  | establishCriteriaAndProcedures
  | requestAgencyModification
  deriving Repr, DecidableEq

def section20OfficeResponseAvailable (status : Section20CriteriaStatus)
    (response : Section20OfficeResponse) : Bool :=
  match status, response with
  | .notEstablishedOrSubmitted, .establishCriteriaAndProcedures
  | .consideredUnsatisfactoryByOffice, _ => true
  | _, _ => false

def section20AgencyCriteriaDutyComplied (establishedCriteriaAndProcedures
    submittedToOfficeForApproval : Bool) : Bool :=
  establishedCriteriaAndProcedures && submittedToOfficeForApproval

def section20_1PublicationCompliant (withinThreeMonthsAfterFiscalYearEnd
    countsOfPositionsRequiringOtherLanguageForAccessOrRetentionPublished
    positionsForWhichOtherLanguageDesirablePublished : Bool) : Bool :=
  withinThreeMonthsAfterFiscalYearEnd && countsOfPositionsRequiringOtherLanguageForAccessOrRetentionPublished &&
    positionsForWhichOtherLanguageDesirablePublished

inductive SchoolBoardSuspensionProvision where
  | section21
  | section21_3
  | section21_7
  | section21_11
  deriving Repr, DecidableEq

/-- The consolidated XML reports a court suspension for the listed provisions.
Its continued force is a case-specific input. -/
def schoolBoardSuspensionApplies (_provision : SchoolBoardSuspensionProvision)
    (orderStillInForce englishLanguageSchoolBoard partnerOrContractingPartyRequiresFrench : Bool) :
    Bool :=
  orderStillInForce && englishLanguageSchoolBoard && !partnerOrContractingPartyRequiresFrench

inductive AdministrationDocumentLanguage where
  | exclusivelyFrench
  | frenchAndOther
  | exclusivelyOther
  deriving Repr, DecidableEq

inductive Section21Contract where
  | contractOrRelatedSubcontract
  | loan
  | financialRiskManagementInstrumentOrContract
  deriving Repr, DecidableEq

def section21DefaultLanguageCompliant (contract : Section21Contract)
    (language : AdministrationDocumentLanguage) : Bool :=
  language == .exclusivelyFrench ||
    (language == .frenchAndOther && contract != .contractOrRelatedSubcontract)

inductive Section21_1Agreement where
  | canadianIntergovernmentalUnderM_30
  | internationalOrOtherAgreementUnderM_25_1_1
  deriving Repr, DecidableEq

def section21_1LanguageCompliant (_agreement : Section21_1Agreement)
    (language : AdministrationDocumentLanguage) : Bool :=
  language != .exclusivelyOther

def section21_2IndigenousAffairsAgreementLanguageCompliant
    (language : AdministrationDocumentLanguage) : Bool :=
  language != .exclusivelyOther

inductive Section21_3Writing where
  | sentToEnterContractOrAgreementWithAdministration
  | relatedToContractOrAgreementToWhichAdministrationIsParty
  | sentByOnePartyToAnotherUnderContractOrAgreement
  deriving Repr, DecidableEq

inductive Section21_3SourceInstrument where
  | contractUnder21
  | intergovernmentalOrInternationalAgreementUnder21_1
  | indigenousAffairsAgreementUnder21_2
  deriving Repr, DecidableEq

def section21_3GoverningSource (_writing : Section21_3Writing) (source : Section21_3SourceInstrument) :
    Section21_3SourceInstrument :=
  source

def section21_3CommunicationExemptFrom16And16_1 (communicationAlsoQualifyingWriting : Bool) : Bool :=
  communicationAlsoQualifyingWriting

inductive Section21_4ContractingParty where
  | naturalPersonNotResidentInQuebec
  | legalPersonOrEnterpriseNotRequiredToRegisterWithHeadOfficeInNonFrenchOfficialState
  | exemptUnder95
  | legalPersonOrEnterpriseWithSoleEstablishmentOnLandUnder97
  | other
  deriving Repr, DecidableEq

def section21_4OtherVersionMayBeAttached (contractEnteredInQuebec governmentRegulationPermits : Bool)
    (party : Section21_4ContractingParty) : Bool :=
  governmentRegulationPermits || (contractEnteredInQuebec && party != .other)

inductive Section21_5ContractException where
  | enteredOutsideQuebec
  | clearingHouse (regulatoryConditionsMet : Bool)
  | tradingPlatformForGovernedDerivativeOrSecurity (regulatoryConditionsMet : Bool)
  | tradingPlatformForOtherMovable (regulatoryConditionsMet consumerContract : Bool)
  | insurancePolicy (noFrenchEquivalentInQuebec fromOutsideQuebec notWidelyUsedInQuebec : Bool)
  | other
  deriving Repr, DecidableEq

def section21_5ExclusivelyOtherLanguagePermitted : Section21_5ContractException → Bool
  | .enteredOutsideQuebec => true
  | .clearingHouse regulated | .tradingPlatformForGovernedDerivativeOrSecurity regulated => regulated
  | .tradingPlatformForOtherMovable regulated consumer => regulated && !consumer
  | .insurancePolicy noEquivalent outside uncommon => noEquivalent && (outside || uncommon)
  | .other => false

inductive Section21_6WritingException where
  | relatedToContractUnder21_5
  | relatedToContractUnder21 (agencyAgrees authenticSemiAuthenticOrLegallyPrevailing : Bool)
  | initiationByPartyUnder21_4FirstParagraphSubparagraph1
  | other
  deriving Repr, DecidableEq

def section21_6ExclusivelyOtherLanguagePermitted : Section21_6WritingException → Bool
  | .relatedToContractUnder21_5 | .initiationByPartyUnder21_4FirstParagraphSubparagraph1 => true
  | .relatedToContractUnder21 agrees qualifying => agrees && qualifying
  | .other => false

def section21_7FrenchVersionRequiredForPersonnel (exclusivelyOtherUnder21_5Or21_6
    functionsRequireExaminingPart participatesInNegotiatingOrDrafting : Bool) : Bool :=
  exclusivelyOtherUnder21_5Or21_6 && functionsRequireExaminingPart &&
    !participatesInNegotiatingOrDrafting

def section21_8OtherLanguageAndExemptionFrom16And16_1 (writtenCommunicationNecessaryToConclude
    contractOrAgreementMayBeDrawnUpInThatOtherLanguage : Bool) : Bool :=
  writtenCommunicationNecessaryToConclude && contractOrAgreementMayBeDrawnUpInThatOtherLanguage

inductive Section21_9ApplicationWriting where
  | seekPermitOrSimilarAuthorization
  | seekNonContractualSubsidyOrOtherFinancialAssistance
  | requiredBecauseOfAuthorizationOrAssistance
  deriving Repr, DecidableEq

def section21_9LanguageCompliant (_writing : Section21_9ApplicationWriting)
    (legalPersonOrEnterpriseSendingToCivilAdministration : Bool)
    (language : AdministrationDocumentLanguage)
    (adapted21_4Permission adapted21_6Permission governmentRegulationAllowsOther : Bool) :
    Bool :=
  !legalPersonOrEnterpriseSendingToCivilAdministration ||
    match language with
    | .exclusivelyFrench => true
    | .frenchAndOther => adapted21_4Permission || governmentRegulationAllowsOther
    | .exclusivelyOther => adapted21_6Permission || governmentRegulationAllowsOther

def section21_10SupplyProductRequirementsMet (supplyContractUnderC_65_1WithLegalPersonOrEnterprise
    inscriptionsFrenchWhereRequiredUnder51 productCompliesWithApplicable52_1Or54 : Bool) : Bool :=
  !supplyContractUnderC_65_1WithLegalPersonOrEnterprise ||
    (inscriptionsFrenchWhereRequiredUnder51 && productCompliesWithApplicable52_1Or54)

def section21_11AgencyObtainedServiceCompliant (providerLegalPersonOrEnterprise intendedForPublic
    agencyRequiresFrench agencyRequiresProviderToFollowRulesApplicableToAgency : Bool) : Bool :=
  !providerLegalPersonOrEnterprise ||
    if intendedForPublic then agencyRequiresProviderToFollowRulesApplicableToAgency
    else agencyRequiresFrench

def section21_12ProductException (cannotObtainCompliantProductOrEquivalentInTime : Bool) :
    Bool :=
  cannotObtainCompliantProductOrEquivalentInTime

def section21_12ServiceException (intendedForPublic cannotBeRenderedInFrench : Bool) : Bool :=
  !intendedForPublic && cannotBeRenderedInFrench

end QuebecLaw.FrenchLanguage
