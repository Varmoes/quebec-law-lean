namespace QuebecLaw.BuildingAct.Provisions001To082

/-- Verify that the provision version applies to the event independently of archive metadata. -/
def archivedEditionApplies (verifiedApplicableVersion : Prop) : Prop := verifiedApplicableVersion

/-- Section 1. Proper quality of covered construction as a statutory purpose. -/
def constructionQualityIsStatutoryPurpose (applicableEdition coveredConstructionWork : Prop) : Prop
    :=
  applicableEdition ∧ (coveredConstructionWork)

/-- Section 2. Covered places, installations and limited reach for other civil engineering structures. -/
def buildingActSubjectMatterApplies (applicableEdition
    ordinaryCoveredBuildingFacilityInstallationOrVicinity otherCivilEngineeringStructure
    chapterIVOrV : Prop) : Prop :=
  applicableEdition ∧ (ordinaryCoveredBuildingFacilityInstallationOrVicinity ∨
    (otherCivilEngineeringStructure ∧ chapterIVOrV))

/-- Section 3. Exceptions to the Mining Act mine exclusion. -/
def actAppliesWithinCoveredMine (applicableEdition chapterIV
    pressureOrPetroleumEquipmentInstallation : Prop) : Prop :=
  applicableEdition ∧ (chapterIV ∨ pressureOrPetroleumEquipmentInstallation)

/-- Section 4. Territorial withdrawal by regulation subject to municipal exception. -/
def territorialRegulatoryWithdrawalAvailable (applicableEdition agreementTerritory
    municipalTerritorySouthOf50thParallel : Prop) : Prop :=
  applicableEdition ∧ (agreementTerritory ∧ ¬ municipalTerritorySouthOf50thParallel)

/-- Section 4.1. Regulatory exemption power by category. -/
def boardRegulatoryExemptionAvailable (applicableEdition
    listedCategoryOfPartyOrStructureInstallationOrWork : Prop) : Prop :=
  applicableEdition ∧ (listedCategoryOfPartyOrStructureInstallationOrWork)

/-- Section 5. Qualified binding effect on Government and entities. -/
def stateMandataryBodyBound (applicableEdition governmentDepartmentOrMandataryAgency
    toExtentProvidedByRegulation : Prop) : Prop :=
  applicableEdition ∧ (governmentDepartmentOrMandataryAgency ∧ toExtentProvidedByRegulation)

/-- Section 6. Preserves protected technologist practice. -/
def technologistRightsPreserved (applicableEdition coveredProfessionalTechnologist
    withinProtectedTrainingAndScope : Prop) : Prop :=
  applicableEdition ∧ (coveredProfessionalTechnologist ∧ withinProtectedTrainingAndScope)

/-- Section 6.1. Implementation of covered agreement with Mohawks of Kahnawake. -/
def kahnawakeAgreementImplementationApplies (applicableEdition agreementOnCoveredMatter
    mohawksRepresentedByCouncil specialSchemeWithinAgreement standardsSimilarToStatutoryPlan :
    Prop) : Prop :=
  applicableEdition ∧ agreementOnCoveredMatter ∧ mohawksRepresentedByCouncil ∧
    specialSchemeWithinAgreement ∧ standardsSimilarToStatutoryPlan

/-- Section 6.2. Agreement priority unless agreement otherwise provides. -/
def agreementProvisionPrevails (applicableEdition section6_1Agreement conflictingActProvision
    agreementProvidesOtherwise : Prop) : Prop :=
  applicableEdition ∧ (section6_1Agreement ∧ conflictingActProvision ∧ ¬ agreementProvidesOtherwise)

/-- Section 6.3. Necessary implementing regulations and prior concurrence. -/
def agreementImplementingRegulationAvailable (applicableEdition necessaryToImplementDivision
    priorConcurrenceFromMohawksThroughCouncil : Prop) : Prop :=
  applicableEdition ∧ (necessaryToImplementDivision ∧ priorConcurrenceFromMohawksThroughCouncil)

/-- Section 6.4. Thirty-day tabling plus competent committee examination. -/
def agreementTablingAndReviewComply (applicableEdition tabledByMinisterWithinApplicableThirtyDays
    committeeExaminesAgreementAndImplementingRules : Prop) : Prop :=
  applicableEdition ∧ (tabledByMinisterWithinApplicableThirtyDays ∧
    committeeExaminesAgreementAndImplementingRules)

