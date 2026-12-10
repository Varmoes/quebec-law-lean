namespace QuebecLaw.EnvironmentQuality.Provisions271To315

/-- Section 46.0.9. Default two-year start deadline or specified alternative; lapse unless duly maintained. -/
def wetlandAuthorizationLapses
    (coveredSection22Authorization failedToBeginWithinApplicableLimit ministerMaintainedAfterHolderRequest : Prop) : Prop :=
  coveredSection22Authorization ∧ failedToBeginWithinApplicableLimit ∧ ¬ ministerMaintainedAfterHolderRequest

/-- Section 46.0.10. Permanent cessation does not end required compensatory work. -/
def compensatoryWorkDutySurvives
    (permanentCessationOfWetlandActivity workRequiredUnderSection46ZeroFiveSecondParagraph : Prop) : Prop :=
  permanentCessationOfWetlandActivity ∧ workRequiredUnderSection46ZeroFiveSecondParagraph

/-- Section 46.0.13. Government may assign responsibility by order effective on specified date. -/
def municipalFloodResponsibilityOrderAvailable
    (municipalityRequests governmentIdentifiesWorks conditionsSet : Prop) : Prop :=
  municipalityRequests ∧ governmentIdentifiesWorks ∧ conditionsSet

/-- Section 46.0.14. Municipality’s request must follow published resolution by 30 days. -/
def municipalTerminationRequestCompliant
    (resolutionPassed publishedUnderMunicipalLaw : Prop) (daysBeforeRequest : Nat) : Prop :=
  resolutionPassed ∧ publishedUnderMunicipalLaw ∧ 30 ≤ daysBeforeRequest

/-- Section 46.0.15. Access or temporary occupation of affected places subject to restoration and limited compensation. -/
def municipalFloodAccessCompliant
    (municipalityOrDesignee registerListsWorks inMunicipalTerritory performingObligations reasonablyExercised restoredSite damageSustained damageConcernsProhibitedActivityStructureOrIntervention compensated : Prop) : Prop :=
  municipalityOrDesignee ∧ registerListsWorks ∧ inMunicipalTerritory ∧ performingObligations ∧ reasonablyExercised ∧ restoredSite ∧ ((damageSustained ∧ ¬ damageConcernsProhibitedActivityStructureOrIntervention) → compensated)

/-- Section 46.0.16. Watercourses Act occupation rights deemed for qualifying works. -/
def stateWaterOccupationRightDeemed
    (coveredBySection46ZeroThirteenOrder worksPartlyOrWhollyOnStateWater : Prop) : Prop :=
  coveredBySection46ZeroThirteenOrder ∧ worksPartlyOrWhollyOnStateWater

/-- Section 46.0.17. Notice to affected owners at least 15 days ahead; exception for urgent or qualifying harm-prevention work. -/
def municipalPriorWorkNoticeCompliant
    (daysInAdvance : Nat) (writtenNoticeToAffectedOwners statesMunicipalRights natureAndExpectedDurationWhereApplicable undertakingWorks urgentOrPreventsSeriousOrIrreparableHarm : Prop) : Prop :=
   (15 ≤ daysInAdvance ∧ writtenNoticeToAffectedOwners ∧ statesMunicipalRights ∧ natureAndExpectedDurationWhereApplicable) ∨ (undertakingWorks ∧ urgentOrPreventsSeriousOrIrreparableHarm)

/-- Section 46.0.18. Land register notice and cancellation on loss of responsibility. -/
def municipalLandRegistrationCompliant
    (responsibleUnderOrder appliedForNoticeRegistration formerlyResponsible nowNoLongerResponsible appliedForCancellation : Prop) : Prop :=
   (responsibleUnderOrder → appliedForNoticeRegistration) ∧ ((formerlyResponsible ∧ nowNoLongerResponsible) → appliedForCancellation)

/-- Section 46.0.19. Conditional immunity with causation and intentional/gross fault exceptions. -/
def municipalityFailureImmunity
    (municipalityOfficerOrEmployee worksFailureRelatedToAssignedResponsibility responsibilityExercisedInAccordanceWithRegulation intentionalOrGrossFault : Prop) : Prop :=
  municipalityOfficerOrEmployee ∧ worksFailureRelatedToAssignedResponsibility ∧ responsibilityExercisedInAccordanceWithRegulation ∧ ¬ intentionalOrGrossFault

