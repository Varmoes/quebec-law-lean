namespace QuebecLaw.EnvironmentQuality.GeneralAdministration

inductive AgricultureInformationDirection where
  | ministerToFinanciere | financiereToMinister

/-- Section 1. Pollutant definition with thresholds and prohibited presence. -/
def pollutant
    (contaminantOrMixture presentInEnvironment exceedsRegulatedQuantityOrConcentration prohibitedPresence : Prop) : Prop :=
  contaminantOrMixture ∧ presentInEnvironment ∧ (exceedsRegulatedQuantityOrConcentration ∨ prohibitedPresence)

/-- Section 2. Preparation and authorized implementation of plans, other enumerated powers below. Paragraphs b, f, h and i repealed. -/
def ministerMayImplementEnvironmentalPlan
    (conservationProtectionManagementOrEmergencyPlan governmentAuthorized : Prop) : Prop :=
  conservationProtectionManagementOrEmergencyPlan ∧ governmentAuthorized

/-- Section 2.0.1. Compliance information transfer with La Financière agricole and request-based reverse flow. -/
def agriculturalComplianceInformationExchange
    (archivedParagraphApplicable actorIsStatutorySender : Prop) (direction : AgricultureInformationDirection) (necessaryInformationForCompliance ministerRequested agriculturalRegulationSubject : Prop) : Prop :=
  archivedParagraphApplicable ∧ actorIsStatutorySender ∧ necessaryInformationForCompliance ∧ (match direction with | .ministerToFinanciere => True | .financiereToMinister => ministerRequested ∧ agriculturalRegulationSubject)

/-- Section 2.2. Regulation may prescribe nonpersonal reporting requirements and data parameters for statutory purposes. -/
def environmentalReportingRulemakingAllowed
    (ongoingSupervision qualifyingInternationalCommitment qualifyingCanadianAgreement nonpersonalInformation aboutOperatedEnterpriseFacilityOrEstablishment : Prop) : Prop :=
   (ongoingSupervision ∨ qualifyingInternationalCommitment ∨ qualifyingCanadianAgreement) ∧ nonpersonalInformation ∧ aboutOperatedEnterpriseFacilityOrEstablishment

/-- Section 2.3. Environmental study subsidies and qualifying infrastructure loans and subsidies. -/
def environmentalFundingAllowed
    (recipientMunicipality environmentalStudyOrPlanning qualifyingMunicipalInfrastructure qualifyingWaterTreatmentOrResidualFacility applicantIsPerson : Prop) : Prop :=
  environmentalStudyOrPlanning ∨ (recipientMunicipality ∧ qualifyingMunicipalInfrastructure) ∨ (applicantIsPerson ∧ qualifyingWaterTreatmentOrResidualFacility)

/-- Section 2.4. Municipality may request subsidy trust to service qualifying municipal bonds on designated dates. -/
def municipalWaterSubsidiesMayBeHeldInTrust
    (municipalRequest qualifyingWaterDepollutionSubsidy heldByFinanceMinisterForEligibleDebtService : Prop) : Prop :=
  municipalRequest ∧ qualifyingWaterDepollutionSubsidy ∧ heldByFinanceMinisterForEligibleDebtService

/-- Section 2.5. Act application funded by annual appropriations. -/
def actCostsPaidFromAppropriations
    (amountRequiredToApplyAct annualNationalAssemblyAppropriationForPurpose : Prop) : Prop :=
  amountRequiredToApplyAct ∧ annualNationalAssemblyAppropriationForPurpose

/-- Section 2.6. Government-assigned additional functions. -/
def additionalMinisterialDutyApplies
    (assignedByGovernmentToMinister : Prop) : Prop :=
  assignedByGovernmentToMinister

/-- Section 6.1. Statute establishes the Bureau d’audiences publiques sur l’environnement. -/
def bureauEstablished
    (isBureauNamedByAct : Prop) : Prop :=
  isBureauNamedByAct

/-- Section 6.2. Up to seven regular members including president and vice-president, renewable term up to five years. -/
def regularBureauAppointmentsCompliant
    (members termYears : Nat) (includesPresidentAndVicePresident appointedByGovernment : Prop) : Prop :=
  2 ≤ members ∧ members ≤ 7 ∧ termYears ≤ 5 ∧ includesPresidentAndVicePresident ∧ appointedByGovernment

