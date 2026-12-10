import Std

namespace QuebecLaw.PublicEducation.Provisions451To500

/-- I-13.3, s. 258.0.2. -/
def centreReporterIdentityDisclosure (verifiedApplicableVersion : Prop)
    (consented toYouthProtectionDirector toPoliceForceConcerned : Prop) : Prop :=
  verifiedApplicableVersion ∧ (consented ∨ toYouthProtectionDirector ∨ toPoliceForceConcerned)

/-- I-13.3, s. 258.0.3. -/
def centrePersonnelValuesDuty (verifiedApplicableVersion : Prop)
    (coveredPersonnelOrServiceProvider democraticValues quebecValuesIncludingEquality stateLaicity : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredPersonnelOrServiceProvider → democraticValues ∧ quebecValuesIncludingEquality ∧ stateLaicity)

/-- I-13.3, s. 258.0.4. -/
def centreReligiousSymbolBan (verifiedApplicableVersion : Prop)
    (coveredPersonnelAtWork directorExercisingFunctions regularProviderOnPremises providingServicesToStudents studentTransportDriver : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredPersonnelAtWork ∨ directorExercisingFunctions ∨ ((regularProviderOnPremises ∨ providingServicesToStudents) ∧ ¬ studentTransportDriver))

/-- I-13.3, s. 258.0.5. -/
def centrePremisesFaceRequirement (verifiedApplicableVersion : Prop)
    (onSchoolOrCentrePremises requiredStudentContact faceUncovered healthRequiresCover handicapRequiresCover functionsOrTasksRequireCover : Prop) : Prop :=
  verifiedApplicableVersion ∧ (onSchoolOrCentrePremises → requiredStudentContact → faceUncovered ∨ healthRequiresCover ∨ handicapRequiresCover ∨ functionsOrTasksRequireCover)