/-- Section 46.0.20. Ministerial safety order gate for statutory addressees. -/
def ministerSafetyOrderAvailable
    (orderNecessaryForSafety ownerCustodianOrLocalMunicipality personOrMunicipalityCompromisesSafety : Prop) : Prop :=
  orderNecessaryForSafety ∧ (ownerCustodianOrLocalMunicipality ∨ personOrMunicipalityCompromisesSafety)

/-- Section 46.0.21. Minister must keep register and government prescribes information, supplier and timing. -/
def floodRegisterRegulationCompliant
    (prescribesRegisteredInformation prescribesProvider prescribesDeadline : Prop) : Prop :=
  prescribesRegisteredInformation ∧ prescribesProvider ∧ prescribesDeadline

/-- Section 46.0.22. Selected government regulatory powers over wetland compensation, and gate for other enumerated topics. -/
def wetlandsRulemakingSubject
    (compensationAssessment paymentTermsOrReimbursement relatedSpeciesCompensationReduction otherEnumeratedStatutoryTopic : Prop) : Prop :=
  compensationAssessment ∨ paymentTermsOrReimbursement ∨ relatedSpeciesCompensationReduction ∨ otherEnumeratedStatutoryTopic

/-- Section 46.1. Emitter definition with limited ministerial deeming route. -/
def emitter
    (operatesEmittingBusinessFacilityOrEstablishment distributesProductWhoseProductionOrUseEmits governmentDeemsEmitter forSection46Two ministerDeemsEmitter : Prop) : Prop :=
  operatesEmittingBusinessFacilityOrEstablishment ∨ distributesProductWhoseProductionOrUseEmits ∨ governmentDeemsEmitter ∨ (forSection46Two ∧ ministerDeemsEmitter)

/-- Section 46.2. Reporting, documentation and registration fee requirements. -/
def emissionReportingCompliant
    (regulatedEmitter reportsCoveredEmissions suppliesRequiredDocuments paysRegistrationFee meetsTimeAndConditions : Prop) : Prop :=
  regulatedEmitter → reportsCoveredEmissions ∧ suppliesRequiredDocuments ∧ paysRegistrationFee ∧ meetsTimeAndConditions

/-- Section 46.3. Preparation, submission and consultations for framework policy. -/
def climateFrameworkPolicyCompliant
    (ministerPreparedAndSubmittedToGovernment publicConsulted indigenousSpecificProceduresWarranted indigenousSpecificProceduresDefinedCooperatively : Prop) : Prop :=
  ministerPreparedAndSubmittedToGovernment ∧ publicConsulted ∧ (indigenousSpecificProceduresWarranted → indigenousSpecificProceduresDefinedCooperatively)

/-- Section 46.4. Minimum 37.5% target against 1990 baseline and prior committee advice. -/
def overallReductionTargetCompliant
    (reductionBasisPoints : Nat) (baseline1990 advisoryCommitteeConsulted : Prop) : Prop :=
  3750 ≤ reductionBasisPoints ∧ baseline1990 ∧ advisoryCommitteeConsulted

/-- Section 46.5. Cap-and-trade system statutory objectives. -/
def capAndTradeStatutoryPurpose
    (contributesToTargets mitigatesReductionOrLimitationCost : Prop) : Prop :=
  contributesToTargets ∧ mitigatesReductionOrLimitationCost

/-- Section 46.6. Equivalent allowances for prescribed periods, each unit one metric tonne CO₂e. -/
def emissionsCoverageCompliant
    (coveredEmitter otherConditionsMet : Prop) (oneTonneAllowances emissionsMetricTonnesCO2Equivalent : Nat) : Prop :=
  coveredEmitter → (otherConditionsMet ∧ oneTonneAllowances = emissionsMetricTonnesCO2Equivalent)