/-- Section 6.2.1. Bureau president responsible for administration and general management. -/
def presidentManagementResponsibility
    (bureauAdministrationOrGeneralManagement : Prop) : Prop :=
  bureauAdministrationOrGeneralManagement

/-- Section 6.2.2. Selection procedure must include committee, with reappointment exception. -/
def selectionProcedureCompliant
    (governmentEstablishedProcedure includesSelectionCommittee memberReappointment : Prop) : Prop :=
  memberReappointment ∨ (governmentEstablishedProcedure ∧ includesSelectionCommittee)

/-- Section 6.2.3. Immunity for good-faith acts in performance of duties. -/
def bureauGoodFaithImmunity
    (bureauOrMember goodFaith actInPerformanceOfDuties : Prop) : Prop :=
  bureauOrMember ∧ goodFaith ∧ actInPerformanceOfDuties

/-- Section 6.3. Inquiry and ministerial report for referred environmental questions; excludes inquiry within specified assessment/review procedure. -/
def bureauInquiryAndReport
    (ministerSubmittedEnvironmentalQualityQuestion withinTitleTwoChapterTwoOrThreeAssessmentReview : Prop) : Prop :=
  ministerSubmittedEnvironmentalQualityQuestion ∧ ¬ withinTitleTwoChapterTwoOrThreeAssessmentReview

/-- Section 6.4. Concurrent hearing, consultation and mediation mandates with president’s designation. -/
def mandateAssignmentCompliant
    (simultaneousOrSingleCoveredMandate assignedOneOrMoreMembersByPresident : Prop) : Prop :=
  simultaneousOrSingleCoveredMandate → assignedOneOrMoreMembersByPresident

/-- Section 6.5. Commissioner powers and immunity, except imprisonment power. -/
def bureauInquiryCommissionerPower
    (member entrustedInquiry commissionerPower imprisonmentPower : Prop) : Prop :=
  member ∧ entrustedInquiry ∧ commissionerPower ∧ ¬ imprisonmentPower

/-- Section 6.6. By-laws plus rules governing hearings, consultations and mediation, including technology-mediated public participation. -/
def bureauProceduralRulesCompliant
    (internalManagementBylaws adoptedProceduralRules includesTechnologicalParticipationTerms : Prop) : Prop :=
  internalManagementBylaws ∧ adoptedProceduralRules ∧ includesTechnologicalParticipationTerms

/-- Section 6.7. Every inquiry report public within fifteen days after ministerial receipt. -/
def bureauReportPublicationTimely
    (daysFromReceipt : Nat) (ministerPublishedReport : Prop) : Prop :=
  ministerPublishedReport ∧ daysFromReceipt ≤ 15

/-- Section 6.8. Bureau appointments governed by Public Service Act. -/
def bureauPersonnelAppointmentCompliant
    (secretaryOrOtherOfficerOrEmployee appointedUnderPublicServiceAct : Prop) : Prop :=
  secretaryOrOtherOfficerOrEmployee → appointedUnderPublicServiceAct

/-- Section 6.9. Secretariat in Ville de Québec and hearings within Québec. -/
def bureauLocationCompliant
    (secretariatInVilleDeQuebec hearingsInQuebec : Prop) : Prop :=
  secretariatInVilleDeQuebec ∧ hearingsInQuebec

/-- Section 6.10. Vice-president substitutes when president absent or unable. -/
def vicePresidentSubstitutionRequired
    (presidentAbsent presidentUnable : Prop) : Prop :=
  presidentAbsent ∨ presidentUnable

/-- Section 19.1. Right to healthy environment and to protect it and living species within statutory scope. -/
def healthyEnvironmentRightWithinAct
    (healthyEnvironmentOrProtectionOfEnvironmentOrLivingSpecies withinActAndListedInstruments : Prop) : Prop :=
  healthyEnvironmentOrProtectionOfEnvironmentOrLivingSpecies ∧ withinActAndListedInstruments

/-- Section 19.2. Superior Court injunction against actual or potential interference. -/
def injunctionMayBeGranted
    (superiorCourtJudge actualOrPotentialInterferenceWithSection19OneRight : Prop) : Prop :=
  superiorCourtJudge ∧ actualOrPotentialInterferenceWithSection19OneRight

