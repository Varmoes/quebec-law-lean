namespace QuebecLaw.LandUsePlanning.Provisions001To045

/-- Section 0.1. Six objectives for the statutory planning and development regime. -/
def statutoryPlanningPurposes
    (sustainablePlanning allocatesResponsibilities decisionConsistency planningDocumentLeadership versatileMunicipalTools effectivenessMeasurement : Prop) : Prop :=
  sustainablePlanning ∧ allocatesResponsibilities ∧ decisionConsistency ∧ planningDocumentLeadership ∧ versatileMunicipalTools ∧ effectivenessMeasurement

/-- Section 1. Selected alienation definitions, including auction and taking in payment. Three nested repeals recorded. -/
def alienation
    (propertyConveyance transmissionOnDeath auctionOrExpropriationConveyance takingInPaymentTakesAllAffectedLots : Prop) : Prop :=
   (propertyConveyance ∧ ¬ transmissionOnDeath) ∨ auctionOrExpropriationConveyance ∨ takingInPaymentTakesAllAffectedLots

/-- Section 1.1. RCM deemed local municipality for unorganized territory, subject to modifications. Subparagraph 4 repealed. -/
def treatedAsLocalMunicipality
    (localMunicipality rcmActingForItsUnorganizedTerritory : Prop) : Prop :=
  localMunicipality ∨ rcmActingForItsUnorganizedTerritory

/-- Section 1.2. Consulted government policies and projects or State land-use plans. -/
def governmentPolicyDirection
    (adoptedConsultedPolicyOrGovernmentProject stateLandUsePlanUnderSection21 : Prop) : Prop :=
  adoptedConsultedPolicyOrGovernmentProject ∨ stateLandUsePlanUnderSection21

/-- Section 2. Qualified binding effect for State interventions. -/
def stateMustHonorPlanningInstrument
    (governmentMinisterOrStateMandatary planOrRelatedInterimControlBylaw plannedSection150Through157Intervention bindingToExtentProvided : Prop) : Prop :=
  governmentMinisterOrStateMandatary ∧ planOrRelatedInterimControlBylaw ∧ plannedSection150Through157Intervention ∧ bindingToExtentProvided

/-- Section 2.1. Metropolitan community responsible for its plan. -/
def metropolitanResponsibleBody
    (metropolitanCommunity : Prop) : Prop :=
  metropolitanCommunity

/-- Section 2.2. Regional county municipality responsible for RCM plan. -/
def rcmResponsibleBody
    (regionalCountyMunicipality : Prop) : Prop :=
  regionalCountyMunicipality

/-- Section 2.2.1. Non-exhaustive territorial planning purpose clause. -/
def territorialPlanningObjective
    (listedOrOtherwiseLegitimatePlanningPurpose : Prop) : Prop :=
  listedOrOtherwiseLegitimatePlanningPurpose

/-- Section 2.3. Strategic vision statement in force at all times, with shared-territory exception for RCM. -/
def strategicVisionMaintenanceCompliant
    (responsibleBody commonTerritoryOfRcmAndMetropolitanCommunity statementContinuouslyInForce : Prop) : Prop :=
   (responsibleBody ∧ ¬ commonTerritoryOfRcmAndMetropolitanCommunity) → statementContinuouslyInForce

/-- Section 2.4. References include first, replacement and amending statements. -/
def strategicVisionStatementReference
    (first replacement amendmentToStatementInForce : Prop) : Prop :=
  first ∨ replacement ∨ amendmentToStatementInForce

/-- Section 2.5. Three partner-body categories. -/
def partnerBody
    (localMunicipalityWithinResponsibleBody rcmOverlapsMetropolitanAreaForMetropolitanStatement metropolitanCommunityOverlapsRcmForRcmStatement : Prop) : Prop :=
  localMunicipalityWithinResponsibleBody ∨ rcmOverlapsMetropolitanAreaForMetropolitanStatement ∨ metropolitanCommunityOverlapsRcmForRcmStatement

/-- Section 2.6. Draft adopted and promptly distributed by secretary to Minister and partner bodies. -/
def draftStrategicVisionProcessCompliant
    (councilAdoptedDraft secretaryPromptlyNotifiedMinisterAndSentCopiesToAllPartners certifiedDraftAndResolutionCopies : Prop) : Prop :=
  councilAdoptedDraft ∧ secretaryPromptlyNotifiedMinisterAndSentCopiesToAllPartners ∧ certifiedDraftAndResolutionCopies