/-- Section 46.7. Cap order after Gazette notice and minimum sixty-day period for comments. -/
def emissionsCapOrderProcessCompliant
    (daysAfterGazetteNotice : Nat) (gazetteNoticeExplainsCommentProcess gazetteNoticeStatesWaitingPeriod : Prop) : Prop :=
  60 ≤ daysAfterGazetteNotice ∧ gazetteNoticeExplainsCommentProcess ∧ gazetteNoticeStatesWaitingPeriod

/-- Section 46.8. Legal award routes for emission units, offset and early credits, and other prescribed allowances. -/
def allocationAuthorized
    (governmentRegulatoryConditions freeToCoveredEmitter saleToDesignatedPerson qualifyingOffsetProject qualifyingVoluntaryEarlyReduction otherPrescribedAllowance : Prop) : Prop :=
  governmentRegulatoryConditions ∧ (freeToCoveredEmitter ∨ saleToDesignatedPerson ∨ qualifyingOffsetProject ∨ qualifyingVoluntaryEarlyReduction ∨ otherPrescribedAllowance)

/-- Section 46.8.1. Auction proceeds require agreement and prescribed project uses and period. -/
def auctionFundsUseCompliant
    (agreementWithMinister prescribedConditions qualifiesReductionRemovalOrRelatedResearch useWithinPrescribedPeriod : Prop) : Prop :=
  agreementWithMinister ∧ prescribedConditions ∧ qualifiesReductionRemovalOrRelatedResearch ∧ useWithinPrescribedPeriod

/-- Section 46.8.2. Ministerial offset project rules on eligibility, conditions and records. -/
def offsetProjectRulemakingAllowed
    (eligibleProjectClassification projectConditions documentationRetentionSupplyOrPublication : Prop) : Prop :=
  eligibleProjectClassification ∨ projectConditions ∨ documentationRetentionSupplyOrPublication

/-- Section 46.9. Trading permitted between prescribed parties on prescribed terms. -/
def allowanceTradeAuthorized
    (partiesDesignatedByGovernmentRegulation conditionsMet : Prop) : Prop :=
  partiesDesignatedByGovernmentRegulation ∧ conditionsMet

/-- Section 46.10. Surrender of unnecessary free units on cessation. -/
def unusedFreeUnitsSurrenderRequired
    (emitterCeasesBusinessFacilityOrEstablishment freeAllocatedUnits notNeededForCoverage regulatoryConditionsApply : Prop) : Prop :=
  emitterCeasesBusinessFacilityOrEstablishment ∧ freeAllocatedUnits ∧ notNeededForCoverage ∧ regulatoryConditionsApply

/-- Section 46.11. Ministerial publication of summaries and system information under prescribed terms. -/
def capAndTradePublicationAllowed
    (transactionOrSalesSummary registeredParticipantList otherSystemInformation governmentConditionsMet : Prop) : Prop :=
  governmentConditionsMet ∧ (transactionOrSalesSummary ∨ registeredParticipantList ∨ otherSystemInformation)

/-- Section 46.12. Ordinary suspension, withdrawal or cancellation on ground and ten-day observation procedure. -/
def ordinaryAllowanceMeasureAvailable
    (falseOrInaccurateInformation subdivisionOrRegulationContravened prescribedGround priorNoticeWithReasons : Prop) (observationDays : Nat) : Prop :=
   (falseOrInaccurateInformation ∨ subdivisionOrRegulationContravened ∨ prescribedGround) ∧ priorNoticeWithReasons ∧ 10 ≤ observationDays

/-- Section 46.13. Delegations of greenhouse reporting or cap-and-trade administration require agreement and publication. -/
def delegationNoticeCompliant
    (delegationByAgreement delegateAndFunctionsNamed publishedInGazette furtherPublicationAppropriate publishedElsewhere : Prop) : Prop :=
  delegationByAgreement ∧ delegateAndFunctionsNamed ∧ publishedInGazette ∧ (furtherPublicationAppropriate → publishedElsewhere)

/-- Section 46.14. Agreement to harmonize or integrate cap-and-trade systems. -/
def linkedMarketAgreementAvailable
    (qualifyingExternalGovernmentDepartmentOrganizationOrAgency statutoryAgreementProcessMet harmonizationOrIntegrationPurpose : Prop) : Prop :=
  qualifyingExternalGovernmentDepartmentOrganizationOrAgency ∧ statutoryAgreementProcessMet ∧ harmonizationOrIntegrationPurpose