/-- Section 6.5. Publication on three websites with post-cessation retention. -/
def agreementPostingComplies (applicableEdition allThreeWebsitesByEffectiveDate agreementCeased
    retainedFiveYearsAfterCessation : Prop) : Prop :=
  applicableEdition ∧ (allThreeWebsitesByEffectiveDate ∧ (agreementCeased →
    retainedFiveYearsAfterCessation))

/-- Section 6.6. Administrative agreement to facilitate implementation. -/
def administrativeAgreementMayBeMade (applicableEdition boardAndMohawkCouncil
    facilitatesSection6_1Agreement : Prop) : Prop :=
  applicableEdition ∧ (boardAndMohawkCouncil ∧ facilitatesSection6_1Agreement)

/-- Section 7. Contractor definition limb, including qualifying bids. -/
def contractorDefinitionApplies (applicableEdition forAnotherPerson forProfit
    carriesOutOrCausesWorkOrMakesQualifyingBid : Prop) : Prop :=
  applicableEdition ∧ (forAnotherPerson ∧ forProfit ∧ carriesOutOrCausesWorkOrMakesQualifyingBid)

/-- Section 8. Alternative rebuttable sale/exchange and new-work presumption routes. -/
def presumedContractor (applicableEdition offeredCoveredBuildingOrStructureForSaleOrExchange
    demonstratedNoSaleOrExchangePurpose newWorkWithinTwoYearsOfEarlierPermitOrWorkStart : Prop) :
    Prop :=
  applicableEdition ∧ ((offeredCoveredBuildingOrStructureForSaleOrExchange ∧ ¬
    demonstratedNoSaleOrExchangePurpose) ∨ newWorkWithinTwoYearsOfEarlierPermitOrWorkStart)

/-- Section 9. Statutory list of construction work classes. -/
def isConstructionWork (applicableEdition
    foundationErectionRenovationRepairMaintenanceAlterationOrDemolition : Prop) : Prop :=
  applicableEdition ∧ (foundationErectionRenovationRepairMaintenanceAlterationOrDemolition)

/-- Section 9.1. Deemed owner for Civil Code responsibilities. -/
def coownershipSyndicateConsideredOwner (applicableEdition isSyndicate
    forResponsibilitiesUnderCivilCode : Prop) : Prop :=
  applicableEdition ∧ (isSyndicate ∧ forResponsibilitiesUnderCivilCode)

/-- Section 10. Public-use facility designation under Board regulation. -/
def facilityIntendedForPublicUse (applicableEdition boardDesignatesTypeByRegulation
    facilityMatchesDesignatedType : Prop) : Prop :=
  applicableEdition ∧ (boardDesignatesTypeByRegulation ∧ facilityMatchesDesignatedType)

/-- Section 11. Other legal obligations continue to apply. -/
def otherObligationNotLimitedByAct (applicableEdition otherwiseImposedOnCoveredPerson : Prop) : Prop
    :=
  applicableEdition ∧ (otherwiseImposedOnCoveredPerson)

/-- Section 11.1. Exclusive jurisdiction over listed subject matters. -/
def administrativeLabourTribunalHasExclusiveJurisdiction (applicableEdition
    matterConcernsListedProvisionOrRegulation : Prop) : Prop :=
  applicableEdition ∧ (matterConcernsListedProvisionOrRegulation)

/-- Section 12. Construction chapter scope including vicinity. -/
def constructionChapterApplies (applicableEdition constructionWork
    coveredBuildingFacilityInstallationOrVicinity : Prop) : Prop :=
  applicableEdition ∧ (constructionWork ∧ coveredBuildingFacilityInstallationOrVicinity)

/-- Section 13. Board adopts construction standards for covered work. -/
def boardConstructionCodeDutyApplies (applicableEdition coveredConstructionWorkOrVicinity : Prop) :
    Prop :=
  applicableEdition ∧ (coveredConstructionWorkOrVicinity)

/-- Section 14. Contractor compliance duty for responsible work. -/
def contractorCodeDutyApplies (applicableEdition contractor workUnderResponsibility : Prop) : Prop
    :=
  applicableEdition ∧ (contractor ∧ workUnderResponsibility)

/-- Section 15. Owner-builder compliance duty for work personally performed. -/
def ownerBuilderCodeDutyApplies (applicableEdition ownerBuilder personallyCarryingOutConstruction :
    Prop) : Prop :=
  applicableEdition ∧ (ownerBuilder ∧ personallyCarryingOutConstruction)