/-- Section 2.7. Certified partner resolution within 120 days. -/
def partnerOpinionCompliant
    (daysFromSendingDraftAndResolution : Nat) (partnerCouncilResolution certifiedCopySentToResponsibleBody : Prop) : Prop :=
  daysFromSendingDraftAndResolution ≤ 120 ∧ partnerCouncilResolution ∧ certifiedCopySentToResponsibleBody

/-- Section 2.8. At least one public meeting and council specification of required venues. -/
def draftConsultationCompliant
    (meetings : Nat) (councilIdentifiedAllRequiredMunicipalities statutoryLocationsCovered : Prop) : Prop :=
  1 ≤ meetings ∧ councilIdentifiedAllRequiredMunicipalities ∧ statutoryLocationsCovered

/-- Section 2.9. Council committee conducts meeting with designated chair. -/
def ordinaryMeetingCommitteeCompliant
    (committeeEstablishedByCouncil comprisesDesignatedCouncilMembers chairedBySeniorOfficerOrDesignee : Prop) : Prop :=
  committeeEstablishedByCouncil ∧ comprisesDesignatedCouncilMembers ∧ chairedBySeniorOfficerOrDesignee

/-- Section 2.10. Council sets meeting logistics or validly delegates to secretary. -/
def meetingLogisticsValid
    (councilSetsDateTimePlace validSecretaryDelegationAndDecision : Prop) : Prop :=
  councilSetsDateTimePlace ∨ validSecretaryDelegationAndDecision

/-- Section 2.11. Public notice, summary or distribution alternative, and consultation locations. -/
def meetingNoticeCompliant
    (daysBeforeRelevantMeeting : Nat) (publishedInCirculatingNewspaper statesDateTimePlacePurpose statesOfficeAvailability containsMainEffectsSummary separateSummaryWithRequiredNoticesDistributedToEveryAddress : Prop) : Prop :=
  15 ≤ daysBeforeRelevantMeeting ∧ publishedInCirculatingNewspaper ∧ statesDateTimePlacePurpose ∧ statesOfficeAvailability ∧ (containsMainEffectsSummary ∨ separateSummaryWithRequiredNoticesDistributedToEveryAddress)

/-- Section 2.12. Presentation of draft and opportunity for interested attendees to be heard. -/
def meetingHearingCompliant
    (committeeExplainsDraft hearsWillingPersonsAndOrganizations : Prop) : Prop :=
  committeeExplainsDraft ∧ hearsWillingPersonsAndOrganizations

/-- Section 2.13. Notice uses applicable enumerated metropolitan territory. -/
def metropolitanNoticeTerritoryCorrect
    (applicableEnumeratedTerritoryUnder214Or215 : Prop) : Prop :=
  applicableEnumeratedTerritoryUnder214Or215

/-- Section 2.14. Five Greater Montréal statutory meeting territories. -/
def montrealConsultationLocationsComplete
    (montreal longueuil laval mirabelAndNorthernArea southernArea : Prop) : Prop :=
  montreal ∧ longueuil ∧ laval ∧ mirabelAndNorthernArea ∧ southernArea

/-- Section 2.15. Five Greater Québec statutory meeting territories. -/
def quebecConsultationLocationsComplete
    (quebec levis ileOrleans coteDeBeaupre laJacquesCartier : Prop) : Prop :=
  quebec ∧ levis ∧ ileOrleans ∧ coteDeBeaupre ∧ laJacquesCartier

/-- Section 2.16. Alternative Montréal and Québec metropolitan committees. -/
def metropolitanAlternativeCommitteeAuthorized
    (montrealCommunity section50Committee quebecCommunity section41Committee : Prop) : Prop :=
   (montrealCommunity ∧ section50Committee) ∨ (quebecCommunity ∧ section41Committee)