/-- I-13.3, s. 258.1. -/
def centreJudicialRecordEntry (verifiedApplicableVersion : Prop)
    (conviction pardon pendingCharge subsistingCourtOrder : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((conviction ∧ ¬ pardon) ∨ pendingCharge ∨ subsistingCourtOrder)

/-- I-13.3, s. 258.2. -/
def centreJudicialRecordUse (verifiedApplicableVersion : Prop)
    (studentSafetyAndWellBeingPurpose accessRestrictedToQualifiedPersons : Prop) : Prop :=
  verifiedApplicableVersion ∧ (studentSafetyAndWellBeingPurpose ∧ accessRestrictedToQualifiedPersons)

/-- I-13.3, s. 258.3. -/
def centreJudicialCheckFramework (verifiedApplicableVersion : Prop)
    (bothMinistersAgree setsQuebecPoliceVerificationProcedure : Prop) : Prop :=
  verifiedApplicableVersion ∧ (bothMinistersAgree ∧ setsQuebecPoliceVerificationProcedure)

/-- I-13.3, s. 258.4. -/
def centreVerificationGuide (verifiedApplicableVersion : Prop)
    (prepared distributed coversBehaviourVerificationPeriod : Prop) : Prop :=
  verifiedApplicableVersion ∧ (prepared ∧ distributed ∧ coversBehaviourVerificationPeriod)

/-- I-13.3, s. 259. -/
def centreEmployerScope (verifiedApplicableVersion : Prop)
    (requiredPersonnel personnelForCoveredProgramsUnderAnotherMinister : Prop) : Prop :=
  verifiedApplicableVersion ∧ (requiredPersonnel ∧ ¬ personnelForCoveredProgramsUnderAnotherMinister)

/-- I-13.3, s. 260. -/
def centreOperationalPersonnelAuthority (verifiedApplicableVersion : Prop)
    (requiredForServiceCentreOperation underDirectorGeneral : Prop) : Prop :=
  verifiedApplicableVersion ∧ (requiredForServiceCentreOperation → underDirectorGeneral)

/-- I-13.3, s. 261. -/
def centreStaffAssignmentFactors (verifiedApplicableVersion : Prop)
    (staffingRequirementsSubmitted requirementsTakenIntoAccount : Prop) : Prop :=
  verifiedApplicableVersion ∧ (staffingRequirementsSubmitted → requirementsTakenIntoAccount)

/-- I-13.3, s. 261.0.1. -/
def centrePrehireJudicialCheck (verifiedApplicableVersion : Prop)
    (coveredRole declared verified noRelevantRecord : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredRole → declared ∧ verified ∧ noRelevantRecord)

/-- I-13.3, s. 261.0.2. -/
def centreRequestedJudicialDeclaration (verifiedApplicableVersion : Prop)
    (coveredIncumbent requested declarationSent : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredIncumbent → requested → declarationSent)

/-- I-13.3, s. 261.0.3. -/
def centreReasonableGroundsDeclaration (verifiedApplicableVersion : Prop)
    (coveredIncumbent reasonableGrounds requested sent : Prop) (daysAfterRequest : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredIncumbent → reasonableGrounds → requested ∧ sent ∧ daysAfterRequest ≤ 10)

/-- I-13.3, s. 261.0.4. -/
def centreRecordChangeNotice (verifiedApplicableVersion : Prop)
    (coveredIncumbent notifiedOfChange informedCentre : Prop) (daysAfterNotification : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredIncumbent → notifiedOfChange → informedCentre ∧ daysAfterNotification ≤ 10)

/-- I-13.3, s. 261.0.5. -/
def centreJudicialVerificationExchange (verifiedApplicableVersion : Prop)
    (verificationUnderSubdivision informationForVerification : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verificationUnderSubdivision ∧ informationForVerification)

/-- I-13.3, s. 261.0.6. -/
def centreRecordDeclarationForm (verifiedApplicableVersion : Prop)
    (statesVerificationAuthority statesInformationExchangeAuthority : Prop) : Prop :=
  verifiedApplicableVersion ∧ (statesVerificationAuthority ∧ statesInformationExchangeAuthority)

/-- I-13.3, s. 261.0.7. -/
def centreRelevantRecordMinisterialNotice (verifiedApplicableVersion : Prop)
    (teachingLicenceHolder recordConcludedRelevant informedMinister : Prop) : Prop :=
  verifiedApplicableVersion ∧ (teachingLicenceHolder → recordConcludedRelevant → informedMinister)

/-- I-13.3, s. 261.1. -/
def universityTrainingAgreementScope (verifiedApplicableVersion : Prop)
    (centreAndUniversity trainingOrMentoring : Prop) : Prop :=
  verifiedApplicableVersion ∧ (centreAndUniversity ∧ trainingOrMentoring)

/-- I-13.3, s. 261.1.1. -/
def centrePrehireBehaviourCheck (verifiedApplicableVersion : Prop)
    (coveredProspectiveRole checked noCoveredThreateningBehaviour : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredProspectiveRole → checked ∧ noCoveredThreateningBehaviour)

/-- I-13.3, s. 261.1.1.1. -/
def centreIncumbentFunctionsDeclaration (verifiedApplicableVersion : Prop)
    (coveredIncumbent requested declarationOfSpecifiedFunctionsSent : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredIncumbent → requested → declarationOfSpecifiedFunctionsSent)

/-- I-13.3, s. 261.1.2. -/
def centreShareBehaviourInformation (verifiedApplicableVersion : Prop)
    (qualifyingRequester requested heldAndRequired provided : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingRequester → requested → heldAndRequired → provided)

/-- I-13.3, s. 261.1.3. -/
def centreFindingFunctionsDeclaration (verifiedApplicableVersion : Prop)
    (coveredIncumbent findingOfThreateningBehaviourInFunctions declaredCurrentFunctions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredIncumbent → findingOfThreateningBehaviourInFunctions → declaredCurrentFunctions)

/-- I-13.3, s. 262. -/
def centreTeacherMisconductReport (verifiedApplicableVersion : Prop)
    (employeeInExerciseOfFunctions reasonableGroundsForCoveredMisconduct reportedToMinisterWithoutDelay : Prop) : Prop :=
  verifiedApplicableVersion ∧ (employeeInExerciseOfFunctions → reasonableGroundsForCoveredMisconduct → reportedToMinisterWithoutDelay)

/-- I-13.3, s. 263. -/
def centrePriorDisciplineProtection (verifiedApplicableVersion : Prop)
    (coveredDiscipline legalInstrumentBarsConsiderationOfPriorMeasureForSuchBehaviour : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredDiscipline → ¬ legalInstrumentBarsConsiderationOfPriorMeasureForSuchBehaviour)

/-- I-13.3, s. 264. -/
def appointAdultEducationLead (verifiedApplicableVersion : Prop)
    (providesAdultEducation appointedResponsiblePerson : Prop) : Prop :=
  verifiedApplicableVersion ∧ (providesAdultEducation → appointedResponsiblePerson)

/-- I-13.3, s. 265. -/
def appointAdaptedEducationLead (verifiedApplicableVersion : Prop)
    (appointedResponsiblePerson : Prop) : Prop :=
  verifiedApplicableVersion ∧ (appointedResponsiblePerson)

/-- I-13.3, s. 266. -/
def centrePropertyAcquisitionOrLeaseScope (verifiedApplicableVersion : Prop)
    (requiredForCentreOrItsEducationalInstitutions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (requiredForCentreOrItsEducationalInstitutions)

/-- I-13.3, s. 266.1. -/
def centreImmovableUseCancellation (verifiedApplicableVersion : Prop)
    (centreImmovableUseContract threateningConductDuringUse cancellationNoticeReceived : Prop) : Prop :=
  verifiedApplicableVersion ∧ (centreImmovableUseContract ∧ threateningConductDuringUse ∧ cancellationNoticeReceived)

/-- I-13.3, s. 267. -/
def centreJointAgreementParty (verifiedApplicableVersion : Prop)
    (anotherCentre educationalInstitution municipality territorialCommunityOrganization : Prop) : Prop :=
  verifiedApplicableVersion ∧ (anotherCentre ∨ educationalInstitution ∨ municipality ∨ territorialCommunityOrganization)

/-- I-13.3, s. 268. -/
def centrePremisesContractFormalities (verifiedApplicableVersion : Prop)
    (coveredEnterpriseOrServicesContract written includesFaceTermAndExceptions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredEnterpriseOrServicesContract → written ∧ includesFaceTermAndExceptions)

/-- I-13.3, s. 270. -/
def centrePropertyInsuranceScope (verifiedApplicableVersion : Prop)
    (propertyOfCentre : Prop) : Prop :=
  verifiedApplicableVersion ∧ (propertyOfCentre)

/-- I-13.3, s. 272. -/
def centreImmovableAuthorization (verifiedApplicableVersion : Prop)
    (coveredAcquisitionDismembermentHypothecOrDemolition ministerAuthorized : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredAcquisitionDismembermentHypothecOrDemolition → ministerAuthorized)

/-- I-13.3, s. 272.1. -/
def centreProjectCostAuthorization (verifiedApplicableVersion : Prop)
    (coveredProject assetMaintenance ministerAuthorized : Prop) (estimatedCost regulatoryThreshold : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredProject → ¬ assetMaintenance → regulatoryThreshold < estimatedCost → ministerAuthorized)

/-- I-13.3, s. 272.2. -/
def gratuitousMunicipalTransferDemand (verifiedApplicableVersion : Prop)
    (forSchoolOrCentreConstructionOrExpansion statutoryProcessMet requiresBuilding : Prop) : Prop :=
  verifiedApplicableVersion ∧ (forSchoolOrCentreConstructionOrExpansion ∧ statutoryProcessMet ∧ ¬ requiresBuilding)

/-- I-13.3, s. 272.3. -/
def schoolSpaceAnnualForecast (verifiedApplicableVersion : Prop)
    (overlappingMunicipality sentCompliantAnnualForecast : Prop) : Prop :=
  verifiedApplicableVersion ∧ (overlappingMunicipality → sentCompliantAnnualForecast)

/-- I-13.3, s. 272.4. -/
def draftSchoolSpacePlanContent (verifiedApplicableVersion : Prop)
    (sectorDelimited requiredCharacteristicsIncluded minimumAreaIncluded prescribedCharacteristicsIncluded : Prop) : Prop :=
  verifiedApplicableVersion ∧ (sectorDelimited ∧ requiredCharacteristicsIncluded ∧ minimumAreaIncluded ∧ prescribedCharacteristicsIncluded)

/-- I-13.3, s. 272.5. -/
def municipalSchoolSpaceDraftOpinion (verifiedApplicableVersion : Prop)
    (coveredCouncil receivedDraft sentOpinion : Prop) (daysAfterReceipt : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredCouncil → receivedDraft → sentOpinion ∧ daysAfterReceipt ≤ 45)

/-- I-13.3, s. 272.6. -/
def adoptSchoolSpacePlan (verifiedApplicableVersion : Prop)
    (periodHasExpired adopted sentToCoveredMunicipalities : Prop) : Prop :=
  verifiedApplicableVersion ∧ (periodHasExpired → adopted ∧ sentToCoveredMunicipalities)

/-- I-13.3, s. 272.7. -/
def deemedMunicipalSchoolSpaceApproval (verifiedApplicableVersion : Prop)
    (coveredCouncil resolutionWithin45Days : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredCouncil ∧ ¬ resolutionWithin45Days)

/-- I-13.3, s. 272.8. -/
def submitSchoolSpacePlan (verifiedApplicableVersion : Prop)
    (municipalDecisionsComplete submittedToMinister : Prop) : Prop :=
  verifiedApplicableVersion ∧ (municipalDecisionsComplete → submittedToMinister)

/-- I-13.3, s. 272.9. -/
def schoolSpacePlanEffective (verifiedApplicableVersion : Prop)
    (ministerApproved : Prop) (approvalDate effectiveDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (ministerApproved ∧ effectiveDate = approvalDate)

/-- I-13.3, s. 272.10. -/
def singleMunicipalityDefaultTransfer (verifiedApplicableVersion : Prop)
    (onlyOneMunicipality noAlternativeAgreement : Prop) (matchingImmovableInSector transferWithinTwoYears : Prop) : Prop :=
  verifiedApplicableVersion ∧ (onlyOneMunicipality → noAlternativeAgreement → matchingImmovableInSector ∧ transferWithinTwoYears)

/-- I-13.3, s. 272.11. -/
def acceptedBuildingValue (verifiedApplicableVersion : Prop)
    (acceptedImmovableWithBuilding paidMarketValueDeterminedByMandatedCharteredAppraiser : Prop) : Prop :=
  verifiedApplicableVersion ∧ (acceptedImmovableWithBuilding → paidMarketValueDeterminedByMandatedCharteredAppraiser)

/-- I-13.3, s. 272.12. -/
def schoolCentreSubstituteAcquisitionScope (verifiedApplicableVersion : Prop)
    (transferDeadlineExpired immovableInQualifyingTerritoryAndSector : Prop) : Prop :=
  verifiedApplicableVersion ∧ (transferDeadlineExpired ∧ immovableInQualifyingTerritoryAndSector)

/-- I-13.3, s. 272.13. -/
def exceptionalMunicipalTransferOrder (verifiedApplicableVersion : Prop)
    (superiorForceLossOrDeterioration seriousHealthOrSafetyReasons : Prop) : Prop :=
  verifiedApplicableVersion ∧ (superiorForceLossOrDeterioration ∨ seriousHealthOrSafetyReasons)

/-- I-13.3, s. 272.14. -/
def cancelMunicipalTransferObligation (verifiedApplicableVersion : Prop)
    (circumstancesWarrant : Prop) : Prop :=
  verifiedApplicableVersion ∧ (circumstancesWarrant)

/-- I-13.3, s. 272.15. -/
def offerMunicipalityReturnedImmovable (verifiedApplicableVersion : Prop)
    (municipalityTransferredOrReimbursed centreDecidesToDivest gratuitousOfferMade : Prop) : Prop :=
  verifiedApplicableVersion ∧ (municipalityTransferredOrReimbursed → centreDecidesToDivest → gratuitousOfferMade)

end QuebecLaw.PublicEducation.Provisions451To500
