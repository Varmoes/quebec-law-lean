namespace QuebecLaw.FrenchLanguage

def section22_otherLanguageMaySupplementFrenchSigns
    (healthOrPublicSafetyRequiresUse regulationAuthorizesBilingualSigns : Prop) : Prop :=
  healthOrPublicSafetyRequiresUse ∨ regulationAuthorizesBilingualSigns

def section22_trafficSignFrenchMayBeSupplementedOrReplaced
    (bySymbolsOrPictographs : Prop) : Prop :=
  bySymbolsOrPictographs

def section22_otherLanguageMayBeUsedInTrafficSign
    (healthOrPublicSafetyRequirementsApply noSymbolOrPictographSatisfiesRequirements : Prop) :
    Prop :=
  healthOrPublicSafetyRequirementsApply ∧ noSymbolOrPictographSatisfiesRequirements

def section22_1_nonFrenchThoroughfareSpecificTermAllowed
    (withinMunicipality genericTermFrench sanctionedByUsage unmistakableCulturalOrHistoricalMerit :
      Prop) : Prop :=
  withinMunicipality ∧ genericTermFrench ∧
    (sanctionedByUsage ∨ unmistakableCulturalOrHistoricalMerit)

def section22_2_englishOnlyWrittenCommunicationAllowed
    (personRequests eligibleForEnglishInstructionUnderIncludedProvisions
      agencyCorrespondedOnlyInEnglishWithSpecificNaturalPersonOnTheirFileBeforeMay13Of2021
      priorCorrespondenceBasedOnPublicHealthEmergency : Prop) : Prop :=
  (personRequests ∧ eligibleForEnglishInstructionUnderIncludedProvisions) ∨
    (agencyCorrespondedOnlyInEnglishWithSpecificNaturalPersonOnTheirFileBeforeMay13Of2021 ∧
      ¬ priorCorrespondenceBasedOnPublicHealthEmergency)

inductive AgencyBilingualPurpose where
  | healthSafetyOrNaturalJustice
  | englishEducationEligibleServices
  | servicesToSection95BodiesOrIndigenousPersons
  | newcomerWelcomeServices
  | externalServicesAndRelations
  | touristServices
  | otherPurposeUnderMinisterialRegulation

structure AgencyBilingualPurposeFacts where
  healthSafetyOrNaturalJusticeRequires : Prop
  entitledToEnglishInstructionUnderIncludedProvisions : Prop
  section95BodyOrIndigenousPerson : Prop
  firstSixMonthsSinceArrivalInQuebec : Prop
  servicesAndRelationsOutsideQuebec : Prop
  providingTouristServices : Prop
  otherPurposeAuthorizedByRegulationAndCompatibleWithAct : Prop

def section22_3_coveredPurpose (facts : AgencyBilingualPurposeFacts) : AgencyBilingualPurpose → Prop
  | .healthSafetyOrNaturalJustice => facts.healthSafetyOrNaturalJusticeRequires
  | .englishEducationEligibleServices => facts.entitledToEnglishInstructionUnderIncludedProvisions
  | .servicesToSection95BodiesOrIndigenousPersons => facts.section95BodyOrIndigenousPerson
  | .newcomerWelcomeServices => facts.firstSixMonthsSinceArrivalInQuebec
  | .externalServicesAndRelations => facts.servicesAndRelationsOutsideQuebec
  | .touristServices => facts.providingTouristServices
  | .otherPurposeUnderMinisterialRegulation => facts.otherPurposeAuthorizedByRegulationAndCompatibleWithAct

structure LanguageDirectiveFacts where
  bodyUnderSection29_16 : Prop
  agencyMadeOrReviewedSection29_15Directive : Prop
  departmentOrSanteQuebecMadeOrReviewedSection29_16Directive : Prop
  approvedUnderFirstParagraphOf29_17 : Prop
  approvedUnder29_19 : Prop
  sentUnderSecondParagraphOf29_17 : Prop

def section22_3_directiveGate (facts : LanguageDirectiveFacts) : Prop :=
  (facts.bodyUnderSection29_16 → facts.departmentOrSanteQuebecMadeOrReviewedSection29_16Directive) ∧
  (¬ facts.bodyUnderSection29_16 → facts.agencyMadeOrReviewedSection29_15Directive) ∧
  (facts.approvedUnderFirstParagraphOf29_17 ∨ facts.approvedUnder29_19 ∨
    facts.sentUnderSecondParagraphOf29_17)

def section22_3_writtenBilingualUseAllowed (directive : LanguageDirectiveFacts)
    (facts : AgencyBilingualPurposeFacts) (purpose : AgencyBilingualPurpose) : Prop :=
  section22_3_directiveGate directive ∧ section22_3_coveredPurpose facts purpose

inductive BilingualConsumerContractKind where
  | successivePerformance | touristLodgingOrPropertyLease | other