/-- Section 2.17. RCM meetings cover whole territory by default subject to complete local scheduling or allocation. -/
def rcmConsultationConcernsWholeTerritory
    (meetingsPlannedInAllMunicipalities allocatedTerritoriesCoverAllMunicipalities : Prop) : Prop :=
  ¬ (meetingsPlannedInAllMunicipalities ∨ allocatedTerritoriesCoverAllMunicipalities)

/-- Section 2.18. At least one in RCM and qualifying municipal request routes. -/
def rcmPublicMeetingCoverageComplete
    (atLeastOneInRcm allMunicipalitiesWithRepresentativeRequestsCovered allMunicipalitiesWithTimelyCouncilRequestsCovered : Prop) : Prop :=
  atLeastOneInRcm ∧ allMunicipalitiesWithRepresentativeRequestsCovered ∧ allMunicipalitiesWithTimelyCouncilRequestsCovered

/-- Section 2.19. Additional posting in every concerned municipal office. -/
def rcmNoticePostingCompliant
    (postedInEveryConcernedMunicipalOffice withinSection211Deadline : Prop) : Prop :=
  postedInEveryConcernedMunicipalOffice ∧ withinSection211Deadline

/-- Section 2.20. Adoption after both applicable consultation events. -/
def strategicVisionAdoptionTimely
    (consultationComplete : Prop) (adoptionDay lastPartnerResponseOrDeadline lastPublicMeetingDay : Nat) : Prop :=
  consultationComplete ∧ lastPartnerResponseOrDeadline < adoptionDay ∧ lastPublicMeetingDay < adoptionDay

/-- Section 2.21. Statement effective on passage and certified final notices to statutory recipients. -/
def finalStrategicVisionNoticeCompliant
    (resolutionPassed secretaryNotifiedMinisterAndAllPartnersAsSoonAsPracticable certifiedStatementAndResolutionCopies : Prop) : Prop :=
  resolutionPassed ∧ secretaryNotifiedMinisterAndAllPartnersAsSoonAsPracticable ∧ certifiedStatementAndResolutionCopies

/-- Section 2.22. Two-thirds of votes cast, with separate Lévis and three-RCM majorities for Québec metropolitan community. -/
def metropolitanStrategicVisionVotePassed
    (totalVotes yesVotes : Nat) (isQuebecMetropolitanCommunity : Prop) (levisTotal levisYes threeRcmTotal threeRcmYes : Nat) : Prop :=
  0 < totalVotes ∧ yesVotes ≤ totalVotes ∧ 2 * totalVotes ≤ 3 * yesVotes ∧ (isQuebecMetropolitanCommunity → levisYes ≤ levisTotal ∧ threeRcmYes ≤ threeRcmTotal ∧ levisTotal < 2 * levisYes ∧ threeRcmTotal < 2 * threeRcmYes)

/-- Section 2.23. Continuous duty to maintain metropolitan land-use and development plan. -/
def metropolitanPlanMaintenanceCompliant
    (metropolitanCommunity maintainsPlanForTerritoryAtAllTimes : Prop) : Prop :=
  metropolitanCommunity → maintainsPlanForTerritoryAtAllTimes

/-- Section 2.24. Required metropolitan plan subjects with optional statutory delimitation powers. -/
def metropolitanPlanContentsCompliant
    (directionsObjectivesTargetsAndCriteria setForCompetitivenessAttractivenessAndSustainability addressesAllRequiredTopics : Prop) : Prop :=
  directionsObjectivesTargetsAndCriteria ∧ setForCompetitivenessAttractivenessAndSustainability ∧ addressesAllRequiredTopics

/-- Section 2.25. Plan can require specified elements in qualifying RCM complementary documents. -/
def metropolitanComplementaryRequirementAllowed
    (aimsToSupportPlanDirectionsObjectivesTargetsOrCriteria rcmPlanOperatesInMetropolitanTerritory specifiedComplementaryElement : Prop) : Prop :=
  aimsToSupportPlanDirectionsObjectivesTargetsOrCriteria ∧ rcmPlanOperatesInMetropolitanTerritory ∧ specifiedComplementaryElement

/-- Section 2.26. Implementation and monitoring tools with biennial council report and ministerial transmission. -/
def metropolitanPlanFollowUpCompliant
    (necessaryToolsAcquired biennialReportAdoptedByCouncil secretarySentCopyToMinister : Prop) : Prop :=
  necessaryToolsAcquired ∧ biennialReportAdoptedByCouncil ∧ secretarySentCopyToMinister

