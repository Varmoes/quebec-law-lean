namespace QuebecLaw.HistoricalForestAct.Provisions001To070

/-- F-4.1 s. 1. Territorial scope. -/
def stateForestTitleApplies (forestInDomainOfState : Prop) (verifiedHistoricalVersionApplies : Prop) :
    Prop :=
  verifiedHistoricalVersionApplies ∧ (forestInDomainOfState)

/-- F-4.1 s. 2. Permit requirement and road maintenance exception. -/
def forestManagementPermitRequired (forestManagementActivity roadMaintenanceOnly : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (forestManagementActivity ∧ ¬ roadMaintenanceOnly)

/-- F-4.1 s. 3. Classification by listed categories or effect on productivity. -/
def forestActivityClassificationCore (listedForestManagementActivity
    otherwiseAffectsForestAreaProductivity : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (listedForestManagementActivity ∨
    otherwiseAffectsForestAreaProductivity)

/-- F-4.1 s. 4. Ordinary maximum in months. -/
def ordinaryForestManagementPermitTermComplies (months : Nat) (sugarBushManagementPermit : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (¬ sugarBushManagementPermit ∧ months ≤ 12)

/-- F-4.1 s. 5. Payment prerequisite. -/
def forestManagementPermitDuesGateMet (prescribedDuesPaid : Prop) (verifiedHistoricalVersionApplies :
    Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (prescribedDuesPaid)

/-- F-4.1 s. 6. Ordinary and regulatory timing routes. -/
def forestManagementPermitDuesExigible (permitIssued alternateRegulatorySchedule
    alternateRegulatoryTimeReached : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ ((permitIssued ∧ ¬ alternateRegulatorySchedule) ∨
    (alternateRegulatorySchedule ∧ alternateRegulatoryTimeReached))

/-- F-4.1 s. 6.1. Thirty-day trigger. -/
def historicalForestDuesInterestAccrues (daysAfterBilling : Nat) (unpaidExigibleDues : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (unpaidExigibleDues ∧ 30 ≤ daysAfterBilling)

/-- F-4.1 s. 7. Arrears bar and arrangement exception. -/
def forestPermitIssuanceBlockedByArrears (owesExigibleDues
    eligibleWoodProcessingAgreementAndBackDuesArrangement : Prop) (verifiedHistoricalVersionApplies :
    Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (owesExigibleDues ∧ ¬
    eligibleWoodProcessingAgreementAndBackDuesArrangement)

/-- F-4.1 s. 8. Continued State ownership until the statutory delivery or payment condition. -/
def forestTimberOwnershipRemainsWithState (authorizedHarvest felled deliveredToPermitDestination
    prescribedDuesPaidInFull : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (authorizedHarvest ∧ ¬ (felled ∧ deliveredToPermitDestination) ∧ ¬
    prescribedDuesPaidInFull)

/-- F-4.1 s. 9. Legal hypothec effectiveness. -/
def forestDuesLegalHypothecTakesEffect (qualifyingTimberForDebtorsHarvestDues
    deliveredToPermitDestination : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (qualifyingTimberForDebtorsHarvestDues ∧
    deliveredToPermitDestination)

/-- F-4.1 s. 10. Statutory category gate. -/
def historicalForestPermitPurposeRecognized (listedInSection10 : Prop) (verifiedHistoricalVersionApplies
    : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (listedInSection10)

/-- F-4.1 s. 11. Ordinary domestic issuance prerequisites. -/
def domesticFirewoodPermitIssuanceCore (naturalPerson writtenApplication personalUseDeclaration
    forestProductionSufficient : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (naturalPerson ∧ writtenApplication ∧ personalUseDeclaration ∧
    forestProductionSufficient)

/-- F-4.1 s. 11.1. Domestic deeming rule. -/
def coveredInstitutionalFirewoodDeemedDomestic (exclusiveUseOfQualifyingOperationAreaOrPreserve : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (exclusiveUseOfQualifyingOperationAreaOrPreserve)

/-- F-4.1 s. 11.2. Commercial issuance conditions and consultation. -/
def commercialFirewoodPermitIssuanceCore (writtenApplication runsCommercialFirewoodEnterprise
    sufficientProductionAndQualifyingSalvage coveredManagementAgreement consultedHolder : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (writtenApplication ∧ runsCommercialFirewoodEnterprise ∧
    sufficientProductionAndQualifyingSalvage ∧ (coveredManagementAgreement → consultedHolder))

/-- F-4.1 s. 11.3. Territorial agreement priority. -/
def territoryFirewoodAgreementOverridesApply (territoryDefinedBy95Point7 : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (territoryDefinedBy95Point7)

/-- F-4.1 s. 13. Application and consultation. -/
def sugarBushPermitApplicationCore (writtenApplication requiredDescriptionsAndInformation
    forestProductionAreaInAgreementUnit consultedAgreementHolder : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (writtenApplication ∧ requiredDescriptionsAndInformation ∧
    (forestProductionAreaInAgreementUnit → consultedAgreementHolder))

/-- F-4.1 s. 13.1. Prior cancellation or nonrenewal bar and exception. -/
def sugarBushPermitRefusalRequired (cancellationOrNonrenewalInPriorFiveYears
    basedOnPublicUtilityUnder17Point2 : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (cancellationOrNonrenewalInPriorFiveYears ∧ ¬
    basedOnPublicUtilityUnder17Point2)

/-- F-4.1 s. 14. Basic permit scope. -/
def sugarBushBasePermitCoversActivity (withinNamedSugarBush necessaryToManage
    compliesWithPermitAndRegulation : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (withinNamedSugarBush ∧ necessaryToManage ∧
    compliesWithPermitAndRegulation)

/-- F-4.1 s. 14.1. Additional authorization prerequisites. -/
def sugarBushWoodProcessingAuthorizationCore (ministerConsidersExpedient
    ministerExpectsImprovedProduction coveredArea submittedEngineerApprovedPlan ministerApprovedPlan :
    Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (ministerConsidersExpedient ∧ ministerExpectsImprovedProduction ∧
    coveredArea ∧ submittedEngineerApprovedPlan ∧ ministerApprovedPlan)

/-- F-4.1 s. 14.2. Regulatory evaluation duty. -/
def sugarBushTreatmentEvaluationRequired (woodProcessingHarvestAuthorized : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (woodProcessingHarvestAuthorized)

/-- F-4.1 s. 14.3. Additional timber dues. -/
def sugarBushWoodProcessingTimberDuesRequired (authorizedWoodProcessingHarvest : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (authorizedWoodProcessingHarvest)

/-- F-4.1 s. 14.4. Modification power. -/
def sugarBushDisasterPermitModificationAvailable (naturalDisasterAffectsCoveredResources
    modifiedToProtectOrConserve : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (naturalDisasterAffectsCoveredResources ∧
    modifiedToProtectOrConserve)

/-- F-4.1 s. 16.1. Report transmission and additional engineer approval. -/
def sugarBushActivityReportCore (reportSentToMinister prescribedContentFormAndTime
    woodProcessingAuthorization additionalContentsEngineerApproved : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (reportSentToMinister ∧ prescribedContentFormAndTime ∧
    (woodProcessingAuthorization → additionalContentsEngineerApproved))

/-- F-4.1 s. 16.1.1. Sworn statement contents for plant supply permits. -/
def sugarBushTimberDestinationStatementComplies (swornStatementAttached listsDestinationPlantsAndVolumes
    : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (swornStatementAttached ∧ listsDestinationPlantsAndVolumes)

/-- F-4.1 s. 16.1.2. Imported sections 70.1–70.4 powers. -/
def sugarBushAnnualReportIncorporatedPowersApply (ministerOrAuthorizedPerson
    reviewingAnnualReportOrApplicableEvaluation : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop
    :=
  verifiedHistoricalVersionApplies ∧ (ministerOrAuthorizedPerson ∧
    reviewingAnnualReportOrApplicableEvaluation)

/-- F-4.1 s. 16.2. Renewal requirements. -/
def sugarBushPermitRenewalCore (permitAndRegulationCompliance submittedRequiredReportAndStatement
    tappedAtLeastHalfOverApplicablePeriod : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (permitAndRegulationCompliance ∧
    submittedRequiredReportAndStatement ∧ tappedAtLeastHalfOverApplicablePeriod)

/-- F-4.1 s. 17. Expansion prerequisites. -/
def sugarBushPermitAreaIncreaseAvailable (holderRequested operatedAtNinetyPercentAtLeastTwoYears
    requiredConstructionCompleted : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (holderRequested ∧ operatedAtNinetyPercentAtLeastTwoYears ∧
    requiredConstructionCompleted)

/-- F-4.1 s. 17.1. Use requirement for added acreage. -/
def addedSugarBushCapacityDutyMet (reachedNinetyPercentWithinThreeYears : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (reachedNinetyPercentWithinThreeYears)

/-- F-4.1 s. 17.1.1. Discretionary permit conditions. -/
def sugarBushPermitAdditionalConditionAvailable (ministerConsidersConditionAdvisable : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (ministerConsidersConditionAdvisable)

/-- F-4.1 s. 17.1.2. Renewal prerequisites. -/
def woodProcessingAuthorizationRenewalCore (conditionsUnder14Point1Met conditionsUnder16Point2Met :
    Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (conditionsUnder14Point1Met ∧ conditionsUnder16Point2Met)

/-- F-4.1 s. 17.2. Public utility nonrenewal power. -/
def sugarBushPermitPublicUtilityNonrenewalAvailable (publicUtilityPurpose : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (publicUtilityPurpose)

/-- F-4.1 s. 17.3. Notice, comment and cure protections. -/
def sugarBushRevocationPriorNoticeComplies (daysToPresentObservations : Nat) (requiredWrittenNotice
    chargeIsNonpaymentOrReportingDefault explainsCureProtection : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (requiredWrittenNotice ∧ 10 ≤ daysToPresentObservations ∧
    (chargeIsNonpaymentOrReportingDefault → explainsCureProtection))

/-- F-4.1 s. 18. Public utility permit trigger. -/
def publicUtilityForestPermitIssuanceCore (applicantConductsPublicUtilityEnterprise appliedInWriting :
    Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (applicantConductsPublicUtilityEnterprise ∧ appliedInWriting)

/-- F-4.1 s. 19. Activity scope. -/
def publicUtilityForestPermitActivityCovered (requiredForPublicUtilityWorks insideMinisterialPerimeter :
    Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (requiredForPublicUtilityWorks ∧ insideMinisterialPerimeter)

/-- F-4.1 s. 20. Mining-related permit trigger. -/
def miningForestPermitIssuanceCore (holderOfMiningRights appliedInWriting forExerciseOfMiningRights :
    Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (holderOfMiningRights ∧ appliedInWriting ∧
    forExerciseOfMiningRights)

/-- F-4.1 s. 21. Activity scope. -/
def miningForestPermitActivityCovered (necessaryForExerciseOfMiningRights meetsPermitTerms : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (necessaryForExerciseOfMiningRights ∧ meetsPermitTerms)

/-- F-4.1 s. 22. Permit for eligible wildlife, recreational or agricultural project. -/
def developmentProjectForestPermitAvailable (lawfullyAuthorizedCoveredProject ministerialConditionsMet :
    Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (lawfullyAuthorizedCoveredProject ∧ ministerialConditionsMet)

/-- F-4.1 s. 23. Permit scope and prior consultation gate. -/
def developmentProjectForestPermitActivityCovered (necessaryForProject compliesWithPermitTerms
    qualifyingAgreementOrContractArea consultedHolder : Prop) (verifiedHistoricalVersionApplies : Prop)
    : Prop :=
  verifiedHistoricalVersionApplies ∧ (necessaryForProject ∧ compliesWithPermitTerms ∧
    (qualifyingAgreementOrContractArea → consultedHolder))

/-- F-4.1 s. 24. Restricted permit categories and exceptions. -/
def woodProcessingForestPermitOrdinaryGate (eligibleListedEntitlement
    exceptionUnder14Point1Or24Point0Point1 : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (eligibleListedEntitlement ∨
    exceptionUnder14Point1Or24Point0Point1)

/-- F-4.1 s. 24.0.1. Special permit and consultation triggers. -/
def shrubHarvestPermitCore (ministerConsidersExpedient forWoodProcessingPlant
    areaCoveredByAgreementOrContract consultedHolder : Prop) (verifiedHistoricalVersionApplies : Prop) :
    Prop :=
  verifiedHistoricalVersionApplies ∧ (ministerConsidersExpedient ∧ forWoodProcessingPlant ∧
    (areaCoveredByAgreementOrContract → consultedHolder))

/-- F-4.1 s. 24.0.2. Renewal gate. -/
def shrubHarvestPermitRenewalAvailable (ministerConsidersExpedient conditionsMet priorTermsCompliedWith
    : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (ministerConsidersExpedient ∧ conditionsMet ∧
    priorTermsCompliedWith)

/-- F-4.1 s. 24.1. Research permit core. -/
def researchHarvestPermitAvailable (applied withinForestManagementUnit unallocatedTimber
    ministerExpectsGrowthBenefit experimentalOrResearchActivity conditionsMet : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (applied ∧ withinForestManagementUnit ∧ unallocatedTimber ∧
    ministerExpectsGrowthBenefit ∧ experimentalOrResearchActivity ∧ conditionsMet)

/-- F-4.1 s. 24.2. Agreement with relevant holders on activities and allocation. -/
def researchForestPermitAgreementRequirementMet (agreedWithRequiredExistingHolders
    onWorkAndCostAllocation : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (agreedWithRequiredExistingHolders ∧ onWorkAndCostAllocation)

/-- F-4.1 s. 24.3. Dues formula in consistent units. -/
def researchForestPermitDuesAmount (harvestedVolume unitRate amount : Nat)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (amount = harvestedVolume * unitRate)

/-- F-4.1 s. 24.4. Classification and environmental concurrence. -/
def exceptionalForestClassificationAvailable (specialBiodiversityInterest delimitedByMinister
    environmentMinisterAgrees : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (specialBiodiversityInterest ∧ delimitedByMinister ∧
    environmentMinisterAgrees)

/-- F-4.1 s. 24.5. Consultation and observation rights. -/
def exceptionalForestClassificationConsultationComplies (consultedAffectedMunicipalitiesAndCommunities
    concernedIndigenousCommunitiesConsulted prescribedHoldersMayPresentObservations : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (consultedAffectedMunicipalitiesAndCommunities ∧
    concernedIndigenousCommunitiesConsulted ∧ prescribedHoldersMayPresentObservations)

/-- F-4.1 s. 24.6. Publication, notification and plan entry. -/
def exceptionalForestClassificationPublicationComplies (forwardedDecisionToRecipients
    publishedNoticeInGazette perimeterOnLandUsePlan : Prop) (verifiedHistoricalVersionApplies : Prop) :
    Prop :=
  verifiedHistoricalVersionApplies ∧ (forwardedDecisionToRecipients ∧ publishedNoticeInGazette ∧
    perimeterOnLandUsePlan)

/-- F-4.1 s. 24.7. Declassification gate. -/
def exceptionalForestDeclassificationAvailable (sameProceduralConditionsMet
    ministerConsidersGroundsNoLongerExist : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (sameProceduralConditionsMet ∧
    ministerConsidersGroundsNoLongerExist)

/-- F-4.1 s. 24.8. Prohibition subject to special permit. -/
def exceptionalForestManagementActivityProhibited (inExceptionalForest forestManagementActivity
    specialAuthorization : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (inExceptionalForest ∧ forestManagementActivity ∧ ¬
    specialAuthorization)

/-- F-4.1 s. 24.9. Possible cessation order. -/
def exceptionalForestMiningCessationPower (coveredMiningRightInExceptionalForest
    ministerConsidersBiodiversityAdverselyAffected : Prop) (verifiedHistoricalVersionApplies : Prop) :
    Prop :=
  verifiedHistoricalVersionApplies ∧ (coveredMiningRightInExceptionalForest ∧
    ministerConsidersBiodiversityAdverselyAffected)

/-- F-4.1 s. 24.10. Purpose and territorial scope. -/
def forestBiologicalRefugeDesignationCore (stateForestLand
    forRepresentativeMatureOrOvermatureForestAndBiodiversityProtection : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (stateForestLand ∧
    forRepresentativeMatureOrOvermatureForestAndBiodiversityProtection)

/-- F-4.1 s. 24.11. Substantive revision or revocation and concurrence. -/
def forestBiologicalRefugeStatusRevisionAvailable (initialBiodiversityCharacterNoLongerPresent
    enteredInProtectedAreaRegister otherMinisterApproved : Prop) (verifiedHistoricalVersionApplies :
    Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (initialBiodiversityCharacterNoLongerPresent ∧
    (enteredInProtectedAreaRegister → otherMinisterApproved))

/-- F-4.1 s. 24.12. Register contents and publication. -/
def forestBiologicalRefugePublicationComplies (listCurrent publishedOnDepartmentWebsite
    requiredIdentificationAndGeography includedBoundaryMapsOnline : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (listCurrent ∧ publishedOnDepartmentWebsite ∧
    requiredIdentificationAndGeography ∧ includedBoundaryMapsOnline)

/-- F-4.1 s. 24.13. Ministerial exception to general prohibition. -/
def forestBiologicalRefugeActivityAuthorizationAvailable (ministerConsidersExpedient
    noLikelyAdverseBiodiversityEffect listedProtectedArea consultedEnvironmentMinister : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (ministerConsidersExpedient ∧ noLikelyAdverseBiodiversityEffect ∧
    (listedProtectedArea → consultedEnvironmentMinister))

/-- F-4.1 s. 25. General compliance obligation. -/
def forestManagementStandardsDutyMet (compliesWithApplicableRegulationOrSubstitutedStandard : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (compliesWithApplicableRegulationOrSubstitutedStandard)

/-- F-4.1 s. 25.1. Compliance order gate and service. -/
def forestComplianceOrderIssuanceCore (ministerObservesRelevantNoncompliance orderIncludesReasons
    servedOnAffectedPerson : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (ministerObservesRelevantNoncompliance ∧ orderIncludesReasons ∧
    servedOnAffectedPerson)

/-- F-4.1 s. 25.2. Alternative standards authority and procedural safeguards. -/
def differentForestStandardsCanBeImposed (approvingOrFinalizingPlan regulatoryProtectionInadequate
    qualifyingIndigenousConciliation consultedOtherMinisters specifiedStandardsAndScopeInPlan : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (approvingOrFinalizingPlan ∧ (regulatoryProtectionInadequate ∨
    qualifyingIndigenousConciliation) ∧ consultedOtherMinisters ∧ specifiedStandardsAndScopeInPlan)

/-- F-4.1 s. 25.2.1. Revision grounds. -/
def differentForestStandardsRevisionGround (groundsGone newDataThreatenObjectives regulationAmended :
    Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (groundsGone ∨ newDataThreatenObjectives ∨ regulationAmended)

/-- F-4.1 s. 25.3. Departure gate and consultation. -/
def forestSubstituteMeasuresAuthorizationCore (potentialPlanApproval equivalentOrSuperiorProtection
    consultedOtherMinisters : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (potentialPlanApproval ∧ equivalentOrSuperiorProtection ∧
    consultedOtherMinisters)

/-- F-4.1 s. 25.3.1. Revision grounds. -/
def forestSubstituteMeasuresRevisionGround (substitutesFailedToAchieveSpecifiedResults regulationAmended
    : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (substitutesFailedToAchieveSpecifiedResults ∨ regulationAmended)

/-- F-4.1 s. 26. Scaling compliance only. -/
def stateForestTimberScalingComplies (scaledAllCoveredTimber inAccordanceWithRegulation
    ministerApprovedPrescribedMethod compliedWithInstructions : Prop) (verifiedHistoricalVersionApplies
    : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (scaledAllCoveredTimber ∧ inAccordanceWithRegulation ∧
    ministerApprovedPrescribedMethod ∧ compliedWithInstructions)

/-- F-4.1 s. 26.0.1. Document verification authority. -/
def forestTransportDocumentVerificationAuthorityCore (designatedDepartmentEmployee withinDuties
    forestEnvironment coveredTimberTransportVehicle : Prop) (verifiedHistoricalVersionApplies : Prop) :
    Prop :=
  verifiedHistoricalVersionApplies ∧ (designatedDepartmentEmployee ∧ withinDuties ∧ forestEnvironment ∧
    coveredTimberTransportVehicle)

/-- F-4.1 s. 26.0.2. Credentials on request. -/
def forestTransportVerifierCredentialDutyComplies (requested identificationProduced
    ministerSignedCertificateProduced : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (requested → identificationProduced ∧
    ministerSignedCertificateProduced)

/-- F-4.1 s. 26.1. Written disclosure. -/
def delegatedForestWorkDisclosureComplies (delegatedAuthorizedWork writtenApplicableRequirementsNotice :
    Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (delegatedAuthorizedWork → writtenApplicableRequirementsNotice)

/-- F-4.1 s. 27. Protected strip prohibition and statutory authorization exception. -/
def shorelineForestEquipmentProhibitionApplies (forestManagementMachine withinProtectedWoodlandStrip
    roadOrInfrastructureAuthorization : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (forestManagementMachine ∧ withinProtectedWoodlandStrip ∧ ¬
    roadOrInfrastructureAuthorization)

/-- F-4.1 s. 28. Covered-purpose exception with applicable environmental compliance. -/
def waterbedForestEquipmentExceptionAvailable (qualifyingBridgeCulvertOrBridgingPurpose
    compliesWithApplicableEnvironmentalNorms : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (qualifyingBridgeCulvertOrBridgingPurpose ∧
    compliesWithApplicableEnvironmentalNorms)

end QuebecLaw.HistoricalForestAct.Provisions001To070