/-- Section 19.3. Three standing routes for environmental injunction. -/
def environmentalInjunctionStanding
    (naturalPerson domiciledInQuebec frequentsSiteOrImmediateVicinity attorneyGeneral municipalityOfActualOrImminentContravention : Prop) : Prop :=
   (naturalPerson ∧ domiciledInQuebec ∧ frequentsSiteOrImmediateVicinity) ∨ attorneyGeneral ∨ municipalityOfActualOrImminentContravention

/-- Section 19.4. Security cap of $500 in interlocutory applications. -/
def interlocutorySecurityCompliant
    (interlocutoryInjunctionApplication : Prop) (securityDollars : Nat) : Prop :=
  interlocutoryInjunctionApplication → securityDollars ≤ 500

/-- Section 1. Selected classifications used by the Act. -/
def atmosphere (ambientAirSurroundingEarth insideStructureOrUndergroundSpace : Prop) : Prop :=
  ambientAirSurroundingEarth ∧ ¬ insideStructureOrUndergroundSpace

def contaminant (listedMatterOrPhenomenon likelyToAlterEnvironmentalQuality : Prop) : Prop :=
  listedMatterOrPhenomenon ∧ likelyToAlterEnvironmentalQuality

def residualMaterial (productionTreatmentOrUseResidue discardedOrIntendedForDiscard : Prop) :
    Prop :=
  productionTreatmentOrUseResidue ∨ discardedOrIntendedForDiscard

def hazardousMaterial (hazardousByProperties regulationListsOrDesignatesMaterial
    objectClassedByRegulation : Prop) : Prop :=
  (hazardousByProperties ∧ regulationListsOrDesignatesMaterial) ∨ objectClassedByRegulation

inductive MinisterPowerTopic where
  | coordinateGovernmentResearch | prepareEnvironmentOrEmergencyPlans
  | trainingLoansOrSubsidies | supervisionEquipmentOrQualifyingExperimentalProject
  | acquireNecessaryServitudeOrImmovable | obtainNecessaryInformationFromListedEntities
  | industrialDischargeAbatementOrMunicipalWastewaterMonitoring

/-- Section 2. Regulatory terms govern training grants, and necessity limits acquisition
and designated information requests. -/
def ministerPowerWithinSectionTwo (topic : MinisterPowerTopic)
    (trainingRegulatoryTermsMet necessityEstablished : Prop) : Prop :=
  match topic with
  | .trainingLoansOrSubsidies => trainingRegulatoryTermsMet
  | .acquireNecessaryServitudeOrImmovable | .obtainNecessaryInformationFromListedEntities =>
      necessityEstablished
  | _ => True

/-- Section 2.2. The person need not provide information outside all three availability routes. -/
def regulatoryInformationRequired (validRequirement possessesInformation
    canReasonablyBeExpectedToPossess canObtainByAppropriateDataProcessing : Prop) : Prop :=
  validRequirement ∧
    (possessesInformation ∨ canReasonablyBeExpectedToPossess ∨
      canObtainByAppropriateDataProcessing)

/-- Section 2.3. Municipalities may exercise the powers in paragraphs a and c with two approvals. -/
def municipalityMayUseFundingPower (powerInParagraphAOrC environmentMinisterApproved
    municipalAffairsMinisterApproved : Prop) : Prop :=
  powerInParagraphAOrC ∧ environmentMinisterApproved ∧ municipalAffairsMinisterApproved

/-- Section 6.2. Additional part-time membership and continuity during pending work. -/
def additionalBureauAppointmentAllowed (requiredForBureauAffairs governmentAppointsPartTime :
    Prop) : Prop :=
  requiredForBureauAffairs ∧ governmentAppointsPartTime

def bureauTermExtended (termExpired alreadyReferredWorkUnfinished : Prop) : Prop :=
  termExpired ∧ alreadyReferredWorkUnfinished

/-- Section 6.3. The Minister may request the designated public participation procedures. -/
def bureauProceedingRequired (ministerRequestedPublicHearingTargetedConsultationOrMediation :
    Prop) : Prop :=
  ministerRequestedPublicHearingTargetedConsultationOrMediation

def inquiryMandateNoticeRequired (mandateEntrusted purposeOfSection31ThreeFive : Prop) : Prop :=
  mandateEntrusted ∧ ¬ purposeOfSection31ThreeFive

/-- Section 6.6. Rules commence at publication after government approval. -/
def bureauProcedureRulesInForce (governmentApproved publishedInGazette : Prop) : Prop :=
  governmentApproved ∧ publishedInGazette

end QuebecLaw.EnvironmentQuality.GeneralAdministration
