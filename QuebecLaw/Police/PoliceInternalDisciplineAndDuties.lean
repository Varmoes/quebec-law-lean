namespace QuebecLaw.Police

def section256MunicipalDisciplineByLawRequired (municipalityHasPoliceForce : Bool) : Bool :=
  municipalityHasPoliceForce

def section256CertifiedCopyTransmissionComplies
    (sentByClerkOrClerkTreasurer certifiedCopy sentToMinister : Bool) : Bool :=
  sentByClerkOrClerkTreasurer && certifiedCopy && sentToMinister

def section256MinisterMayMakeByLaw (municipalityFailedToMakeByLawBeforeJune16_2001 : Bool) : Bool :=
  municipalityFailedToMakeByLawBeforeJune16_2001

def section256MinisterialByLawDeemedMunicipal (ministerMadeUnderSection256 : Bool) : Bool :=
  ministerMadeUnderSection256

inductive GovernmentPoliceDisciplineRegulationSubject where
  | sureteDuQuebec (directorGeneralRecommended : Bool)
  | montrealPolice (municipalCouncilRecommended : Bool)
  | specializedPoliceForce (actingForceDirectorRecommended : Bool)

def section257RequiredRecommendationPresent (subject : GovernmentPoliceDisciplineRegulationSubject) :
    Bool :=
  match subject with
  | .sureteDuQuebec recommended | .montrealPolice recommended |
      .specializedPoliceForce recommended => recommended

def section257GovernmentMustMakeDisciplineRegulation
    (subject : GovernmentPoliceDisciplineRegulationSubject) : Bool :=
  section257RequiredRecommendationPresent subject

structure PoliceInternalDisciplineByLawContents where
  setsDutiesAndStandardsForQualityEffectivenessAndRespectForAuthority : Bool
  definesDisciplinaryBreaches : Bool
  setsDisciplinaryProcedure : Bool
  definesPowersOfAuthorities : Bool
  setsSanctions : Bool
  prohibitsUseOfEmployerItemsForNonDutiesWhileOnDuty : Bool

def section258CoreRequirementsMet (contents : PoliceInternalDisciplineByLawContents) : Bool :=
  contents.setsDutiesAndStandardsForQualityEffectivenessAndRespectForAuthority &&
    contents.definesDisciplinaryBreaches && contents.setsDisciplinaryProcedure &&
    contents.definesPowersOfAuthorities && contents.setsSanctions &&
    contents.prohibitsUseOfEmployerItemsForNonDutiesWhileOnDuty

inductive PoliceDisciplineSanctionText where
  | french
  | english

def section258InfluenceOrFavourSanctionsReflectWording (text : PoliceDisciplineSanctionText)
    (addressesCoveredConduct providesDismissal providesFine : Bool) : Bool :=
  addressesCoveredConduct && match text with
  | .french => providesDismissal || providesFine
  | .english => providesDismissal && providesFine

def section258AdditionalSanctionBarred
    (chapterOneSanctionImposed similarMisconduct sameEvent section119PermitsAdditionalSanction :
      Bool) : Bool :=
  chapterOneSanctionImposed && similarMisconduct && sameEvent &&
    !section119PermitsAdditionalSanction

def section259DisciplineByLawAppliesSubjectToEmploymentTerms
    (disciplineByLawOtherwiseApplies consistentWithApplicableLabourContractAndCollectiveAgreement :
      Bool) : Bool :=
  disciplineByLawOtherwiseApplies && consistentWithApplicableLabourContractAndCollectiveAgreement

inductive ReportablePoliceConduct where
  | possibleCriminalOffence
  | possibleEthicsBreachAffectingRightsEnforcementOrPublicSafety (personallyKnown : Bool)

def section260DutyToInformDirector (conduct : ReportablePoliceConduct)
    (conductOfAnotherOfficer learnedAsUnionRepresentative : Bool) : Bool :=
  conductOfAnotherOfficer && !learnedAsUnionRepresentative && match conduct with
  | .possibleCriminalOffence => true
  | .possibleEthicsBreachAffectingRightsEnforcementOrPublicSafety personallyKnown => personallyKnown

def section260DutyToParticipateOrCooperate (investigationConcernsSection260Conduct : Bool) : Bool :=
  investigationConcernsSection260Conduct