/-- Section 46.15. Government regulation of system participation, sanctions, fees and definitions. -/
def capTradeRulemakingSubject
    (registrationOrTransactionInformation eligibilityQualificationOrRefusal penalties feesInterestOrLatePenalties definitions : Prop) : Prop :=
  registrationOrTransactionInformation ∨ eligibilityQualificationOrRefusal ∨ penalties ∨ feesInterestOrLatePenalties ∨ definitions

/-- Section 46.17. Minister report within two years of target period and publication within 30 days of receipt. -/
def targetReportCompliant
    (yearsAfterPeriod daysAfterReceipt : Nat) (ministerReportedAchievement governmentPublished : Prop) : Prop :=
  yearsAfterPeriod ≤ 2 ∧ daysAfterReceipt ≤ 30 ∧ ministerReportedAchievement ∧ governmentPublished

/-- Section 46.18. Annual publication covers emissions from two years earlier. -/
def annualEmissionsInventoryPeriod
    (reportedYear publicationYear : Nat) : Prop :=
  reportedYear + 2 = publicationYear

/-- Section 47. Prior ministerial authorization for municipal monitoring or alert system subject to applicable exemptions. -/
def municipalAirMonitoringAuthorizationRequired
    (municipalityProposesMonitoringStationOrAlertSystem governmentRegulationExempts : Prop) : Prop :=
  municipalityProposesMonitoringStationOrAlertSystem ∧ ¬ governmentRegulationExempts

/-- Section 49. Government activation triggers required compliance with ministerial emergency measures. -/
def airEmergencyPlanComplianceRequired
    (governmentActivatesPlanInArea coveredPerson measuresPrescribedUnderPlan : Prop) : Prop :=
  governmentActivatesPlanInArea ∧ coveredPerson ∧ measuresPrescribedUnderPlan

/-- Section 49.1. Cross-border cessation or limitation order with prior formalities and external notification. -/
def crossBorderEmissionOrderAvailable
    (quebecSource ministerOpinionBasedOnQualifyingStudyOrRecommendation likelyHarmsExternalHealthOrWelfare statutoryFormalitiesMet notifiedExternalGovernment reciprocity : Prop) : Prop :=
  quebecSource ∧ ministerOpinionBasedOnQualifyingStudyOrRecommendation ∧ likelyHarmsExternalHealthOrWelfare ∧ statutoryFormalitiesMet ∧ notifiedExternalGovernment ∧ reciprocity

/-- Section 49.2. Reciprocity gate for §49.1. -/
def crossBorderRuleApplies
    (ministerConsidersJurisdictionOffersSimilarFavourableTreatment : Prop) : Prop :=
  ministerConsidersJurisdictionOffersSimilarFavourableTreatment

/-- Section 50. Sale, offer or exhibition prohibited for polluting or noncompliant engine/vehicle. -/
def pollutingVehicleSaleProhibited
    (offersExhibitsOrSells emitsPollutants lacksRequiredControlApparatus : Prop) : Prop :=
  offersExhibitsOrSells ∧ (emitsPollutants ∨ lacksRequiredControlApparatus)

/-- Section 51. Parallel use prohibition. -/
def pollutingVehicleUseProhibited
    (usesOrAllowsUse emitsPollutants lacksRequiredControlApparatus : Prop) : Prop :=
  usesOrAllowsUse ∧ (emitsPollutants ∨ lacksRequiredControlApparatus)

/-- Section 51.1. Prohibits covered dealings in pollution-control tampering devices. -/
def tamperingDeviceConductProhibited
    (deviceClassifiedForPollutionControlTampering coveredOwnershipUseSaleOrLeaseConduct : Prop) : Prop :=
  deviceClassifiedForPollutionControlTampering ∧ coveredOwnershipUseSaleOrLeaseConduct

/-- Section 52. Owner must ensure maintenance to prescribed standards. -/
def potentialPollutingVehicleMaintenanceCompliant
    (ownerOfPotentialSource ensuresPrescribedMaintenance : Prop) : Prop :=
  ownerOfPotentialSource → ensuresPrescribedMaintenance

