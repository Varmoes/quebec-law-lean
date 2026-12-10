namespace QuebecLaw.SustainableForestDevelopment.Provisions001To069

/-- Sections 1–2. Selected statutory purposes and sustainable development contributions. -/
def forestRegimePurpose (sustainableDevelopment integratedRegionalManagement : Prop) : Prop :=
  sustainableDevelopment ∧ integratedRegionalManagement

def selectedSustainabilityContributions (biodiversity productiveEcosystems soilAndWater : Prop) :
    Prop :=
  biodiversity ∧ productiveEcosystems ∧ soilAndWater

/-- Sections 3–5. Forest scope, a statutory classification and designated awareness month. -/
def forestWithinAct (stateForest privateForest qualifyingIndigenousCorporationForest : Prop) :
    Prop :=
  stateForest ∨ privateForest ∨ qualifyingIndigenousCorporationForest

def infrastructureActivityWithinDefinition (activityRelatesToListedInfrastructureWork : Prop) :
    Prop :=
  activityRelatesToListedInfrastructureWork

def treeAndForestMonth : Nat := 5

/-- Sections 6–8. Indigenous interests, consultation and community agreement authority. -/
def mustConsiderCommunityInterests (communityPresentOnForestLands : Prop) : Prop :=
  communityPresentOnForestLands

def indigenousForestConsultationComplies (specificallyConsulted consideredInterestsValuesAndNeeds
    accommodationNeeded accommodated collaborativeSpecificProcedure : Prop) : Prop :=
  specificallyConsulted ∧ consideredInterestsValuesAndNeeds ∧
    (accommodationNeeded → accommodated) ∧ collaborativeSpecificProcedure

def communityAgreementMayBeMade (representedByBandCouncil supportsSustainableForestDevelopment
    enablesMembersToConductAndFollowUpActivities : Prop) : Prop :=
  representedByBandCouncil ∧ supportsSustainableForestDevelopment ∧
    enablesMembersToConductAndFollowUpActivities

/-- Section 8.1. Exemption requires both irreconcilability and adherence to the agreement. -/
def creeAgreementExempts (agreementApplies irreconcilableProvision abidesByAgreement : Prop) :
    Prop :=
  agreementApplies ∧ irreconcilableProvision ∧ abidesByAgreement

def creeDraftRegulationConsultationComplies (submittedForOpinionToCreesAndBoard : Prop)
    (daysBeforeMade : Nat) : Prop :=
  submittedForOpinionToCreesAndBoard ∧ 45 ≤ daysBeforeMade

/-- Sections 9–12. Consultation policy and strategy. -/
def consultationPolicyPublicationComplies (consultedIndigenousCommunities consultedGeneralPublic
    madePublic : Prop) : Prop :=
  consultedIndigenousCommunities ∧ consultedGeneralPublic ∧ madePublic

def consultationPolicyContentsComply (objects adaptedProcess indigenousProcedure : Prop) : Prop :=
  objects ∧ adaptedProcess ∧ indigenousProcedure

def forestStrategyPreparationComplies (collaborationWithNamedAndConcernedAuthorities
    strategyMadePublic : Prop) : Prop :=
  collaborationWithNamedAndConcernedAuthorities ∧ strategyMadePublic

def forestStrategyContentsComply (approachDirectionsAndObjectives implementationMeans : Prop) :
    Prop :=
  approachDirectionsAndObjectives ∧ implementationMeans

/-- Sections 13–17. State forest units, classifications and boundary changes. -/
def localForestDivisionAvailable (stateForest dividedByMinister : Prop) : Prop :=
  stateForest ∧ dividedByMinister

inductive SpecialForestClassification where
  | experimental | teachingResearch | station | biologicalRefuge | exceptionalEcosystem
  | wetlandOfInterest
  deriving DecidableEq

def specialClassificationRoutes : List SpecialForestClassification :=
  [.experimental, .teachingResearch, .station, .biologicalRefuge, .exceptionalEcosystem,
    .wetlandOfInterest]

def stateForestsMustBeDividedIntoUnits (stateForest southOfMinisterialBoundary : Prop) : Prop :=
  stateForest ∧ southOfMinisterialBoundary

def operationsInDevelopmentUnitComply (allowableCutCalculated operationsPlannedAndPerformed
    consistentWithSustainableObjectives : Prop) : Prop :=
  allowableCutCalculated ∧ operationsPlannedAndPerformed ∧ consistentWithSustainableObjectives

def unitBoundaryChangesComply (exceptional regionsFeaturesAndUsesConsidered changesAndDatesPublic
    newBoundariesOnOnlineMaps : Prop) : Prop :=
  exceptional ∧ regionsFeaturesAndUsesConsidered ∧ changesAndDatesPublic ∧ newBoundariesOnOnlineMaps

