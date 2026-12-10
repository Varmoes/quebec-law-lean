namespace QuebecLaw.MobiliteInfraQuebec.Provisions036To070

/-- M-36.1, s. 36. -/
def roadProjectWebsitePublicationTimely
    (publishedRelevantPublicInformation : Prop) (daysAfterAgreementOrSendingNotice : Nat) : Prop :=
  publishedRelevantPublicInformation ∧ daysAfterAgreementOrSendingNotice ≤ 30

/-- M-36.1, s. 37. -/
def municipalRoadDocumentationTransferSatisfied
    (providedCopiesOfHeldPlansAndDocuments : Prop) (daysAfterReceivingNotice : Nat) : Prop :=
  providedCopiesOfHeldPlansAndDocuments ∧ daysAfterReceivingNotice ≤ 30

/-- M-36.1, s. 38. -/
def occupationWithoutMunicipalAgreementMayStart
    (noAgreement occupationConformsToNoticeAndDocuments : Prop) (daysAfterNoticeReceipt daysRequired : Nat) : Prop :=
  noAgreement ∧ occupationConformsToNoticeAndDocuments ∧ daysRequired ≤ daysAfterNoticeReceipt

/-- M-36.1, s. 39. -/
def roadReconfigurationNetworkDutiesSatisfied
    (overallFunctionMaintained includesBorderingNetworks integrationEnabled : Prop) : Prop :=
  overallFunctionMaintained ∧ includesBorderingNetworks ∧ integrationEnabled

/-- M-36.1, s. 40. -/
def municipalWorksInspectionOpportunitySatisfied
    (projectedDatesCommunicated inspectionAllowedBeforeAcceptance reasonableInspectionPeriod alternativePeriodAgreed : Prop) (availableDaysAfterCompletion : Nat) : Prop :=
  projectedDatesCommunicated ∧
    inspectionAllowedBeforeAcceptance ∧ reasonableInspectionPeriod ∧ (15 ≤ availableDaysAfterCompletion ∨ alternativePeriodAgreed)

/-- M-36.1, s. 41. -/
def finalTrafficManagementPlanSubmissionTimely
    (planSubmittedToMunicipality : Prop) (daysBeforeCompletion : Nat) : Prop :=
  planSubmittedToMunicipality ∧ 15 ≤ daysBeforeCompletion

/-- M-36.1, s. 42. -/
def postAcceptanceRoadRestorationTimely
    (ceasedOccupation restoredUnmodifiedRoads : Prop) (daysAfterAcceptance : Nat) : Prop :=
  ceasedOccupation ∧ restoredUnmodifiedRoads ∧ daysAfterAcceptance ≤ 30

/-- M-36.1, s. 43. -/
def finalRoadWorksRecordTransmissionSatisfied
    (certifiedFinalPlans certifiedEngineerCertificate certifiedConditionDesignAndWorksDocuments : Prop) (monthsAfterCompletion : Nat) : Prop :=
  certifiedFinalPlans ∧
    certifiedEngineerCertificate ∧ certifiedConditionDesignAndWorksDocuments ∧ monthsAfterCompletion ≤ 6

/-- M-36.1, s. 44. -/
def municipalNetworkAdaptedRoadDutiesApply (listedNetwork ownedByMunicipality : Prop) : Prop :=
  listedNetwork ∧ ownedByMunicipality

/-- M-36.1, s. 45. -/
def nonmunicipalUtilityAlterationConsentRequired
    (alteringPublicUtilityEquipment utilityIsMunicipal : Prop) : Prop :=
  alteringPublicUtilityEquipment ∧ ¬ utilityIsMunicipal

/-- M-36.1, s. 46. -/
def immovableSaleConsiderationEarmarked (coveredSaleConsideration : Prop) : Prop :=
  coveredSaleConsideration

/-- M-36.1, s. 47. -/
def substitutePublicBodyProjectMandate
    (actsInPlaceOfAuthorizedBody onCoveredConstructionProject : Prop) : Prop :=
  actsInPlaceOfAuthorizedBody ∧ onCoveredConstructionProject

/-- M-36.1, s. 48. -/
def constructionProjectExcludedFromDivisionOne
    (constructionUnderSectionFourSecondParagraphItemThree : Prop) : Prop :=
  constructionUnderSectionFourSecondParagraphItemThree

/-- M-36.1, s. 49. -/
def mobiliEmployeeAppointmentPlanSatisfied (appointedConsistentlyWithStaffingPlan : Prop) : Prop :=
  appointedConsistentlyWithStaffingPlan

/-- M-36.1, s. 50. -/
def mobiliEmployeeDefenceDuty
    (employee suedByThirdParty actOrOmissionInFunctions grossFault : Prop) : Prop :=
  employee ∧ suedByThirdParty ∧ actOrOmissionInFunctions ∧ ¬ grossFault

/-- M-36.1, s. 51. -/
def mobiliEmployeeMustDivestInheritedOrGiftConflict
    (employee directOrIndirectConflictingInterest devolvesByGiftOrSuccession : Prop) : Prop :=
  employee ∧ directOrIndirectConflictingInterest ∧ devolvesByGiftOrSuccession

/-- M-36.1, s. 52. -/
def mobiliOutsidePaidWorkPermissionGate
    (expressWrittenCeoPermission establishedUnlikelyConflict : Prop) : Prop :=
  expressWrittenCeoPermission ∧ establishedUnlikelyConflict

