namespace QuebecLaw.HistoricalDisasterProtection.Provisions001To064

/-- P-38.1, s. 1. -/
def historicalDisasterDefinitionApplies
    (verifiedHistoricalApplicability : Prop) (grievousRealOrImminentEvent coveredSource qualifyingActualOrLikelyImpact : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (grievousRealOrImminentEvent ∧ coveredSource ∧ qualifyingActualOrLikelyImpact)

/-- P-38.1, s. 2. -/
def civilProtectionBureauConstituted (verifiedHistoricalApplicability : Prop) (bureauWithinPublicSecurityDepartment : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (bureauWithinPublicSecurityDepartment)

/-- P-38.1, s. 11. -/
def ministerDisasterPolicyMandateSatisfied
    (verifiedHistoricalApplicability : Prop) (policyDesignedAndProposed implementationAndCoordination : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (policyDesignedAndProposed ∧ implementationAndCoordination)

/-- P-38.1, s. 12. -/
def ministerEmergencyPlanningDutiesSatisfied
    (verifiedHistoricalApplicability : Prop) (riskAndResourceStudies nationalAndLocalPlanning populationInformed : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (riskAndResourceStudies ∧ nationalAndLocalPlanning ∧ populationInformed)

/-- P-38.1, s. 13. -/
def ministerRiskIdentificationRequirementAvailable
    (verifiedHistoricalApplicability : Prop) (coveredEntityRisks authorizedMinisterialRequirement : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredEntityRisks ∧ authorizedMinisterialRequirement)

/-- P-38.1, s. 13.1. -/
def requiredPlanResponsiblePersonNoticeDuty
    (verifiedHistoricalApplicability : Prop) (requiredPlan personResponsible disasterOccurred : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (requiredPlan ∧ personResponsible ∧ disasterOccurred)

/-- P-38.1, s. 14. -/
def ministerEmergencyCooperationAvailable
    (verifiedHistoricalApplicability : Prop) (interestedGovernmentOrOtherParty emergencyMeasuresPurpose : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (interestedGovernmentOrOtherParty ∧ emergencyMeasuresPurpose)

/-- P-38.1, s. 16. -/
def provincialEmergencyDecreeDurationCompliant
    (verifiedHistoricalApplicability : Prop) (governmentDecree : Bool) (disasterOccurred deemedNecessary noPriorMinisterialDecreeForCase : Prop) (days : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (disasterOccurred ∧
    deemedNecessary ∧ (if governmentDecree then days ≤ 30 else noPriorMinisterialDecreeForCase ∧ days ≤ 2))

/-- P-38.1, s. 17. -/
def archivedMunicipalEmergencyDecreeGate
    (verifiedHistoricalApplicability : Prop) (independentlyVerifiedCommencement localDisaster deemedNecessary councilActsOrMayorActsBecauseCouncilCannotActRapidly noPriorMunicipalDecreeForCase : Prop) (hours : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (independentlyVerifiedCommencement ∧
    localDisaster ∧ deemedNecessary ∧ councilActsOrMayorActsBecauseCouncilCannotActRapidly ∧ noPriorMunicipalDecreeForCase ∧ hours ≤ 24)

/-- P-38.1, s. 18. -/
def emergencyDecreeSelectedContentsCompliant
    (verifiedHistoricalApplicability : Prop) (natureAreaAndDurationSpecified emergencyMeasuresLeadNamed : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (natureAreaAndDurationSpecified ∧ emergencyMeasuresLeadNamed)

/-- P-38.1, s. 19. -/
def emergencyPlanImplementationRequirementAvailable
    (verifiedHistoricalApplicability : Prop) (validEmergencyDecree coveredPlanAndEntity : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (validEmergencyDecree ∧ coveredPlanAndEntity)

/-- P-38.1, s. 19(2). Both archive editions carry an undated commencement marker. -/
def archivedMinisterialTakeoverAvailable
    (verifiedHistoricalApplicability independentlyVerifiedSubsectionCommencement
      lawfulMunicipalDecreeUnderSection17 takeoverByMinisterialDecree : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ independentlyVerifiedSubsectionCommencement ∧
    lawfulMunicipalDecreeUnderSection17 ∧ takeoverByMinisterialDecree

/-- P-38.1, s. 20. -/
def emergencyCoordinationDuty (verifiedHistoricalApplicability : Prop) (stateOfEmergencyDecreed responsibleMinisterOrMayor : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (stateOfEmergencyDecreed ∧ responsibleMinisterOrMayor)

/-- P-38.1, s. 21. -/
def emergencyPropertyRequisitionGate
    (verifiedHistoricalApplicability : Prop) (properSection20Purpose necessityForSavingLivesOrAvertingInjuryOrUnsafeConditions ministerOrDelegate : Prop) (mayorOrDelegate priorMinisterialAuthorization : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (properSection20Purpose ∧
    necessityForSavingLivesOrAvertingInjuryOrUnsafeConditions ∧ (ministerOrDelegate ∨ (mayorOrDelegate ∧ priorMinisterialAuthorization)))

/-- P-38.1, s. 22. -/
def courtAuthorizedEmergencyOrderAvailable
    (verifiedHistoricalApplicability : Prop) (section21Actor qualifyingEmergencyOrder judgeOfCompetentCourtAuthorized : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (section21Actor ∧ qualifyingEmergencyOrder ∧ judgeOfCompetentCourtAuthorized)

/-- P-38.1, s. 23. -/
def archivedMunicipalEmergencyExtensionGate
    (verifiedHistoricalApplicability : Prop) (independentlyVerifiedCommencement validMunicipalEmergencyDecree protectionRequiresExtension : Prop) (governmentDecree : Bool) (firstMinisterialExtension : Prop) (days : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (independentlyVerifiedCommencement ∧
    validMunicipalEmergencyDecree ∧ protectionRequiresExtension ∧ (if governmentDecree then days ≤ 30 else firstMinisterialExtension ∧ days ≤ 2))

/-- P-38.1, s. 24. -/
def governmentEmergencyDecreeTablingTimely
    (verifiedHistoricalApplicability : Prop) (tabledByMinister : Prop) (assemblySittingDaysSinceDecree : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (tabledByMinister ∧ assemblySittingDaysSinceDecree ≤ 3)

/-- P-38.1, s. 25. -/
def emergencyTerminationByGovernmentAvailable (verifiedHistoricalApplicability : Prop) (validEmergencyUnder16Or17 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (validEmergencyUnder16Or17)

/-- P-38.1, s. 26. -/
def emergencyDecreeEffective (verifiedHistoricalApplicability : Prop) (chapterThreeDecreeAdopted : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (chapterThreeDecreeAdopted)

/-- P-38.1, s. 27. -/
def disasterPopulationPublicityDutySatisfied
    (verifiedHistoricalApplicability : Prop) (authorizedCommunicator rapidEffectivePublicityUsingBestAvailableMeans : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (authorizedCommunicator ∧ rapidEffectivePublicityUsingBestAvailableMeans)

/-- P-38.1, s. 28. -/
def emergencyChapterPriorityApplies (verifiedHistoricalApplicability : Prop) (incompatibleGeneralOrSpecialLegalProvision : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (incompatibleGeneralOrSpecialLegalProvision)

/-- P-38.1, s. 29. -/
def reliefFundDisasterDonationDistributionScope
    (verifiedHistoricalApplicability : Prop) (publicDonations personSufferedDisasterLossInQuebecOrElsewhere : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (publicDonations ∧ personSufferedDisasterLossInQuebecOrElsewhere)

/-- P-38.1, s. 30. -/
def reliefFundHasLegalPersonality (verifiedHistoricalApplicability : Prop) (isStatutoryReliefFund : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (isStatutoryReliefFund)

/-- P-38.1, s. 31. -/
def reliefFundLocationPublicationCompliant
    (verifiedHistoricalApplicability : Prop) (headOfficeSiteGovernmentDetermined locationOrChangePublished : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (headOfficeSiteGovernmentDetermined ∧ locationOrChangePublished)

/-- P-38.1, s. 32. -/
def reliefFundOrdinaryBoardCompositionCompliant
    (verifiedHistoricalApplicability : Prop) (ministerDesignees governmentAppointees firstGovernmentTermYears secondGovernmentTermYears : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (ministerDesignees = 1 ∧
    governmentAppointees = 2 ∧ firstGovernmentTermYears ≤ 5 ∧ secondGovernmentTermYears ≤ 5)

/-- P-38.1, s. 33. -/
def temporaryFundAdministratorReplacementAvailable (verifiedHistoricalApplicability : Prop) (administratorAbsentOrUnable : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (administratorAbsentOrUnable)

/-- P-38.1, s. 34. -/
def reliefFundQuorumSatisfied (verifiedHistoricalApplicability : Prop) (membersPresent : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (2 ≤ membersPresent)

/-- P-38.1, s. 35. -/
def reliefFundRecordAuthentic (verifiedHistoricalApplicability : Prop) (approvedMinutes certifiedByChairOrSecretary : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (approvedMinutes ∨ certifiedByChairOrSecretary)

/-- P-38.1, s. 36. -/
def reliefFundFiscalYearEnd (verifiedHistoricalApplicability : Prop) (month day : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (month = 3 ∧ day = 31)

/-- P-38.1, s. 37. -/
def reliefFundAnnualReportCoreDutiesSatisfied
    (verifiedHistoricalApplicability : Prop) (filedWithMinisterByJune30 audited coversPrecedingFiscalYear : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (filedWithMinisterByJune30 ∧ audited ∧ coversPrecedingFiscalYear)

/-- P-38.1, s. 38. -/
def governmentAssistanceProgramAvailable
    (verifiedHistoricalApplicability : Prop) (qualifyingLossOrAssistanceInDisasterOrRescue governmentConsidersAdvisable : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (qualifyingLossOrAssistanceInDisasterOrRescue ∧ governmentConsidersAdvisable)

/-- P-38.1, s. 40. -/
def disasterRegulationPlanStandardsPower
    (verifiedHistoricalApplicability : Prop) (regulationConcernsPlanPreparationContentUpdatingOrPublication : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (regulationConcernsPlanPreparationContentUpdatingOrPublication)

/-- P-38.1, s. 41. -/
def draftEmergencyRegulationPublicationTimely
    (verifiedHistoricalApplicability : Prop) (publishedInGazette : Prop) (daysBeforeAdoption : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (publishedInGazette ∧ 30 ≤ daysBeforeAdoption)

/-- P-38.1, s. 42. -/
def goodFaithRescueParticipantProtection
    (verifiedHistoricalApplicability : Prop) (classifiedParticipation goodFaith injuryResultedFromParticipation : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (classifiedParticipation ∧ goodFaith ∧ injuryResultedFromParticipation)

/-- P-38.1, s. 43. -/
def requisitionedPropertyOwnerIndemnityRequired
    (verifiedHistoricalApplicability : Prop) (ownerOfPropertyUsedOrRequisitionedUnder21 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (ownerOfPropertyUsedOrRequisitionedUnder21)

/-- P-38.1, s. 43.1. -/
def goodCitizenshipStatuteApplies
    (verifiedHistoricalApplicability : Prop) (gratuitousRescueAtAuthorizedRequest ministerEstablishedOrganizedOrApprovedRescueTraining : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (gratuitousRescueAtAuthorizedRequest ∨ ministerEstablishedOrganizedOrApprovedRescueTraining)

/-- P-38.1, s. 45. -/
def archivedMayorEmergencySpendingGate
    (verifiedHistoricalApplicability : Prop) (independentlyVerifiedCommencement implementsEmergencyMeasures expenditureOrContractNecessary : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (independentlyVerifiedCommencement ∧ implementsEmergencyMeasures ∧ expenditureOrContractNecessary)

/-- P-38.1, s. 46. -/
def municipalMinisterialImplementationAgreementAvailable
    (verifiedHistoricalApplicability : Prop) (municipalCouncil ministerAgreementRegardingActApplication : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (municipalCouncil ∧ ministerAgreementRegardingActApplication)

/-- P-38.1, s. 46.1. -/
def municipalCivilProtectionServiceEstablishmentAvailable
    (verifiedHistoricalApplicability : Prop) (localMunicipality establishingByByLaw : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (localMunicipality ∧ establishingByByLaw)

/-- P-38.1, s. 48. -/
def bureauStaffStrikeProhibited (verifiedHistoricalApplicability : Prop) (bureauStaffMember striking : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (bureauStaffMember ∧ striking)

/-- P-38.1, s. 49. -/
def emergencyParticipationRetaliationProhibited
    (verifiedHistoricalApplicability : Prop) (employeeParticipatedAtAuthorizedRequest coveredAdverseEmploymentAction motivatedByEmergencyParticipation : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (employeeParticipatedAtAuthorizedRequest ∧
    coveredAdverseEmploymentAction ∧ motivatedByEmergencyParticipation)

/-- P-38.1, s. 50. -/
def officialEmergencyObstructionProhibited
    (verifiedHistoricalApplicability : Prop) (ministerMayorOrAuthorizedPerson performingOfficialFunctions hindered : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (ministerMayorOrAuthorizedPerson ∧ performingOfficialFunctions ∧ hindered)

/-- P-38.1, s. 51. -/
def ministerStatutoryInquiryAvailable
    (verifiedHistoricalApplicability : Prop) (matterWithinActOrRegulations ministerOrDesignatedPerson : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (matterWithinActOrRegulations ∧ ministerOrDesignatedPerson)

/-- P-38.1, s. 52. -/
def contraventionOrIncitementFineWithinCap
    (verifiedHistoricalApplicability : Prop) (coveredContraventionOrIncitement : Prop) (naturalPerson : Bool) (fineDollars : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredContraventionOrIncitement ∧ fineDollars ≤ (if naturalPerson then 1000 else 10000))

/-- P-38.1, s. 54. -/
def historicStaffTransferApplies (verifiedHistoricalApplicability : Prop) (civilProtectionStaffOn1980September1 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (civilProtectionStaffOn1980September1)

/-- P-38.1, s. 57. -/
def consolidatedRevenueFundingApplies
    (verifiedHistoricalApplicability : Prop) (expenditureUnderChapterThreeOrFive otherCoveredExpenditureIn1979Through1981FiscalPeriods : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (expenditureUnderChapterThreeOrFive ∨ otherCoveredExpenditureIn1979Through1981FiscalPeriods)

/-- P-38.1, s. 58. -/
def priorCivilProtectionAgreementContinues
    (verifiedHistoricalApplicability : Prop) (agreementUnderP33 replacedByAgreementUnderP381 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (agreementUnderP33 ∧ ¬ replacedByAgreementUnderP381)

/-- P-38.1, s. 59. -/
def historicalMinisterResponsible (verifiedHistoricalApplicability : Prop) (ministerOfPublicSecurity : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (ministerOfPublicSecurity)

end QuebecLaw.HistoricalDisasterProtection.Provisions001To064