/-- Section 16. Prescribed certificate filed with Board and recognized issuer. -/
def constructionCertificateDutyComplies (applicableEdition contractorOrOwnerBuilder prescribedCase
    furnishedToBoard recognizedIssuer certifiesConstructionCodeConformity : Prop) : Prop :=
  applicableEdition ∧ ((contractorOrOwnerBuilder ∧ prescribedCase) → furnishedToBoard ∧
    recognizedIssuer ∧ certifiesConstructionCodeConformity)

/-- Section 17. Contractor cannot claim certificate production amount. -/
def certificateProductionChargeProhibited (applicableEdition contractor
    claimsAmountForSection16Certificate : Prop) : Prop :=
  applicableEdition ∧ (contractor ∧ claimsAmountForSection16Certificate)

/-- Section 17.4. Prescribed pre-work or final signed plans with recognized author. -/
def requiredConstructionPlansComply (applicableEdition coveredRegulatedCase
    obtainedPlansAtPrescribedStage preparedByRecognizedPersonOrBody : Prop) : Prop :=
  applicableEdition ∧ (coveredRegulatedCase → obtainedPlansAtPrescribedStage ∧
    preparedByRecognizedPersonOrBody)

/-- Section 18. Construction Code and applicable municipal conformity requirements. -/
def recognizedPlansComply (applicableEdition preparedByRecognizedPersonOrBody
    constructionCodeSatisfied municipalStandardsApply municipalStandardsSatisfied : Prop) : Prop :=
  applicableEdition ∧ (preparedByRecognizedPersonOrBody → constructionCodeSatisfied ∧
    (municipalStandardsApply → municipalStandardsSatisfied))

/-- Section 19. Recognized approval or certificate required in prescribed transactions. -/
def prefabricatedTransactionProhibited (applicableEdition prescribedSaleRentalExchangeOrPurchase
    prefabricatedBuilding recognizedApprovalOrCertificate : Prop) : Prop :=
  applicableEdition ∧ (prescribedSaleRentalExchangeOrPurchase ∧ prefabricatedBuilding ∧ ¬
    recognizedApprovalOrCertificate)

/-- Section 21. Syndic referral on suspected false construction certificate leading to proceedings. -/
def constructionCertificateReferralRequired (applicableEdition professionalOrderMember
    believedSignedFalseConstructionCertificate certificateLeadsToPenalProceedings : Prop) : Prop :=
  applicableEdition ∧ (professionalOrderMember ∧ believedSignedFalseConstructionCertificate ∧
    certificateLeadsToPenalProceedings)

/-- Section 22. Report completed or intended work in prescribed cases. -/
def constructionWorkReportRequired (applicableEdition contractorOrOwnerBuilder prescribedCase
    completedOrIntendedConstructionWork : Prop) : Prop :=
  applicableEdition ∧ (contractorOrOwnerBuilder ∧ prescribedCase ∧
    completedOrIntendedConstructionWork)

/-- Section 24. Electricity and piped-gas connection licence gate. -/
def distributionConnectionRequiresLicensedConstruction (applicableEdition
    coveredPowerOrPipedGasConnection builtByLicensedContractorOrOwnerBuilder : Prop) : Prop :=
  applicableEdition ∧ (coveredPowerOrPipedGasConnection → builtByLicensedContractorOrOwnerBuilder)

/-- Section 25. New gas or petroleum installation supply licence gate. -/
def newInstallationSupplyRequiresLicensedConstruction (applicableEdition
    coveredSupplyToNewGasOrPetroleumInstallation builtByLicensedContractorOrOwnerBuilder : Prop) :
    Prop :=
  applicableEdition ∧ (coveredSupplyToNewGasOrPetroleumInstallation →
    builtByLicensedContractorOrOwnerBuilder)

/-- Section 26. Connection refusal on notice that Board authorization is required. -/
def mustRefuseConnectionWhenBoardPermissionNeeded (applicableEdition
    coveredElectricalOrPipedGasConnection boardAdvisesAuthorizationRequired : Prop) : Prop :=
  applicableEdition ∧ (coveredElectricalOrPipedGasConnection ∧ boardAdvisesAuthorizationRequired)

/-- Section 27. Supply refusal on notice that Board authorization is required. -/
def mustRefuseNewSupplyWhenBoardPermissionNeeded (applicableEdition
    coveredNewGasOrPetroleumInstallationSupply boardAdvisesAuthorizationRequired : Prop) : Prop :=
  applicableEdition ∧ (coveredNewGasOrPetroleumInstallationSupply ∧
    boardAdvisesAuthorizationRequired)