/-- Section 3. RCM plan continuously in force across whole territory. -/
def rcmPlanMaintenanceCompliant
    (regionalCountyMunicipality wholeTerritoryPlanContinuouslyInForce : Prop) : Prop :=
  regionalCountyMunicipality → wholeTerritoryPlanContinuouslyInForce

/-- Section 5. Required RCM content, agricultural-zone priority and complementary planning relationships. -/
def rcmPlanContentCompliant
    (sustainablePlanningAimsObjectivesTargetsAndImplementationMeasures allElevenRequiredTopics interrelatednessWithRequiredPlanningDocuments agriculturalZone agriculturalPriorityAndHarmoniousCoexistenceStandards : Prop) : Prop :=
  sustainablePlanningAimsObjectivesTargetsAndImplementationMeasures ∧ allElevenRequiredTopics ∧ interrelatednessWithRequiredPlanningDocuments ∧ (agriculturalZone → agriculturalPriorityAndHarmoniousCoexistenceStandards)

/-- Section 6. Required complementary document and rules for designated lake or watercourse. -/
def rcmComplementaryDocumentCompliant
    (definesApplicableBylawRulesCriteriaOrObligations ensuresRequiredBylawAtLeastAsRestrictive designatedRecreationalWaterbody requiresSpecifiedAccessBylawProvisions : Prop) : Prop :=
  definesApplicableBylawRulesCriteriaOrObligations ∧ ensuresRequiredBylawAtLeastAsRestrictive ∧ (designatedRecreationalWaterbody → requiresSpecifiedAccessBylawProvisions)

/-- Section 7. Supporting cost, implementation and consultation documents. -/
def rcmPlanSupportingDocumentsCompliant
    (intermunicipalCostEstimates actionPlanStepsActorsAndCoordination consultationMethodsAndConclusionsWithReasons : Prop) : Prop :=
  intermunicipalCostEstimates ∧ actionPlanStepsActorsAndCoordination ∧ consultationMethodsAndConclusionsWithReasons

/-- Section 8. Objectives include expressly stated aims and implied plan principles. -/
def rcmPlanObjective
    (explicitAim principleImpliedByComponentsTogether : Prop) : Prop :=
  explicitAim ∨ principleImpliedByComponentsTogether

/-- Section 9. Four-year regional reporting, status, implementation progress and measures for missed targets. -/
def regionalReportContentCompliant
    (yearsInCycle : Nat) (statusReport achievementAndImplementationReport meansToReachMissedTargets includesOtherPrescribedInformation : Prop) : Prop :=
  yearsInCycle = 4 ∧ statusReport ∧ achievementAndImplementationReport ∧ meansToReachMissedTargets ∧ includesOtherPrescribedInformation

/-- Section 10. RCM can request necessary regional-report documents from local municipalities. -/
def rcmReportInformationRequestAllowed
    (municipalityWithinRcm rcmConsidersInformationNecessaryForRegionalReport : Prop) : Prop :=
  municipalityWithinRcm ∧ rcmConsidersInformationNecessaryForRegionalReport

/-- Section 11. Regional report to Minister within six months and online publication. -/
def regionalReportTransmissionCompliant
    (monthsAfterPeriod : Nat) (sentToMinister publishedOnRcmWebsite : Prop) : Prop :=
  monthsAfterPeriod ≤ 6 ∧ sentToMinister ∧ publishedOnRcmWebsite

/-- Section 1.1. The ordinary planning-program requirement does not apply to the RCM acting locally. -/
def unorganizedTerritoryProgramException (rcmActingAsLocalMunicipalityForUnorganizedTerritory
    provisionDoesNotSpecificallyAddressUnorganizedTerritory : Prop) : Prop :=
  rcmActingAsLocalMunicipalityForUnorganizedTerritory ∧
    provisionDoesNotSpecificallyAddressUnorganizedTerritory

def oneDocumentTransmissionSuffices (rcmActingLocally sentOneCopyByMoreDemandingApplicableProcedure :
    Prop) : Prop :=
  rcmActingLocally ∧ sentOneCopyByMoreDemandingApplicableProcedure