/-- Sections 18–21. Permitted purpose and management conditions in specialized forests. -/
def experimentalActivityPurposeEligible (relatedToResearchOrExperimentation : Prop) : Prop :=
  relatedToResearchOrExperimentation

def experimentalAuthorizationComplies (purposeEligible ministerAuthorized conditionsMet
    departsFromRegulatoryStandards ministerFindsResearchOrExperimentalJustification : Prop) :
    Prop :=
  purposeEligible ∧ ministerAuthorized ∧ conditionsMet ∧
    (departsFromRegulatoryStandards → ministerFindsResearchOrExperimentalJustification)

def teachingForestActivityPurposeEligible (teachingAndResearchPurpose : Prop) : Prop :=
  teachingAndResearchPurpose

def teachingForestManagementComplies (eligibleNonprofit agreementConditionsMet
    departureFromStandards departureJustifiedForResearch harvestUsableByProcessingPlant
    destinationApproved : Prop) : Prop :=
  eligibleNonprofit ∧ agreementConditionsMet ∧
    (departureFromStandards → departureJustifiedForResearch) ∧
    (harvestUsableByProcessingPlant → destinationApproved)

/-- Sections 22–26. Forest station establishment, mandate and applicable rules. -/
def forestStationMayBeEstablished (governmentAuthorized ministerEstablishingForStatutoryPurpose :
    Prop) : Prop :=
  governmentAuthorized ∧ ministerEstablishingForStatutoryPurpose

def stationActivityComplies (compatibleWithMission : Prop) : Prop := compatibleWithMission

def stationMandataryMayProceed (legalPerson authorizedMandate submittedPlanForApprovalBeforeWork :
    Prop) : Prop :=
  legalPerson ∧ authorizedMandate ∧ submittedPlanForApprovalBeforeWork

def mandataryTimberSaleAllowed (ministerPermits timberFromAuthorizedMandatedActivities : Prop) :
    Prop :=
  ministerPermits ∧ timberFromAuthorizedMandatedActivities

def specializedForestRulesApplyAtStation (experimentationTeachingResearchOrRelatedActivity :
    Prop) : Prop :=
  experimentationTeachingResearchOrRelatedActivity

/-- Sections 27–30 and 35.3–35.5. Refuge and wetland protections share similar safeguards. -/
def biologicalRefugeDesignationAvailable (stateForest representativeMatureOrOvermatureForest
    biodiversityMaintenancePurpose : Prop) : Prop :=
  stateForest ∧ representativeMatureOrOvermatureForest ∧ biodiversityMaintenancePurpose

def protectedForestBoundaryChangeAvailable (correctsError orProtectionFeaturesGone
    listedInProtectedAreasRegister keeperApprovalObtained : Prop) : Prop :=
  (correctsError ∨ orProtectionFeaturesGone) ∧
    (listedInProtectedAreasRegister → keeperApprovalObtained)

def protectedForestRevocationAvailable (protectionFeaturesGone listedInProtectedAreasRegister
    keeperApprovalObtained : Prop) : Prop :=
  protectionFeaturesGone ∧ (listedInProtectedAreasRegister → keeperApprovalObtained)

def protectedForestListComplies (current publishedOnline identifierAndUnit coordinatesAndArea
    onlineBoundaryMaps : Prop) : Prop :=
  current ∧ publishedOnline ∧ identifierAndUnit ∧ coordinatesAndArea ∧ onlineBoundaryMaps

def protectedForestAuthorizationAvailable (expedient unlikelyAdverseImpact
    listedInProtectedAreasRegister keeperConsultedForOpinion : Prop) : Prop :=
  expedient ∧ unlikelyAdverseImpact ∧
    (listedInProtectedAreasRegister → keeperConsultedForOpinion)

/-- Sections 31–35. Classification and activity restrictions for exceptional ecosystems. -/
def exceptionalClassificationAvailable (specialConservationInterest agreedBoundaries : Prop) :
    Prop :=
  specialConservationInterest ∧ agreedBoundaries

def protectedAreaNoticeComplies (gazettePublication websitePublication perimeterOnStateLandPlan :
    Prop) : Prop :=
  gazettePublication ∧ websitePublication ∧ perimeterOnStateLandPlan

def exceptionalDeclassificationAvailable (classificationGroundsNoLongerExist
    applicableConditionsMet : Prop) : Prop :=
  classificationGroundsNoLongerExist ∧ applicableConditionsMet

