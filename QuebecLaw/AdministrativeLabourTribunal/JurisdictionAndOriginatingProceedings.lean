namespace QuebecLaw.AdministrativeLabourTribunal

def section1TribunalName : String := "Tribunal administratif du travail"

def section1ExclusiveJurisdiction (matterUnderSections5Through8_1 contraryLaw : Bool) : Bool :=
  matterUnderSections5Through8_1 && !contraryLaw

def section1LabourCodeAdministrationDuty : Bool := true

def section1AssignedFunctionApplies (assignedByLabourCodeOrAnotherAct : Bool) : Bool :=
  assignedByLabourCodeOrAnotherAct

inductive TribunalMatterKind where
  | request
  | application
  | petition
  | complaint
  | contestation
  | motion
  | otherProceeding

def section1IncludedMatter (_kind : TribunalMatterKind)
    (withinTribunalJurisdiction contextIndicatesOtherwise : Bool) : Bool :=
  withinTribunalJurisdiction && !contextIndicatesOtherwise

def section2MemberStatus
    (governmentAppointed afterLabourAdvisoryCommitteeConsultation staffChargedToDecideForTribunal :
      Bool) : Bool :=
  (governmentAppointed && afterLabourAdvisoryCommitteeConsultation) || staffChargedToDecideForTribunal

def section3OfficeArrangementComplies
    (headOfficeWithinVilleDeQuebec locationDeterminedByGovernment gazetteAddressAndChangesPublished
      hasMontrealOffice : Bool) : Bool :=
  headOfficeWithinVilleDeQuebec && locationDeterminedByGovernment &&
    gazetteAddressAndChangesPublished && hasMontrealOffice

def section3AdditionalRegionalOfficePermitted (volumeWarrants : Bool) : Bool :=
  volumeWarrants

inductive TribunalDivision where
  | labourRelations
  | occupationalHealthAndSafety
  | essentialServicesAndPopulationWellBeing
  | constructionAndOccupationalQualification
  | publicService
  deriving DecidableEq

def section4Divisions : List TribunalDivision :=
  [.labourRelations, .occupationalHealthAndSafety, .essentialServicesAndPopulationWellBeing,
    .constructionAndOccupationalQualification, .publicService]

def section5LabourRelationsDivisionCovers
    (labourCodeOrScheduleIProvision labourCodeChapterV_1OrIX : Bool) : Bool :=
  labourCodeOrScheduleIProvision && !labourCodeChapterV_1OrIX

inductive OccupationalHealthAndSafetyProvision where
  | industrialAccidents359
  | industrialAccidents359_1
  | industrialAccidents360
  | industrialAccidents450
  | industrialAccidents451
  | occupationalHealth37_3
  | occupationalHealth48_0_6
  | occupationalHealth193
  | other
  deriving DecidableEq

def section6OccupationalHealthAndSafetyDivisionCovers
    (provision : OccupationalHealthAndSafetyProvision) : Bool :=
  decide (provision ≠ .other)

inductive EssentialServicesProvision where
  | labourCodeChapterV_1
  | labourCodeChapterV_1_1
  | revenuQuebecAgency50
  | familyTypeAndIntermediateResourcesRepresentation53
  | other
  deriving DecidableEq

def section7EssentialServicesDivisionCovers (provision : EssentialServicesProvision) : Bool :=
  decide (provision ≠ .other)

inductive ConstructionQualificationProvision where
  | building11_1 | building159_17 | building164_1
  | workforceVocationalTraining41_1 | stationaryEnginemen9_3
  | constructionLabour7_7Paragraph1 | constructionLabour21 | constructionLabour27Paragraph3
  | constructionLabour42_3Paragraph1 | constructionLabour58_1
  | constructionLabour61_4Paragraph1 | constructionLabour65Paragraph1
  | constructionLabour74Paragraph2 | constructionLabour75Paragraph2
  | constructionLabour80_1Paragraph1 | constructionLabour80_2Paragraph1 | constructionLabour80_3
  | constructionLabour93Paragraph2 | constructionLabour93Paragraph3 | constructionLabour105
  | regulationUnderConstructionLabour123Paragraph1Subparagraph8_7
  | occupationalHealth176_0_0_3 | occupationalHealth176_0_0_4
  | other
  deriving DecidableEq