def unorganizedTerritoryBylawApprovalDeemed (rcmActingLocally bylawPassed : Prop) : Prop :=
  rcmActingLocally ∧ bylawPassed

/-- Section 1.2. Adopted policy directions are published in the Gazette. -/
def adoptedPolicyPublicationCompliant (adoptedUnderParagraphOne gazettePublished : Prop) : Prop :=
  adoptedUnderParagraphOne → gazettePublished

/-- Section 2. State actors may proceed without the interim-control permit or certificate. -/
def interimControlPermitExemption (governmentMinisterOrStateMandatary
    permitOrCertificateRequiredUnderInterimControlBylaw : Prop) : Prop :=
  governmentMinisterOrStateMandatary ∧ permitOrCertificateRequiredUnderInterimControlBylaw

def publicHealthInstitutionDeemedStateMandatary (publicInstitutionUnderGovernanceAct : Prop) :
    Prop :=
  publicInstitutionUnderGovernanceAct

/-- Section 2.1. Deemed Québec metropolitan territory includes the stated unorganized areas. -/
def quebecMetropolitanTerritoryExtended (unorganizedTerritoryInLaJacquesCartierOrCoteDeBeaupre :
    Prop) : Prop :=
  unorganizedTerritoryInLaJacquesCartierOrCoteDeBeaupre

/-- Section 2.3. The RCM considers the relevant metropolitan vision when setting its own. -/
def rcmStrategicVisionConsiderationCompliant (rcmOverlapsMetropolitanCommunity
    metropolitanVisionConsidered : Prop) : Prop :=
  rcmOverlapsMetropolitanCommunity → metropolitanVisionConsidered

/-- Section 2.11. One notice is permitted when all meetings concern the entire territory. -/
def singleNoticeAvailable (allMeetingsConcernWholeTerritory : Prop)
    (daysBeforeFirstMeeting : Nat) : Prop :=
  allMeetingsConcernWholeTerritory ∧ 15 ≤ daysBeforeFirstMeeting

/-- Section 2.18. Council request and certified resolution both fit the same twenty-day period. -/
def municipalityCouncilMeetingRequestTimely (requestDaysAfterSendingDraft
    copyDaysAfterSendingDraft : Nat) (certifiedResolutionSent : Prop) : Prop :=
  requestDaysAfterSendingDraft ≤ 20 ∧ copyDaysAfterSendingDraft ≤ 20 ∧ certifiedResolutionSent

def municipalMeetingPlaceDeemedLocal (municipalCouncilRegularlySitsInOtherMunicipality
    otherMunicipalityIsMeetingPlace : Prop) : Prop :=
  municipalCouncilRegularlySitsInOtherMunicipality ∧ otherMunicipalityIsMeetingPlace

inductive MetropolitanPlanTopic where
  | landTransportation | environmentAndLandscapes | integratedLandUseTransport
  | minimumDensity | agriculture | optimalUrbanization | waterProtectionAndManagement
  | crossRcmSafetyHealthWelfareConstraints | facilitiesOfMetropolitanInterest

/-- Section 2.24. Each topic must be addressed. -/
def metropolitanPlanTopicsComplete (addressed : MetropolitanPlanTopic → Prop) : Prop :=
  ∀ topic, addressed topic

def metropolitanPerimeterPowerAvailable (supportsOptimalUrbanizationObjective : Prop) : Prop :=
  supportsOptimalUrbanizationObjective

inductive RcmPlanTopic where
  | territoryOrganization | generalLandUse | urbanPerimetersAndDensity
  | priorityConsolidation | transportIntegration | housing
  | majorProjects | waterProtectionAndManagement | heritageAndEcology | publicWaterAccess
  | landOccupationConstraints

/-- Section 5. Required plan coverage and optional mining-incompatible designation. -/
def rcmPlanTopicsComplete (addressed : RcmPlanTopic → Prop) : Prop :=
  ∀ topic, addressed topic

def rcmMayDelimitMiningIncompatibleArea (stateDomainLand outsideUrbanizationPerimeter
    miningActCriteriaMet : Prop) : Prop :=
  stateDomainLand ∧ outsideUrbanizationPerimeter ∧ miningActCriteriaMet

end QuebecLaw.LandUsePlanning.Provisions001To045