def section22_3_consumerContractBilingualAllowed (directive : LanguageDirectiveFacts)
    (facts : AgencyBilingualPurposeFacts) (purpose : AgencyBilingualPurpose) :
    BilingualConsumerContractKind → Prop
  | .successivePerformance => section22_3_writtenBilingualUseAllowed directive facts purpose
  | .touristLodgingOrPropertyLease => section22_3_writtenBilingualUseAllowed directive facts .touristServices
  | .other => False

def section22_3_contractRelatedWritingBilingualAllowed (directive : LanguageDirectiveFacts)
    (facts : AgencyBilingualPurposeFacts) (purpose : AgencyBilingualPurpose)
    (writingUnderSection21_3Or21_8 relatesToConsumerContract necessaryForEnteringConsumerContract :
      Prop) : Prop :=
  section22_3_writtenBilingualUseAllowed directive facts purpose ∧ writingUnderSection21_3Or21_8 ∧
    (relatesToConsumerContract ∨ necessaryForEnteringConsumerContract)

def section22_4_newcomerLanguageServiceDuties
    (otherLanguageUsedForWelcomeUnder22_3 measuresEnsureFrenchOnlyAfterSixMonths
      demandVolumeWarrants motherTongueGivenPreference : Prop) : Prop :=
  otherLanguageUsedForWelcomeUnder22_3 →
    measuresEnsureFrenchOnlyAfterSixMonths ∧ (demandVolumeWarrants → motherTongueGivenPreference)

def section22_5_nonFrenchMediaException
    (communicationForMediaDisseminatingInOtherLanguage orPublicityCarriedBySuchMedia : Prop) :
    Prop :=
  communicationForMediaDisseminatingInOtherLanguage ∨ orPublicityCarriedBySuchMedia

def section22_5_electedOfficerException (communicationByMinisterOrAgencyElectedOfficeHolder
    intendedForCivilAdministrationBodyOrStaff : Prop) : Prop :=
  communicationByMinisterOrAgencyElectedOfficeHolder ∧ ¬ intendedForCivilAdministrationBodyOrStaff

def section22_5_researchDocumentException (researchDocumentCoveredAndMeetsRegulatoryConditions
    isSection21Contract isApplicationWritingForAuthorizationOrFinancialAssistance : Prop) : Prop :=
  researchDocumentCoveredAndMeetsRegulatoryConditions ∧ ¬ isSection21Contract ∧
    ¬ isApplicationWritingForAuthorizationOrFinancialAssistance

def section22_5_externalRelationsDocumentException (usedInRelationsOutsideQuebec
    excludedSections16Or16_1OrAgreements21_1Or21_2OrRelated21_3 : Prop) : Prop :=
  usedInRelationsOutsideQuebec ∧ ¬ excludedSections16Or16_1OrAgreements21_1Or21_2OrRelated21_3

def section22_5_externalDocumentAdaptedSection21_7Duty
    (documentQualifiesForExternalRelationsException compliesWithAdaptedSection21_7 : Prop) : Prop :=
  documentQualifiesForExternalRelationsException → compliesWithAdaptedSection21_7

def section22_5_internationalOralCommunicationException
    (oralCommunicationWithPersonFromOutsideQuebec necessaryForQuebecInternationalAction : Prop) :
    Prop :=
  oralCommunicationWithPersonFromOutsideQuebec ∧ necessaryForQuebecInternationalAction

def section22_5_otherStateLawOrPracticeException (mustUseOtherLanguageToComply : Prop) : Prop :=
  mustUseOtherLanguageToComply

def section22_5_interStateCooperationException (otherLanguageNecessaryForCooperationMeasures
    documentCoveredByExcludedSections16_16_1_21Through21_3 : Prop) : Prop :=
  otherLanguageNecessaryForCooperationMeasures ∧ ¬ documentCoveredByExcludedSections16_16_1_21Through21_3

def section22_5_healthLegislationException (purposeOfHealthSystemActSection18OrInuitNaskapiActSection15 :
    Prop) : Prop :=
  purposeOfHealthSystemActSection18OrInuitNaskapiActSection15

def section23_recognizedBodyPublicLanguageDuties
    (recognizedUnder29_1 publicServicesAvailableInOfficialLanguage
      publicNoticesCommunicationsAndPrintedMatterInOfficialLanguage
      devisesServiceAvailabilityMeasuresAndLanguageVerificationCriteriaAndProcedures
      submitsMeasuresCriteriaAndProceduresToOfficeApproval : Prop) : Prop :=
  recognizedUnder29_1 → publicServicesAvailableInOfficialLanguage ∧
    publicNoticesCommunicationsAndPrintedMatterInOfficialLanguage ∧
    devisesServiceAvailabilityMeasuresAndLanguageVerificationCriteriaAndProcedures ∧
    submitsMeasuresCriteriaAndProceduresToOfficeApproval

def section24_recognizedBodyMayUseBilingualSigns
    (recognizedUnder29_1 frenchTextPredominates : Prop) : Prop :=
  recognizedUnder29_1 ∧ frenchTextPredominates

end QuebecLaw.FrenchLanguage