/-- Section 29. Building exclusions and private seniors’ residence override, with installation exception separately modeled. -/
def buildingExcludedFromSafetyChapter (applicableEdition singleFamily smallEntirelyResidential
    buildingRegulatorilyExcluded privateSeniorsResidence : Prop) : Prop :=
  applicableEdition ∧ ((singleFamily ∨ smallEntirelyResidential ∨ buildingRegulatorilyExcluded) ∧ ¬
    privateSeniorsResidence)

/-- Section 30. Manager and qualified occupant deemed owner. -/
def deemedSafetyChapterOwner (applicableEdition manager occupantOfNonresidentialBuilding
    coveredOwnedInstallationOrUseObligation : Prop) : Prop :=
  applicableEdition ∧ (manager ∨ (occupantOfNonresidentialBuilding ∧
    coveredOwnedInstallationOrUseObligation))

/-- Section 31. Board Safety Code for protected persons and covered locations. -/
def safetyCodeMustCover (applicableEdition
    personsAccessCoveredBuildingFacilityOrUseCoveredInstallation : Prop) : Prop :=
  applicableEdition ∧ (personsAccessCoveredBuildingFacilityOrUseCoveredInstallation)

/-- Section 32. Owner’s Safety Code duty. -/
def ownerSafetyCodeDutyApplies (applicableEdition ownerOfCoveredBuildingFacilityOrInstallation :
    Prop) : Prop :=
  applicableEdition ∧ (ownerOfCoveredBuildingFacilityOrInstallation)

/-- Section 33. Building strength or installation/facility safety certificate on request. -/
def buildingSafetyCertificateDutyComplies (applicableEdition buildingOwner boardRequestsCertificate
    producedByRecognizedIssuer strengthOrInstallationFacilitySafetyEstablished : Prop) : Prop :=
  applicableEdition ∧ ((buildingOwner ∧ boardRequestsCertificate) → producedByRecognizedIssuer ∧
    strengthOrInstallationFacilitySafetyEstablished)

/-- Section 34. Facility/installation owner safety certificate on request. -/
def nonbuildingSafetyCertificateDutyComplies (applicableEdition coveredFacilityOrInstallationOwner
    boardRequestsCertificate producedByRecognizedIssuer safetyEstablished : Prop) : Prop :=
  applicableEdition ∧ ((coveredFacilityOrInstallationOwner ∧ boardRequestsCertificate) →
    producedByRecognizedIssuer ∧ safetyEstablished)

/-- Section 35. Prescribed conformity certificate and approved quality program exemption. -/
def safetyCodeCertificateRequired (applicableEdition coveredOwner prescribedCase
    exemptedForApprovedQualityProgram : Prop) : Prop :=
  applicableEdition ∧ (coveredOwner ∧ prescribedCase ∧ ¬ exemptedForApprovedQualityProgram)

/-- Section 35.1. Mandatory syndic referral for covered false certificates leading to penal proceedings. -/
def falseSafetyCertificateReferralRequired (applicableEdition professionalOrderMember
    believedSignedFalseStrengthSafetyOrConformityCertificate certificateLeadsToPenalProceedings :
    Prop) : Prop :=
  applicableEdition ∧ (professionalOrderMember ∧
    believedSignedFalseStrengthSafetyOrConformityCertificate ∧ certificateLeadsToPenalProceedings)

/-- Section 35.2. Owner’s use/operation permit requirement. -/
def useOrOperationPermitRequired (applicableEdition ownerOfCoveredBuildingFacilityOrInstallation
    prescribedCase : Prop) : Prop :=
  applicableEdition ∧ (ownerOfCoveredBuildingFacilityOrInstallation ∧ prescribedCase)

/-- Section 36. Code conformity before use changes requiring more stringent standards. -/
def changedBuildingUseRequiresConstructionCodeConformity (applicableEdition buildingOwner
    changedUseOrPurpose codeRequiresMoreStringentSafetyStandards
    buildingBecomesExcludedUnderSection29ParagraphOne : Prop) : Prop :=
  applicableEdition ∧ buildingOwner ∧ changedUseOrPurpose ∧
    codeRequiresMoreStringentSafetyStandards ∧ ¬ buildingBecomesExcludedUnderSection29ParagraphOne

/-- Section 37. Regulated standards apply to covered pressure installation activities. -/
def pressureInstallationStandardsDutyApplies (applicableEdition
    coveredManufactureInstallationRepairModificationOperationOrUse : Prop) : Prop :=
  applicableEdition ∧ (coveredManufactureInstallationRepairModificationOperationOrUse)