inductive PoliceReportingRetaliatoryConduct where
  | harassment
  | intimidation
  | retaliation
  | threatenedRetaliation
  | attempt
  | conspiracy

def section261RetaliatoryConductProhibited (_conduct : PoliceReportingRetaliatoryConduct)
    (motivatedByActualOrIntendedSection260ReportOrCooperation : Bool) : Bool :=
  motivatedByActualOrIntendedSection260ReportOrCooperation

def section261DissuasionProhibited (attemptsToDissuadeOfficerFromSection260Duty : Bool) : Bool :=
  attemptsToDissuadeOfficerFromSection260Duty

def section262OfficerWitnessMustProvideStatementAndDocuments
    (interviewedAsWitnessOnComplaintAgainstAnotherOfficer : Bool) : Bool :=
  interviewedAsWitnessOnComplaintAgainstAnotherOfficer

def section262OfficerWitnessDisclosureComplies
    (statementComplete officerAttestsAuthorship copiesOfAllRelevantDocumentsProvided : Bool) :
    Bool :=
  statementComplete && officerAttestsAuthorship && copiesOfAllRelevantDocumentsProvided

def section262OfficerWitnessMayHaveAdvocate (officerWantsAssistance : Bool) : Bool :=
  officerWantsAssistance

def section262UseOfStatementAgainstWitnessBarred
    (statementGivenUnderSection262 caseOfPerjury : Bool) : Bool :=
  statementGivenUnderSection262 && !caseOfPerjury

def section263InvestigatorWarningsComply
    (toldOfficerOfComplaint gaveUsualWarnings toldOfficerStatementNotRequired : Bool) : Bool :=
  toldOfficerOfComplaint && gaveUsualWarnings && toldOfficerStatementNotRequired

structure OnDutyPoliceUniformFacts where
  wearsFullIssuedUniform : Bool
  wearsOrCarriesAllIssuedEquipment : Bool
  noSubstitution : Bool
  noAlteration : Bool
  noSubstantialCoverOrHiddenSignificantElement : Bool
  noInterferenceWithIntendedUse : Bool

inductive PoliceUniformException where
  | applicableLegislativeExemption
  | competentAuthorization (dutiesRequireOrSpecialCircumstancesWarrant : Bool)
  | none

def section263_1UniformAndEquipmentRequirementsMet (facts : OnDutyPoliceUniformFacts)
    (exception : PoliceUniformException) : Bool :=
  let exempt := match exception with
    | .applicableLegislativeExemption => true
    | .competentAuthorization warranted => warranted
    | .none => false
  exempt ||
    (facts.wearsFullIssuedUniform && facts.wearsOrCarriesAllIssuedEquipment &&
      facts.noSubstitution && facts.noAlteration &&
      facts.noSubstantialCoverOrHiddenSignificantElement && facts.noInterferenceWithIntendedUse)

def section263_2CompetentAuthorityMustOverseeSpecialConstableChapterCompliance : Bool :=
  true

inductive PoliceDisciplineOffenceReportActor where
  | forceDirectorForPoliceOfficer
  | competentAuthorityForSpecialConstable

def section263_3MustSendOffenceReportToProsecutorWithoutDelay
    (_actor : PoliceDisciplineOffenceReportActor) (coveredPersonContravenedChapter : Bool) : Bool :=
  coveredPersonContravenedChapter

inductive PolicePriorityIssuingAuthority where
  | minister
  | municipality
  | intermunicipalBoard
  | section78PublicSecurityCommittee
  | bandCouncil

def section263_4PrioritiesAndGuidelinesComply (_authority : PolicePriorityIssuingAuthority)
    (forceActsUnderAuthority communicatedToForceInWriting published
      concernsParticularInvestigationOrIntervention : Bool) : Bool :=
  forceActsUnderAuthority && communicatedToForceInWriting && published &&
    !concernsParticularInvestigationOrIntervention

inductive PoliceInformationResponder where
  | forceDirector
  | forceMember

def section263_5MustRefuseCommunicationOrConfirmation (_responder : PoliceInformationResponder)
    (disclosureCouldImpactAdministrationOfJusticeAndPublicSecurity : Bool) : Bool :=
  disclosureCouldImpactAdministrationOfJusticeAndPublicSecurity

end QuebecLaw.Police