def section8ConstructionDivisionCovers (provision : ConstructionQualificationProvision) : Bool :=
  decide (provision ≠ .other)

inductive PublicServiceDivisionProvision where
  | publicService33
  | regulationUnderPublicService127
  | directorOfCriminalAndPenalProsecutions31_1
  | labourStandards81_20_1
  | prosecutorsRemunerationAndCollectiveBargaining16
  | other
  deriving DecidableEq

def section8_1PublicServiceDivisionCovers (provision : PublicServiceDivisionProvision) : Bool :=
  decide (provision ≠ .other)

def section8_2PublicServiceInquiryFunctionApplies (assignedUnderPublicServiceAct125_1 : Bool) : Bool :=
  assignedUnderPublicServiceAct125_1

def section8_3RecordsOfficeManagesGrievance
    (unionizedPublicServant grievanceSetDownForArbitration : Bool) : Bool :=
  unionizedPublicServant && grievanceSetDownForArbitration

def section8_3RecordsManagementComplies (followsApplicableGovernmentCollectiveAgreement : Bool) :
    Bool :=
  followsApplicableGovernmentCollectiveAgreement

def section9MayDecideLawOrFact (necessaryToExerciseJurisdiction : Bool) : Bool :=
  necessaryToExerciseJurisdiction

def section9SummaryRejectionOrConditionsPermitted (tribunalConsidersMatterAbusiveOrDilatory : Bool) :
    Bool :=
  tribunalConsidersMatterAbusiveOrDilatory

inductive LabourComplaintSource where
  | labourCodeSection16
  | otherLabourCode
  | labourStandardsSection123Or123_1
  | otherLabourStandards
  | other
  deriving DecidableEq

def section9MayDeclineMeritsForArbitration
    (source : LabourComplaintSource) (tribunalConsidersArbitrationCanResolveComplaint : Bool) :
    Bool :=
  tribunalConsidersArbitrationCanResolveComplaint &&
    decide (source = .otherLabourCode ∨ source = .otherLabourStandards)

def section9PriorAuthorizationRestrictionPermitted (partyConductVexatiousOrQuarrelsome : Bool) :
    Bool :=
  partyConductVexatiousOrQuarrelsome

def section9FilingPermittedUnderRestriction
    (restrictionInForce priorAuthorizationFromPresidentOrDesignee compliedWithConditions : Bool) :
    Bool :=
  !restrictionInForce || (priorAuthorizationFromPresidentOrDesignee && compliedWithConditions)

def section9SafeguardingOrderPermitted (considersOrderAppropriateToSafeguardPartyRights : Bool) :
    Bool :=
  considersOrderAppropriateToSafeguardPartyRights

inductive TribunalReviewDisposition where
  | confirm
  | vary
  | quash
  | renderDecisionOrOrderThatShouldHaveBeenMade

def section9ReviewDispositionPermitted (decisionOrOrderContested : Bool)
    (disposition : TribunalReviewDisposition) (replacementAppropriate : Bool) : Bool :=
  decisionOrOrderContested &&
    match disposition with
    | .renderDecisionOrOrderThatShouldHaveBeenMade => replacementAppropriate
    | _ => true

def section9DecisionPermitted (tribunalConsidersDecisionAppropriate : Bool) : Bool :=
  tribunalConsidersDecisionAppropriate

def section9RatificationPermitted (agreementCompliesWithLaw : Bool) : Bool :=
  agreementCompliesWithLaw

def section9NameOmissionPermitted
    (tribunalConsidersInformationConfidential disclosureCouldPrejudicePersonsConcerned : Bool) :
    Bool :=
  tribunalConsidersInformationConfidential && disclosureCouldPrejudicePersonsConcerned

def section10InquiryCommissionPowersAndImmunity
    (tribunal tribunalMember investigatorAppointedUnder88_1 : Bool) : Bool :=
  tribunal || tribunalMember || investigatorAppointedUnder88_1

def section10ImprisonmentPower : Bool := false

inductive OriginatingPleadingWorkerLocation where
  | workerDomiciledInQuebec
  | workerDomiciledOutsideQuebec
  | noWorkerParty