def exceptionalActivityAuthorizationAvailable (environmentMinisterConsulted expedient
    unlikelyAdverseBiodiversityImpact : Prop) : Prop :=
  environmentMinisterConsulted ∧ expedient ∧ unlikelyAdverseBiodiversityImpact

def exceptionalEcosystemCessationOrderAvailable (coveredStatutoryRight inExceptionalEcosystem
    ministerBelievesPossibleAdverseBiodiversityImpact : Prop) : Prop :=
  coveredStatutoryRight ∧ inExceptionalEcosystem ∧ ministerBelievesPossibleAdverseBiodiversityImpact

/-- Sections 35.1–35.2. Wetland designation and publication. -/
def wetlandOfInterestDesignationAvailable (wetForest highEcologicalValue importantForBiodiversity
    boundaryApprovalFromRegisterKeeper : Prop) : Prop :=
  wetForest ∧ (highEcologicalValue ∨ importantForBiodiversity) ∧ boundaryApprovalFromRegisterKeeper

/-- Sections 36–39. Areas of potential, standards and salmon river authorization. -/
def highPotentialCriteriaDutyComplies (ministerSetsIdentificationCriteria : Prop) : Prop :=
  ministerSetsIdentificationCriteria

def highPotentialMapDistributionComplies (sentToConcernedIndigenousCommunities
    responsibleBodiesApplicable sentToResponsibleBodies : Prop) : Prop :=
  sentToConcernedIndigenousCommunities ∧ (responsibleBodiesApplicable → sentToResponsibleBodies)

def forestStandardsRegulationWithinScope (stateForest forestDevelopmentActivity : Prop) : Prop :=
  stateForest ∧ forestDevelopmentActivity

def salmonRiverActivityProhibited (forestDevelopmentActivity prescribedSalmonRiverRiparianZone
    priorMinisterialAuthorization : Prop) : Prop :=
  forestDevelopmentActivity ∧ prescribedSalmonRiverRiparianZone ∧ ¬ priorMinisterialAuthorization

/-- Section 40. Inadequate standards and equivalent or better substitutions are separate routes. -/
def alternativeStandardsMayBeImposed (subjectToDevelopmentPlan inadequateExistingProtection :
    Prop) : Prop :=
  subjectToDevelopmentPlan ∧ inadequateExistingProtection

def departureMayBeAuthorized (subjectToDevelopmentPlan equivalentOrSuperiorProtectionShown :
    Prop) : Prop :=
  subjectToDevelopmentPlan ∧ equivalentOrSuperiorProtectionShown

/-- Sections 41–44. Multipurpose roads. -/
def roadWorkNeedsMinisterAuthorization (coveredMultipurposeRoadWork
    otherwiseAuthorizedByPermitContractOrAgreement : Prop) : Prop :=
  coveredMultipurposeRoadWork ∧ ¬ otherwiseAuthorizedByPermitContractOrAgreement

def multipurposeRoadUsePermitted (safetyAndIntegrityStandardsMet accessProhibited
    applicableRestrictionConditionsMet : Prop) : Prop :=
  safetyAndIntegrityStandardsMet ∧ ¬ accessProhibited ∧ applicableRestrictionConditionsMet

def roadDamageClaimBarred (byRoadUser basedOnListedRoadWorkDefect : Prop) : Prop :=
  byRoadUser ∧ basedOnListedRoadWorkDefect

def roadRegulationMaySpecifyOffenceAndFine (violationDefinedAsOffence
    fineSelectedFromStatutoryAlternatives : Prop) : Prop :=
  violationDefinedAsOffence ∧ fineSelectedFromStatutoryAlternatives

/-- Sections 45–48. Appointment of the chief forester and allowable cuts. -/
def chiefForesterAppointmentComplies (appointedByGovernment renewal
    selectedFromCommitteeApprovedCandidates : Prop) (approvals committeeSize termYears : Nat) :
    Prop :=
  appointedByGovernment ∧ termYears ≤ 5 ∧
    (¬ renewal → selectedFromCommitteeApprovedCandidates ∧ 3 ≤ approvals ∧ committeeSize = 3)

def allowableCutPeriodicReviewComplies (elapsedYears : Nat) (reviewed updatedIfNecessary : Prop) :
    Prop :=
  elapsedYears ≤ 5 ∧ reviewed ∧ updatedIfNecessary

def unharvestedVolumeEligible (notActuallyHarvestedDuringRelevantPeriod
    treatedAsHarvestedForCutCalculationOnly noEffectOnAreaAllowableCut
    noNegativeImpactOnDevelopmentObjectives : Prop) : Prop :=
  notActuallyHarvestedDuringRelevantPeriod ∧ treatedAsHarvestedForCutCalculationOnly ∧
    noEffectOnAreaAllowableCut ∧ noNegativeImpactOnDevelopmentObjectives