/-- Section 37.1. Permit requirement in prescribed cases. -/
def pressureInstallationPermitRequired (applicableEdition coveredPressureInstallationActivity
    regulatedPermitCase : Prop) : Prop :=
  applicableEdition ∧ (coveredPressureInstallationActivity ∧ regulatedPermitCase)

/-- Section 37.2. Report covered completed or intended work and supply required documents. -/
def pressureWorkReportingComplies (applicableEdition coveredPressureInstallationWork prescribedCase
    reportedCompletedOrPlannedWork suppliedRequiredDocuments : Prop) : Prop :=
  applicableEdition ∧ ((coveredPressureInstallationWork ∧ prescribedCase) →
    reportedCompletedOrPlannedWork ∧ suppliedRequiredDocuments)

/-- Section 37.4. Regulatory evaluation of conformity and recognition of evaluators. -/
def pressureConformityRulemakingWithinScope (applicableEdition
    coveredStageOrMarketCommissioningAssessment : Prop) : Prop :=
  applicableEdition ∧ (coveredStageOrMarketCommissioningAssessment)

/-- Section 38. Supply refusal for defective or known hazardous installations. -/
def mustRefuseSupplyForDefectOrKnownHazard (applicableEdition coveredDistributorAndInstallation
    defective knownSafetyHazard : Prop) : Prop :=
  applicableEdition ∧ (coveredDistributorAndInstallation ∧ (defective ∨ knownSafetyHazard))

/-- Section 38.1. Supply refusal on Board advice. -/
def mustRefuseSupplyWhenBoardPermissionNeeded (applicableEdition coveredDistributorAndInstallation
    boardAdvisesAuthorizationRequired : Prop) : Prop :=
  applicableEdition ∧ (coveredDistributorAndInstallation ∧ boardAdvisesAuthorizationRequired)

/-- Section 39. Regulatory safety standards for stationary vehicle-mounted containers or covered transfers. -/
def vehicleContainerSafetyRulemakingWithinScope (applicableEdition
    coveredStationaryContainerUseOrTransfer : Prop) : Prop :=
  applicableEdition ∧ (coveredStationaryContainerUseOrTransfer)

/-- Section 41. Qualification chapter scope including site preparation. -/
def qualificationChapterApplies (applicableEdition contractorOrOwnerBuilder
    coveredWorkPropertyOnSite : Prop) : Prop :=
  applicableEdition ∧ (contractorOrOwnerBuilder ∧ coveredWorkPropertyOnSite)

/-- Section 42. Listed exemptions and electrical/gas carveback. -/
def qualificationChapterExemptionApplies (applicableEdition workInListedExemption
    gasOrElectricalInstallationWork miningOrTransmissionException : Prop) : Prop :=
  applicableEdition ∧ (workInListedExemption ∧ (¬ gasOrElectricalInstallationWork ∨
    miningOrTransmissionException))

/-- Section 44. Two bankruptcy-equivalent situations. -/
def bankruptcyEquivalentApplies (applicableEdition competentCourtInsolvencyWindingUp
    contractorCeasedBecauseInsolvent : Prop) : Prop :=
  applicableEdition ∧ (competentCourtInsolvencyWindingUp ∨ contractorCeasedBecauseInsolvent)

/-- Section 46. Licence requirement and prohibition on using unlicensed contractors. -/
def contractingLicenceViolation (applicableEdition actsAsOrHoldsOutAsContractor
    lacksCurrentAppropriateLicence usesUnlicensedContractorForWork : Prop) : Prop :=
  applicableEdition ∧ ((actsAsOrHoldsOutAsContractor ∧ lacksCurrentAppropriateLicence) ∨
    usesUnlicensedContractorForWork)

/-- Section 47. Public-body contractor prohibition subject to statutory or regulated exceptions. -/
def publicBodyContractingProhibited (applicableEdition publicBody statutoryOrPrescribedException :
    Prop) : Prop :=
  applicableEdition ∧ (publicBody ∧ ¬ statutoryOrPrescribedException)

/-- Section 48. Licence rule for owner-builder and related holding out. -/
def ownerBuilderLicenceViolation (applicableEdition actsAsOrHoldsOutAsOwnerBuilder
    lacksInForceLicence statutoryException : Prop) : Prop :=
  applicableEdition ∧ (actsAsOrHoldsOutAsOwnerBuilder ∧ lacksInForceLicence ∧ ¬ statutoryException)