/-- Section 53. Government powers on air-related vehicles, devices, fuels, incineration, lubricants and station exemptions. -/
def airRulemakingSubject
    (vehicleOrEngineClassOrDisposition vehicleEngineDeviceUseMaintenanceOrInspection fuelQuality incinerationStandards lubricantSpecifications monitoringStationExemption : Prop) : Prop :=
  vehicleOrEngineClassOrDisposition ∨ vehicleEngineDeviceUseMaintenanceOrInspection ∨ fuelQuality ∨ incinerationStandards ∨ lubricantSpecifications ∨ monitoringStationExemption

/-- Section 46.0.9. The two-year period is displaced by a time limit in the authorization. -/
def wetlandsStartDeadlineCompliant (startedWithinTwoYears specifiedTimeLimitApplies
    startedWithinSpecifiedLimit : Prop) : Prop :=
  (specifiedTimeLimitApplies → startedWithinSpecifiedLimit) ∧
    (¬ specifiedTimeLimitApplies → startedWithinTwoYears)

def lapsedContributionRefundCompliant (lapsed holderRequested paidQualifyingContribution
    refundedWithoutInterest : Prop) (daysAfterRequest : Nat) : Prop :=
  (lapsed ∧ holderRequested ∧ paidQualifyingContribution) →
    refundedWithoutInterest ∧ daysAfterRequest ≤ 30

/-- Section 46.0.14. The Minister updates the zones and publishes the notice before termination. -/
def terminationPreparationsCompliant (governmentEndsDeclaration zonesUpdatedBeforeEnd
    noticePublishedBeforeEnd : Prop) : Prop :=
  governmentEndsDeclaration → zonesUpdatedBeforeEnd ∧ noticePublishedBeforeEnd

/-- Section 46.8. Free allocations trigger participant-list and aggregate publication. -/
def freeAllocationDisclosureCompliant (freeAllocation recipientsAndAggregatePosted : Prop) :
    Prop :=
  freeAllocation → recipientsAndAggregatePosted

/-- Section 46.8.1. At the end of the period, unused or improperly used proceeds are surrendered. -/
def auctionProceedsSurrenderRequired (prescribedPeriodEnded unusedOrImproperlyUsedSums : Prop) :
    Prop :=
  prescribedPeriodEnded ∧ unusedOrImproperlyUsedSums

/-- Section 46.9. Properly banked allowances may be carried to a later period. -/
def unusedAllowanceMayBeKept (unusedAtEndOfPrescribedPeriod regulatoryConditionsMet : Prop) :
    Prop :=
  unusedAtEndOfPrescribedPeriod ∧ regulatoryConditionsMet

/-- Section 46.12. Suspension without prior notice uses distinct grounds. -/
def immediateAllowanceSuspensionAvailable (reasonableMarketIntegrityThreat coverageFailure
    agreementPartnerReportsIntegrityThreat : Prop) : Prop :=
  reasonableMarketIntegrityThreat ∨ coverageFailure ∨ agreementPartnerReportsIntegrityThreat

def immediateSuspensionReviewRequestAvailable (notifiedImmediateSuspension
    observationsSubmittedWithinSpecifiedTime : Prop) : Prop :=
  notifiedImmediateSuspension ∧ observationsSubmittedWithinSpecifiedTime

/-- Section 46.13. The delegating authority depends on the delegated function. -/
def ministerMayDelegateReportingFunctions (agreement reportingRegulationOrRegistryManagement :
    Prop) : Prop :=
  agreement ∧ reportingRegulationOrRegistryManagement

def governmentMayDelegateTradingFunctions (agreement systemOrTradingRegulationAdministration :
    Prop) : Prop :=
  agreement ∧ systemOrTradingRegulationAdministration

/-- Section 47. Ministerial coordination and operation duties for monitoring and alert systems. -/
def ministerMonitoringDutiesCompliant (coordinatesMonitoringStations ensuresAlertSystem
    ensuresMonitoringSystem : Prop) : Prop :=
  coordinatesMonitoringStations ∧ ensuresAlertSystem ∧ ensuresMonitoringSystem

end QuebecLaw.EnvironmentQuality.Provisions271To315