def section11FilingVenueComplies (workerLocation : OriginatingPleadingWorkerLocation)
    (filedWithTribunalOffice servesWorkersDomicileRegion servesEmployerEstablishmentRegion :
      Bool) : Bool :=
  filedWithTribunalOffice &&
    match workerLocation with
    | .workerDomiciledInQuebec => servesWorkersDomicileRegion
    | _ => servesEmployerEstablishmentRegion

def section11WritingIncludedAsPleading
    (makesApplicationOrSupportsContentions contextIndicatesOtherwise : Bool) : Bool :=
  makesApplicationOrSupportsContentions && !contextIndicatesOtherwise

def section12OriginatingPleadingComplies
    (statesConclusions statesSupportingGrounds containsInformationRequiredByRules : Bool) : Bool :=
  statesConclusions && statesSupportingGrounds && containsInformationRequiredByRules

def section13TribunalDeliveryComplies
    (occupationalHealthAndSafetyOriginatingPleading copyToOtherParties copyToCommission : Bool) :
    Bool :=
  !occupationalHealthAndSafetyOriginatingPleading || (copyToOtherParties && copyToCommission)

def section13CommissionRecordDeliveryComplies (daysAfterPleadingCopyReceived : Nat)
    (recordCopySentToTribunalAndEachParty : Bool) : Bool :=
  decide (daysAfterPleadingCopyReceived ≤ 20) && recordCopySentToTribunalAndEachParty

def section13TribunalMayAccessRecord (commissionRecordConcernsOccupationalHealthAndSafetyMatter :
    Bool) : Bool :=
  commissionRecordConcernsOccupationalHealthAndSafetyMatter

def section13CommissionInterventionConfersPartyStatus
    (occupationalHealthAndSafetyMatter byEndOfProofAndHearing noticeToTribunalAndEveryParty : Bool) :
    Bool :=
  occupationalHealthAndSafetyMatter && byEndOfProofAndHearing && noticeToTribunalAndEveryParty

def section13_1RecordRestricted
    (occupationalHealthAndSafetyRecord containsPhysicalOrMentalHealthInformation
      containsInformationTribunalConsidersConfidential disclosureWouldBePrejudicial : Bool) : Bool :=
  occupationalHealthAndSafetyRecord && (containsPhysicalOrMentalHealthInformation ||
    (containsInformationTribunalConsidersConfidential && disclosureWouldBePrejudicial))

def section13_1AccessRestrictionSatisfied (restrictedRecord tribunalAuthorizedPerson : Bool) :
    Bool :=
  !restrictedRecord || tribunalAuthorizedPerson

def section13_1ConfidentialityAndDestructionComply
    (hadAccessToRestrictedRecord preservedConfidentiality copyOrExtractNoLongerUseful
      destroyedCopyOrExtractAsSoonAsNoLongerUseful : Bool) : Bool :=
  !hadAccessToRestrictedRecord ||
    (preservedConfidentiality &&
      (!copyOrExtractNoLongerUseful || destroyedCopyOrExtractAsSoonAsNoLongerUseful))

def section14DefectNeedNotPreventAcceptance (formDefectOrIrregularity : Bool) : Bool :=
  formDefectOrIrregularity

def section15ExtensionOrReliefPermitted
    (provedPersonCouldNotReasonablyActInTime tribunalConsidersNoOtherPartySeriouslyHarmed : Bool) :
    Bool :=
  provedPersonCouldNotReasonablyActInTime && tribunalConsidersNoOtherPartySeriouslyHarmed

def section16AdaptedCivilProcedureNoticeRulesApply (matterBeforeTribunal : Bool) : Bool :=
  matterBeforeTribunal

def section17NotificationComplies (followsTribunalRules : Bool) : Bool :=
  followsTribunalRules

def section18StayForCommissionActionPermitted
    (occupationalHealthAndSafetyMatter commissionFailedToRuleOnRequiredIssues hearingDateSet :
      Bool) : Bool :=
  occupationalHealthAndSafetyMatter && commissionFailedToRuleOnRequiredIssues && !hearingDateSet

def section18TribunalHearsAsOriginalDecisionContestation
    (tribunalStayExpired matterMaintained : Bool) : Bool :=
  tribunalStayExpired && matterMaintained

end QuebecLaw.AdministrativeLabourTribunal