/-- M-36.1, s. 53. -/
def mobiliBargainingUnitUsesEnumeratedClass
    (employeesWithinLabourCode personnelClassListedInSection53 : Prop) : Prop :=
  employeesWithinLabourCode ∧ personnelClassListedInSection53

/-- M-36.1, s. 54. -/
def mobiliBargainingUnitStructureSatisfied
    (personnelClasses certifiedAssociations applicableCollectiveAgreements : Nat) : Prop :=
  personnelClasses ≤ 1 ∧ certifiedAssociations ≤ 1 ∧ applicableCollectiveAgreements ≤ 1

/-- M-36.1, s. 55. -/
def mobiliPersonnelClassDisputeWithinTribunalScope
    (disputedInclusionOrExclusionOfMobiliPersonnel : Prop) : Prop :=
  disputedInclusionOrExclusionOfMobiliPersonnel

/-- M-36.1, s. 56. -/
def mobiliLoanRequiresGovernmentAuthorization
    (outstandingAfterLoan governmentLimit : Nat) (excludedIntragroupTransaction : Prop) : Prop :=
  governmentLimit < outstandingAfterLoan ∧ ¬ excludedIntragroupTransaction

/-- M-36.1, s. 57. -/
def mobiliGovernmentFinanceSupportAuthorized
    (governmentTermsMet agencyOrSubsidiary qualifyingGuaranteeOrMinisterialAdvance : Prop) : Prop :=
  governmentTermsMet ∧ agencyOrSubsidiary ∧ qualifyingGuaranteeOrMinisterialAdvance

/-- M-36.1, s. 58. -/
def mobiliFiscalYearEndMonthAndDay : Nat × Nat :=
  (3, 31)

/-- M-36.1, s. 59. -/
def mobiliAnnualFinancialReportsSubmitted
    (sentToMinisterBySeptember30 providesRequiredAgencyAndSubsidiaryInformation : Prop) : Prop :=
  sentToMinisterBySeptember30 ∧ providesRequiredAgencyAndSubsidiaryInformation

/-- M-36.1, s. 60. -/
def mobiliAnnualReportsTablingTimely (daysAfterReceiptOrResumption : Nat) : Prop :=
  daysAfterReceiptOrResumption ≤ 30

/-- M-36.1, s. 61. -/
def mobiliAuditAndReportDutySatisfied
    (annualAudit completedAdditionalAuditsOrdered reportAccompaniesStatementsAndManagementReport : Prop) : Prop :=
  annualAudit ∧ completedAdditionalAuditsOrdered ∧ reportAccompaniesStatementsAndManagementReport

/-- M-36.1, s. 62. -/
def mobiliMinisterInformationDutyTriggered
    (ministerRequestsAgencyOrSubsidiaryInformation : Prop) : Prop :=
  ministerRequestsAgencyOrSubsidiaryInformation

/-- M-36.1, s. 63. -/
def mobiliAlternateLandPlanningDeadlineAvailable
    (entrustedComplexProject concernsPlanningOrExecution deadlineUnderNamedPlanningSections : Prop) : Prop :=
  entrustedComplexProject ∧ concernsPlanningOrExecution ∧ deadlineUnderNamedPlanningSections

/-- M-36.1, s. 64. -/
def mobiliFormerBodyHandoffRequired
    (entrustedSectionFourResponsibilityOrSectionFiveFunction formerBodyHoldsRelevantInformation : Prop) : Prop :=
  entrustedSectionFourResponsibilityOrSectionFiveFunction ∧ formerBodyHoldsRelevantInformation

/-- M-36.1, s. 65. -/
def mobiliPredecessorContinuesExpropriation
    (entrustedResponsibilityOrFunction existingExpropriation governmentalTransferOfResponsibility : Prop) : Prop :=
  entrustedResponsibilityOrFunction ∧
    existingExpropriation ∧ ¬ governmentalTransferOfResponsibility

/-- M-36.1, s. 66. -/
def mobiliTenderStaysWithInitiatingBody
    (tenderInProgressWhenProjectEntrusted contractNotYetEntered mobiliSuspendedOrCancelled : Prop) : Prop :=
  tenderInProgressWhenProjectEntrusted ∧ contractNotYetEntered ∧ ¬ mobiliSuspendedOrCancelled

/-- M-36.1, s. 67. -/
def mobiliReplacesExistingProjectClient
    (entrustedResponsibilityOrFunction coveredProjectContract governmentException : Prop) : Prop :=
  entrustedResponsibilityOrFunction ∧ coveredProjectContract ∧ ¬ governmentException

/-- M-36.1, s. 68. -/
def mobiliEnvironmentAuthorizationTransfersAutomatically
    (planningOrExecutionEntrustedUnderSectionFour authorizationIssuedUnderEnvironmentQualityActForProject : Prop) : Prop :=
  planningOrExecutionEntrustedUnderSectionFour ∧
    authorizationIssuedUnderEnvironmentQualityActForProject

/-- M-36.1, s. 69. -/
def mobiliBuiltOrAcquiredAssetAlienationRequiresAuthorization
    (holderIsCoveredBody acquiredOrBuiltByMobili : Prop) (valueDollars : Nat) : Prop :=
  holderIsCoveredBody ∧ acquiredOrBuiltByMobili ∧ 25000 < valueDollars

end QuebecLaw.MobiliteInfraQuebec.Provisions036To070