/-- Section 49. Two owner-builder licence exceptions, with regulated installation carveback separately modeled. -/
def ownerBuilderLicenceExceptionApplies (applicableEdition qualifyingOrganizingContractor
    naturalPersonAndQualifyingPersonalOrFamilyProject : Prop) : Prop :=
  applicableEdition ∧ (qualifyingOrganizingContractor ∨
    naturalPersonAndQualifyingPersonalOrFamilyProject)

/-- Section 50. Cancellation route when applicant did not know of licence deficiency. -/
def unlicensedContractCancellationAvailable (applicableEdition noncontractorApplicant
    contractedForConstruction contractorLacksProperLicence applicantKnew : Prop) : Prop :=
  applicableEdition ∧ (noncontractorApplicant ∧ contractedForConstruction ∧
    contractorLacksProperLicence ∧ ¬ applicantKnew)

/-- Section 51. Application to Board for licence or amendment. -/
def boardLicenceApplicationRequired (applicableEdition seeksLicenceOrAmendment : Prop) : Prop :=
  applicableEdition ∧ (seeksLicenceOrAmendment)

/-- Section 51.1. Twelve-month examination bar for specified cancellations. -/
def recentCancellationBarsLicenceExamination (applicableEdition
    applicantOrRelevantOfficerLinkedToCancelledLicence cancellationWithinPrecedingTwelveMonths
    section109_6CommissionerDecision : Prop) : Prop :=
  applicableEdition ∧ (applicantOrRelevantOfficerLinkedToCancelledLicence ∧
    cancellationWithinPrecedingTwelveMonths ∧ section109_6CommissionerDecision)

/-- Section 52. Natural-person representative eligibility and qualifying conditions. -/
def guarantorQualificationAvailable (applicableEdition naturalPerson officerOrRegulatoryException
    meetsSection58AndRegulatoryConditions : Prop) : Prop :=
  applicableEdition ∧ (naturalPerson ∧ officerOrRegulatoryException ∧
    meetsSection58AndRegulatoryConditions)

/-- Section 52.1. One designated applicant and any required signatures. -/
def multipleGuarantorFilingComplies (applicableEdition multiplePotentialGuarantors
    designatedOneToFile regulationRequiresAllSign allSigned : Prop) : Prop :=
  applicableEdition ∧ (multiplePotentialGuarantors → designatedOneToFile ∧
    (regulationRequiresAllSign → allSigned))

/-- Section 52.2. Active field management, Board communications and designation if multiple guarantors. -/
def guarantorDutiesComply (applicableEdition ongoingActiveManagementInRecognizedField
    boardCommunicationsByResponsibleGuarantor multipleGuarantors oneDesignatedForCommunications :
    Prop) : Prop :=
  applicableEdition ∧ (ongoingActiveManagementInRecognizedField ∧
    boardCommunicationsByResponsibleGuarantor ∧ (multipleGuarantors →
    oneDesignatedForCommunications))


/-- Section 6.4. The caller selects signature or resumption as the applicable event. -/
def agreementTablingTimely (daysAfterApplicableEvent : Nat) : Prop :=
  daysAfterApplicableEvent ≤ 30

/-- Section 29. Both counts use a strict lower-than test and are alternatives. -/
def smallEntirelyResidentialBuilding (entirelyResidential : Prop) (floors dwellings : Nat) :
    Prop :=
  entirelyResidential ∧ (floors < 3 ∨ dwellings < 9)

/-- Section 29. The installation-specific override reaches exclusions under paragraphs 2 and 3. -/
def excludedBuildingInstallationStillCovered (applicableEdition buildingExcludedUnderParagraph2Or3
    electricalGasUseOrPetroleumEquipmentInstallation : Prop) : Prop :=
  applicableEdition ∧ buildingExcludedUnderParagraph2Or3 ∧
    electricalGasUseOrPetroleumEquipmentInstallation

/-- Section 49. The owner-builder exception does not authorize a natural person who is not a
    contractor to personally carry out the installation work specified in the second paragraph. -/
def personalInstallationWorkProhibited (applicableEdition naturalPerson
    personallyPerformsCoveredInstallationWork isContractor : Prop) : Prop :=
  applicableEdition ∧ naturalPerson ∧ personallyPerformsCoveredInstallationWork ∧ ¬ isContractor

end QuebecLaw.BuildingAct.Provisions001To082
