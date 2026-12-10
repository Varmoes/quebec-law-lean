namespace QuebecLaw.HistoricalForestAct.Provisions281To350

/-- Require a verified applicable version as well as a date before replacement. -/
def historicalApplicability (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableVersion ∧ dateYYYYMMDD < 20130401

/-- Section 102. Management contract objective, specified conditions and territorial exclusion. -/
def contractMayBeMade (historical conditionsMet economicDevelopmentPurpose section95_7Territory :
    Prop) : Prop :=
  historical ∧ (conditionsMet ∧ economicDevelopmentPurpose ∧ ¬ section95_7Territory)

/-- Section 102.1. Registration and contractual expiry. -/
def contractInEffect (historical registeredBeforeOrOnEvent expiryDateNotYetReached : Prop) : Prop :=
  historical ∧ (registeredBeforeOrOnEvent ∧ expiryDateNotYetReached)

/-- Section 102.2. Covered management contract cannot be transferred. -/
def transferProhibited (historical transferOfCoveredContract : Prop) : Prop :=
  historical ∧ (transferOfCoveredContract)

/-- Section 102.3. Annual entitlement subject to obligations, yields, objectives, and approval. -/
def annualPermitEntitlement (historical contractCoversArea obligationsPerformed yieldsAndObjectivesAttained annualPlanApproved
    : Prop) : Prop :=
  historical ∧ (contractCoversArea ∧ obligationsPerformed ∧ yieldsAndObjectivesAttained ∧
    annualPlanApproved)

/-- Section 103. Annual plan and prescriptions approval and support conditions. -/
def annualPlanComplies (historical preparedByHolder ministerApproved engineerApproved prescriptionsEngineerApproved
    qualifyingSupport : Prop) : Prop :=
  historical ∧ (preparedByHolder ∧ ministerApproved ∧ engineerApproved ∧
    prescriptionsEngineerApproved ∧ qualifyingSupport)

/-- Section 103.1. Three possible ministerial plan dispositions. -/
def planDecisionAuthorized (historical approval rejection approvalWithChanges : Prop) : Prop :=
  historical ∧ (approval ∨ rejection ∨ approvalWithChanges)

/-- Section 104. Common plan/report provisions and contractor-specific terms. -/
def contractContentsComply (historical commonPlanAndReportTerms : Prop) (municipalContractor : Bool)
    (incomeUseTerms destinationAndMarketingTerms : Prop) : Prop :=
  historical ∧ (commonPlanAndReportTerms ∧ (if municipalContractor then incomeUseTerms else
    destinationAndMarketingTerms))

/-- Section 104.1. Adapted application of sections 73.4–73.6 with exception. -/
def adaptedTransferRulesApply (historical managementContract municipalityOrBandCouncil : Prop) :
    Prop :=
  historical ∧ (managementContract ∧ ¬ municipalityOrBandCouncil)

/-- Section 104.2. Permit issuance after annual plan approval. -/
def permitMustIssue (historical contractHolder annualPlanApproved : Prop) : Prop :=
  historical ∧ (contractHolder ∧ annualPlanApproved)

/-- Section 104.3. Area, period and allowable volume constraints. -/
def timberPermitWithinScope (historical coveredArea coveredPeriod volumesWithinAuthorizedLimits
    reductionsObserved : Prop) : Prop :=
  historical ∧ (coveredArea ∧ coveredPeriod ∧ volumesWithinAuthorizedLimits ∧ reductionsObserved)

/-- Section 104.3.1. Carryover gate and reduction exclusions. -/
def carryoverAvailable (historical unharvestedAuthorizedVolume laterYearBeforeGeneralPlanEnds ministerAuthorized
    section96_1ReductionInLaterYear volumeLostToReduction : Prop) : Prop :=
  historical ∧ (unharvestedAuthorizedVolume ∧ laterYearBeforeGeneralPlanEnds ∧ ministerAuthorized ∧
    ¬ section96_1ReductionInLaterYear ∧ ¬ volumeLostToReduction)

/-- Section 104.4. Before November 1 and sworn plant/volume disclosure. -/
def swornStatementComplies (historical sentBeforeNovember1 sworn
    statesPriorPlantDestinationsAndVolumes : Prop) : Prop :=
  historical ∧ (sentBeforeNovember1 ∧ sworn ∧ statesPriorPlantDestinationsAndVolumes)

/-- Section 104.5. Prescribed rate and authorized volume basis. -/
def fundContributionBasisComplies (historical usesRegulatoryRatePerCubicMetre
    usesAuthorizedPermitVolume : Prop) : Prop :=
  historical ∧ (usesRegulatoryRatePerCubicMetre ∧ usesAuthorizedPermitVolume)

/-- Section 104.6. Renewal grounds and conditions. -/
def renewalAvailable (historical ministerConsidersExpedientForEconomicDevelopment statutoryObligationsPerformed
    conditionsMet : Prop) : Prop :=
  historical ∧ (ministerConsidersExpedientForEconomicDevelopment ∧ statutoryObligationsPerformed ∧
    conditionsMet)

/-- Section 106. Ordinary harvested volume and unit rate route, with exclusions. -/
def ordinaryDuesBasisApplies (historical timberHarvested municipalityOrBandCouncil
    regulatedAlternative : Prop) : Prop :=
  historical ∧ (timberHarvested ∧ ¬ municipalityOrBandCouncil ∧ ¬ regulatedAlternative)

/-- Section 106.1. Multi-contractor arbitration on application. -/
def managementContractDisputeReferable (historical severalContractors disputeConcernsListedTerms
    interestedContractorApplies : Prop) : Prop :=
  historical ∧ (severalContractors ∧ disputeConcernsListedTerms ∧ interestedContractorApplies)

/-- Section 107. Experimental forest purpose and 500-hectare maximum. -/
def experimentalForestEstablishmentAvailable (historical promotesForestryProgress
    areaWithin500Hectares : Prop) : Prop :=
  historical ∧ (promotesForestryProgress ∧ areaWithin500Hectares)

/-- Section 108. Purpose and conditional ministerial authorization. -/
def experimentalForestActivitiesAuthorized (historical relatedToResearchOrExperimentation
    ministerAuthorized conditionsMet : Prop) : Prop :=
  historical ∧ (relatedToResearchOrExperimentation ∧ ministerAuthorized ∧ conditionsMet)

/-- Section 109. Consent step for experimental forest in management unit. -/
def experimentalForestConsentRequired (historical forestAreaInManagementUnit : Prop) : Prop :=
  historical ∧ (forestAreaInManagementUnit)

/-- Section 112. Public reserve and teaching/research purposes. -/
def researchForestEstablishmentAvailable (historical publicForestReserve
    practicalTeachingAndAppliedForestryResearchPurpose : Prop) : Prop :=
  historical ∧ (publicForestReserve ∧ practicalTeachingAndAppliedForestryResearchPurpose)

/-- Section 113. Qualified organization and ministerial conditions. -/
def researchForestManagementMandatePossible (historical nonprofit devotedToTeachingOrResearch
    ministerConditionsMet : Prop) : Prop :=
  historical ∧ (nonprofit ∧ devotedToTeachingOrResearch ∧ ministerConditionsMet)

/-- Section 114. Research forest activities and qualifying contract-based departures. -/
def researchForestActivityComplies (historical educationAndResearchPurpose contractConditionsMet departuresAuthorizedIfApplicable :
    Prop) : Prop :=
  historical ∧ (educationAndResearchPurpose ∧ contractConditionsMet ∧
    departuresAuthorizedIfApplicable)

/-- Section 115. Approval of timber destination for qualifying harvest. -/
def ministerialTimberDestinationApprovalRequired (historical harvestUsableByProcessingPlant : Prop)
    : Prop :=
  historical ∧ (harvestUsableByProcessingPlant)

/-- Section 116. Government-approved public-reserve station. -/
def forestStationEstablishmentAvailable (historical governmentAuthorized publicForestReserve
    concentratesCoveredActivities : Prop) : Prop :=
  historical ∧ (governmentAuthorized ∧ publicForestReserve ∧ concentratesCoveredActivities)

/-- Section 117. Compatibility with station mission. -/
def stationActivitiesComply (historical compatibleWithStationMission : Prop) : Prop :=
  historical ∧ (compatibleWithStationMission)

/-- Section 117.0.1. Mandate, advance plan submission, and equivalent standards. -/
def stationMandataryActivityComplies (historical legalPerson mandateAuthorized planSubmittedBeforeWork
    complianceWithPermitHolderStandards : Prop) : Prop :=
  historical ∧ (legalPerson ∧ mandateAuthorized ∧ planSubmittedBeforeWork ∧
    complianceWithPermitHolderStandards)

/-- Section 117.0.2. Ministerial permission to sell on own account. -/
def stationTimberSaleMayBeAllowed (historical ministerAllows timberHarvestedUnderAuthorizedMandate :
    Prop) : Prop :=
  historical ∧ (ministerAllows ∧ timberHarvestedUnderAuthorizedMandate)

/-- Section 117.0.3. Société’s authority to accept mandate. -/
def societeMayAcceptForestMandate (historical societe ministerEntrustedMandateUnderDivision
    forestManagementActivities : Prop) : Prop :=
  historical ∧ (societe ∧ ministerEntrustedMandateUnderDivision ∧ forestManagementActivities)

/-- Section 117.0.4. Cross-referenced rules for mandate or authorization. -/
def researchMandateSpecialRulesApply (historical
    experimentalTeachingOrResearchMandateOrAuthorization : Prop) : Prop :=
  historical ∧ (experimentalTeachingOrResearchMandateOrAuthorization)

/-- Section 117.1. Title scope for private and qualifying Indigenous lands. -/
def privateForestryTitleApplies (historical privateForest
    indigenousCorporationOwnedAndHeldForestProductionLand : Prop) : Prop :=
  historical ∧ (privateForest ∨ indigenousCorporationOwnedAndHeldForestProductionLand)

/-- Section 118. Program and conditional assistance power. -/
def privateForestryAssistanceAvailable (historical coveredProgramPurpose ministerConditionsMet :
    Prop) : Prop :=
  historical ∧ (coveredProgramPurpose ∧ ministerConditionsMet)

/-- Section 118.1. Forfeiture and return with discretionary exception. -/
def mustReturnAssistance (historical withoutEntitlement breachesConditions usedForOtherPurpose ministerDecidesOtherwise :
    Prop) : Prop :=
  historical ∧ ((withoutEntitlement ∨ breachesConditions ∨ usedForOtherPurpose) ∧ ¬
    ministerDecidesOtherwise)

/-- Section 120. Ownership, assessment, area, plan and registration tests. -/
def producerCertificationEligible (historical qualifyingAssessmentParcels owned forestAreaAtLeastFourHectares
    engineerCertifiedCompliantPlan registeredAndUpdated : Prop) : Prop :=
  historical ∧ (qualifyingAssessmentParcels ∧ owned ∧ forestAreaAtLeastFourHectares ∧
    engineerCertifiedCompliantPlan ∧ registeredAndUpdated)

/-- Section 122. Section 220.3 route and double recovery bar. -/
def taxReimbursementRoute (historical certifiedProducer registeredForestAreaOfQualifyingUnit
    alreadyReimbursedForArea : Prop) : Prop :=
  historical ∧ (certifiedProducer ∧ registeredForestAreaOfQualifyingUnit ∧ ¬
    alreadyReimbursedForArea)

/-- Section 123. Application, prescribed report and expense floor. -/
def taxReimbursementApplicationQualifies (historical section120Satisfied appliedUnderSection220_3 holdsRequiredEngineerReport
    eligibleExpensesAtLeastReimbursableTax : Prop) : Prop :=
  historical ∧ (section120Satisfied ∧ appliedUnderSection220_3 ∧ holdsRequiredEngineerReport ∧
    eligibleExpensesAtLeastReimbursableTax)

/-- Section 124.1.1. Organizational qualification for ministerial certification. -/
def producerOrganizationCertifiable (historical composedOfForestProducers
    providesDevelopmentServicesOrDefendsInterests : Prop) : Prop :=
  historical ∧ (composedOfForestProducers ∧ providesDevelopmentServicesOrDefendsInterests)

/-- Section 124.2. Association application and initiative rules. -/
def agencyAssociationApplicationAvailable (historical oneOrMoreMunicipalities certifiedOrganizations plantPermitHolders
    regionalCountyInitiativeWhereRequired : Prop) : Prop :=
  historical ∧ (oneOrMoreMunicipalities ∧ certifiedOrganizations ∧ plantPermitHolders ∧
    regionalCountyInitiativeWhereRequired)

/-- Section 124.3. Six required application components. -/
def agencyApplicationComplete (historical nameAndTerritory membersAndCapacity firstBoardRepresentatives chair internalBylaws :
    Prop) : Prop :=
  historical ∧ (nameAndTerritory ∧ membersAndCapacity ∧ firstBoardRepresentatives ∧ chair ∧
    internalBylaws)

/-- Section 124.4. Ministerial establishment route after bylaws check. -/
def agencyEstablishmentAvailable (historical application bylawsConsistentWithSection124_10 : Prop) :
    Prop :=
  historical ∧ (application ∧ bylawsConsistentWithSection124_10)

/-- Section 124.5. Civil Code governance subject to inconsistent provisions. -/
def agencyGovernanceUsesCivilCode (historical nonprofitAgency noInconsistentChapterOrInternalBylaw :
    Prop) : Prop :=
  historical ∧ (nonprofitAgency ∧ noInconsistentChapterOrInternalBylaw)

/-- Section 124.6. Location within territory and Gazette notice. -/
def agencyHeadOfficeComplies (historical withinAgencyTerritory locationOrChangePublishedInGazette :
    Prop) : Prop :=
  historical ∧ (withinAgencyTerritory ∧ locationOrChangePublishedInGazette)

/-- Section 124.7. Statutory categories and bylaw admission conditions. -/
def agencyMembershipEligible (historical bylawAdmissionMet
    eligibleMunicipalOrganizationOrPermitHolder : Prop) : Prop :=
  historical ∧ (bylawAdmissionMet ∧ eligibleMunicipalOrganizationOrPermitHolder)

/-- Section 124.8. Bylaw category excludes voting and administration. -/
def associateCategoryComplies (historical createdUnderInternalBylaws noVoting noAdministration :
    Prop) : Prop :=
  historical ∧ (createdUnderInternalBylaws ∧ noVoting ∧ noAdministration)

/-- Section 124.9. Composition and equal voting of four groups. -/
def agencyBoardComplies (historical memberCategoryRepresentatives ministerAppointees
    fourGroupsHaveEqualVotes : Prop) : Prop :=
  historical ∧ (memberCategoryRepresentatives ∧ ministerAppointees ∧ fourGroupsHaveEqualVotes)

/-- Section 124.10. Six categories of required bylaws. -/
def agencyBylawContentsComply (historical representation boardComposition ethicsAndEnforcement insurance
    decisionAndConflictProcess permitsQualifiedMembers : Prop) : Prop :=
  historical ∧ (representation ∧ boardComposition ∧ ethicsAndEnforcement ∧ insurance ∧
    decisionAndConflictProcess ∧ permitsQualifiedMembers)

/-- Section 124.10.1. Trigger for required ethics or quorum amendment. -/
def mandatoryAgencyBylawAmendment (historical ministerRequires forEthicsStandardization
    quorumNoLongerFacilitatesMeetings : Prop) : Prop :=
  historical ∧ (ministerRequires ∧ (forEthicsStandardization ∨ quorumNoLongerFacilitatesMeetings))

/-- Section 124.11. Annual general meeting and required actions. -/
def annualAgencyMeetingComplies (historical calledAtLeastOnceYearly reportAdopted priorStatementsApproved directorsElectedIfNeeded
    currentAuditorAppointed agendaExamined : Prop) : Prop :=
  historical ∧ (calledAtLeastOnceYearly ∧ reportAdopted ∧ priorStatementsApproved ∧
    directorsElectedIfNeeded ∧ currentAuditorAppointed ∧ agendaExamined)

/-- Section 124.12. Requested name change, ministerial decision and publication. -/
def agencyNameChangeAvailable (historical agencyApplied ministerChangesName gazetteNotice : Prop) :
    Prop :=
  historical ∧ (agencyApplied ∧ ministerChangesName ∧ gazetteNotice)

/-- Section 124.13. Joint application and regional initiative. -/
def agencyTerritorialExtensionAvailable (historical agencyAndMunicipalityApply
    regionalCountyInitiativeWhereApplicable : Prop) : Prop :=
  historical ∧ (agencyAndMunicipalityApply ∧ regionalCountyInitiativeWhereApplicable)

/-- Section 124.14. Amalgamation application, adjacency and contents. -/
def agencyAmalgamationRoute (historical interestedAgenciesApply territoriesAdjacent
    requiredContentAndBylaws : Prop) : Prop :=
  historical ∧ (interestedAgenciesApply ∧ territoriesAdjacent ∧ requiredContentAndBylaws)

/-- Section 124.15. Division application including allocation plan. -/
def agencyDivisionRoute (historical agencyApplies requiredNewAgencyInformationAndBylaws
    allocationPlanIncluded : Prop) : Prop :=
  historical ∧ (agencyApplies ∧ requiredNewAgencyInformationAndBylaws ∧ allocationPlanIncluded)

/-- Section 124.16. Continuity of predecessor plan before amendment or replacement. -/
def oldAgencyPlanContinues (historical territoryCoveredByFormerPlan amendedOrReplacedBySuccessor :
    Prop) : Prop :=
  historical ∧ (territoryCoveredByFormerPlan ∧ ¬ amendedOrReplacedBySuccessor)

/-- Section 124.17. Planning, support and coordinated action. -/
def agencyDevelopmentObjectives (historical protectionAndDevelopmentPlanning financialAndTechnicalSupport concertedActionEncouraged
    : Prop) : Prop :=
  historical ∧ (protectionAndDevelopmentPlanning ∧ financialAndTechnicalSupport ∧
    concertedActionEncouraged)

/-- Section 124.18. Survey, methods, approval, five-year program and indicators. -/
def agencyProtectionPlanComplies (historical surveyObjectivesAndRecommendedMethods engineerApprovedRelevantPart fiveYearProgram
    indicators : Prop) : Prop :=
  historical ∧ (surveyObjectivesAndRecommendedMethods ∧ engineerApprovedRelevantPart ∧
    fiveYearProgram ∧ indicators)

/-- Section 124.19. Send plan to each covered regional county municipality. -/
def agencyPlanMustBeSent (historical regionalCountyMunicipalityTerritoryComprisedInAgency : Prop) :
    Prop :=
  historical ∧ (regionalCountyMunicipalityTerritoryComprisedInAgency)

/-- Section 124.20. Deemed consistency after favourable opinion or silence at 90 days. -/
def planDeemedConsistent (historical favourableOpinionIssuedUnderStatutoryRoute
    noOpinionSentWithin90Days : Prop) : Prop :=
  historical ∧ (favourableOpinionIssuedUnderStatutoryRoute ∨ noOpinionSentWithin90Days)

/-- Section 124.21. Reasons and 90-day correction of inconsistent plan. -/
def agencyPlanCorrectionComplies (historical adverseOpinionReceived reasonsIncluded amendedWithin90DaysOfReceipt achievesConsistency
    : Prop) : Prop :=
  historical ∧ (adverseOpinionReceived ∧ reasonsIncluded ∧ amendedWithin90DaysOfReceipt ∧
    achievesConsistency)

/-- Section 124.21.1. Revision duty on Minister’s request. -/
def ministerialPlanRevisionRequired (historical ministerRequestsRevision : Prop) : Prop :=
  historical ∧ (ministerRequestsRevision)

/-- Section 124.22. Revision within 90 days after applicable initial or revised plan takes effect. -/
def agencyRevisionOnOriginalOrRevisedPlanComplies (historical applicableMunicipalPlanInForce
    revisedWithin90Days achievesConsistency : Prop) : Prop :=
  historical ∧ (applicableMunicipalPlanInForce ∧ revisedWithin90Days ∧ achievesConsistency)

/-- Section 124.23. Consistency amendment within 90 days of municipal request. -/
def agencyAmendmentOnMunicipalRequestComplies (historical applicableMunicipalPlanAmendment municipalityRequested amendedWithin90DaysOfReceipt
    achievesConsistency : Prop) : Prop :=
  historical ∧ (applicableMunicipalPlanAmendment ∧ municipalityRequested ∧
    amendedWithin90DaysOfReceipt ∧ achievesConsistency)

/-- Section 124.24. Allowable-cut method required for qualifying single block. -/
def allowableCutMethodRequired (historical singleBlock atLeast800Hectares : Prop) : Prop :=
  historical ∧ (singleBlock ∧ atLeast800Hectares)

end QuebecLaw.HistoricalForestAct.Provisions281To350