def chiefForesterAdvicePublicDuty (isChiefForesterAdvisoryOpinion : Prop) : Prop :=
  isChiefForesterAdvisoryOpinion

inductive AllowableCutRegime where
  | beforeApril2018 | fromApril2018
  deriving DecidableEq

def allowableCutRegime (yyyymmdd : Nat) : AllowableCutRegime :=
  if yyyymmdd < 20180401 then .beforeApril2018 else .fromApril2018

/-- Sections 49–53. Information, investigation, reporting and planning oversight. -/
def publicBodyMustProvideInformation (coveredPublicBody requestedByChiefForester
    necessaryForFunctions : Prop) : Prop :=
  coveredPublicBody ∧ requestedByChiefForester ∧ necessaryForFunctions

def chiefForesterInvestigationAvailable (chiefForesterConsidersNecessaryForFunctions : Prop) :
    Prop :=
  chiefForesterConsidersNecessaryForFunctions

def chiefForesterReportingComplies (sentToMinister attachedToAnnualManagementReport : Prop)
    (monthsAfterFiscalPeriod : Nat) : Prop :=
  sentToMinister ∧ attachedToAnnualManagementReport ∧ monthsAfterFiscalPeriod ≤ 3

def ministerResponsibleForForestManagement (stateDomainForest : Prop) : Prop := stateDomainForest

def developmentUnitPlanningComplies (developmentUnit regionalAndLocalConsultation
    appropriateForestPlansPrepared : Prop) : Prop :=
  developmentUnit → regionalAndLocalConsultation ∧ appropriateForestPlansPrepared

/-- Sections 54–58. Plans, panels and consultation. -/
def tacticalAndOperationalPlanDutiesComply (bothPreparedForUnit collaboratedWithLocalPanel
    tacticalRequiredContents operationalRequiredContents : Prop) (tacticalPeriodYears : Nat) :
    Prop :=
  bothPreparedForUnit ∧ collaboratedWithLocalPanel ∧ tacticalRequiredContents ∧
    operationalRequiredContents ∧ tacticalPeriodYears = 5

def panelInvitationsAndReportingComply (listedParticipantsInvited ministerResponsible
    participantListSentToMinister : Prop) : Prop :=
  listedParticipantsInvited ∧ (¬ ministerResponsible → participantListSentToMinister)

def panelMayBeEntrustedToMunicipalities (ministerResponsible regionalCountyMunicipalities
    municipalPowersActAgreement : Prop) : Prop :=
  ministerResponsible ∧ regionalCountyMunicipalities ∧ municipalPowersActAgreement

def operationalPlanParticipationRequired (isPanelParticipant requestedAndDemonstratedSpecificInterest
    qualifyingGuaranteeOrPermitForUnit : Prop) : Prop :=
  isPanelParticipant ∧ (requestedAndDemonstratedSpecificInterest ∨ qualifyingGuaranteeOrPermitForUnit)

def integratedPlanPublicConsultationComplies (heldByResponsibleActor applicableManualFollowed
    reportPrepared andMadePublicByMinister : Prop) : Prop :=
  heldByResponsibleActor ∧ applicableManualFollowed ∧ reportPrepared ∧ andMadePublicByMinister

def planningProcessCompliesWithSelectedDuties (ecosystemAndIntegratedRegionalBasis
    consultedAffectedIndigenousCommunities accommodatedIfNecessary publishedOnComingIntoForce :
    Prop) : Prop :=
  ecosystemAndIntegratedRegionalBasis ∧ consultedAffectedIndigenousCommunities ∧
    accommodatedIfNecessary ∧ publishedOnComingIntoForce

/-- Sections 59–61. Consultation on changed operational plans and special plan rules. -/
def operationalChangeConsultationRequired (newOperationsZoneOrInfrastructure
    substantiallyChangesIdentifiedZoneInfrastructureOrStandard : Prop) : Prop :=
  newOperationsZoneOrInfrastructure ∨ substantiallyChangesIdentifiedZoneInfrastructureOrStandard

def specialPlanMayBePrepared (substantialStandDamageFromDisturbanceOrHumanInfluence
    requiredAndOrderedForHydroOrWindDevelopment localPanelParticipated : Prop) : Prop :=
  (substantialStandDamageFromDisturbanceOrHumanInfluence ∨ requiredAndOrderedForHydroOrWindDevelopment) ∧
    localPanelParticipated

def specialPlanConsultationException (ministerConsidersApplicationUrgent : Prop) : Prop :=
  ministerConsidersApplicationUrgent

end QuebecLaw.SustainableForestDevelopment.Provisions001To069
