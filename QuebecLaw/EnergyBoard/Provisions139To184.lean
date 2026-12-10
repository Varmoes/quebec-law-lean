namespace QuebecLaw.EnergyBoard.Provisions139To184

/-- R-6.01, s. 85.8. -/
def reliabilitySanctionGuideDuty (verifiedApplicableVersion : Prop)
    (coordinatorSubmittedGuideOnNoncomplianceSanctionCriteria : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coordinatorSubmittedGuideOnNoncomplianceSanctionCriteria)

/-- R-6.01, s. 85.9. -/
def reliabilityStandardObservationDuty (verifiedApplicableVersion : Prop)
    (coveredMandatedBodyFindsApparentNoncompliance reportsFindingsAfterObservationPeriod : Prop) (daysForObservations : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredMandatedBodyFindsApparentNoncompliance → 20 ≤ daysForObservations ∧ reportsFindingsAfterObservationPeriod)

/-- R-6.01, s. 85.10. -/
def reliabilityDailySanctionGate (verifiedApplicableVersion : Prop)
    (entityGivenOpportunityToBeHeard boardFindsNoncompliance dueDateSet : Prop) (dailyDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (entityGivenOpportunityToBeHeard ∧ boardFindsNoncompliance ∧ dueDateSet ∧ dailyDollars ≤ 500000)

/-- R-6.01, s. 85.11. -/
def reliabilityPenaltyDepositDuty (verifiedApplicableVersion : Prop)
    (coveredFinancialPenaltyCollected depositedInSeparateAccount : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredFinancialPenaltyCollected → depositedInSeparateAccount)

/-- R-6.01, s. 85.12. -/
def reliabilityCompliancePlanOrderGate (verifiedApplicableVersion : Prop)
    (entityFailsToComplyWithReliabilityStandard : Prop) : Prop :=
  verifiedApplicableVersion ∧ (entityFailsToComplyWithReliabilityStandard)

/-- R-6.01, s. 85.12.1. -/
def urgentReliabilityCorrectiveMeasuresGate (verifiedApplicableVersion : Prop)
    (inspectionOrInquiryRevealsNoncompliance standardBreachSeriouslyCompromisesTransmissionReliability : Prop) : Prop :=
  verifiedApplicableVersion ∧ (inspectionOrInquiryRevealsNoncompliance ∧ standardBreachSeriouslyCompromisesTransmissionReliability)

/-- R-6.01, s. 85.13. -/
def coordinatorRegisterAndStandardDuties (verifiedApplicableVersion : Prop)
    (submittedSubjectEntityRegisterForApproval fulfilledAdoptedReliabilityStandardDuties : Prop) : Prop :=
  verifiedApplicableVersion ∧ (submittedSubjectEntityRegisterForApproval ∧ fulfilledAdoptedReliabilityStandardDuties)

/-- R-6.01, s. 85.14. -/
def auxiliaryCarrierDefinition (verifiedApplicableVersion : Prop)
    (ownerOrOperatorOfSystemOrFacility connectedToElectricPowerCarrierSystem ableToServeThirdParty : Prop) (capacityKV : Nat) : Prop :=
  verifiedApplicableVersion ∧ (ownerOrOperatorOfSystemOrFacility ∧ 44 ≤ capacityKV ∧ connectedToElectricPowerCarrierSystem ∧ ableToServeThirdParty)

/-- R-6.01, s. 85.15. -/
def auxiliaryCarrierNegotiationDuty (verifiedApplicableVersion : Prop)
    (requestFromElectricPowerCarrier auxiliaryCarrierNegotiates contractConcluded
      contractSubmittedForApproval : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((requestFromElectricPowerCarrier → auxiliaryCarrierNegotiates) ∧
    (contractConcluded → contractSubmittedForApproval))

/-- R-6.01, s. 85.16. -/
def interestedPartyContractTermsRequestGate (verifiedApplicableVersion : Prop)
    (noCarrierAgreement requestedByInterestedParty : Prop) : Prop :=
  verifiedApplicableVersion ∧ (noCarrierAgreement ∧ requestedByInterestedParty)

/-- R-6.01, s. 85.17. -/
def regieContractTermsDuty (verifiedApplicableVersion : Prop)
    (approvalRefused requestUnderSection85Point16 fixesFairReasonableTerms : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((approvalRefused ∨ requestUnderSection85Point16) → fixesFairReasonableTerms)

/-- R-6.01, s. 85.18. -/
def serviceContractDecisionChangeGate (verifiedApplicableVersion : Prop)
    (requestByParty affectedClientsGivenOpportunityForObservations regieConsidersChangeAppropriate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (requestByParty ∧ affectedClientsGivenOpportunityForObservations ∧ regieConsidersChangeAppropriate)

/-- R-6.01, s. 85.19. -/
def accessibleCarrierDefinition (verifiedApplicableVersion : Prop)
    (ownsOrOperatesTransmissionSystem ownsOrOperatesFacility : Prop) (facilityCapacityKV : Nat) : Prop :=
  verifiedApplicableVersion ∧ (ownsOrOperatesTransmissionSystem ∨ (ownsOrOperatesFacility ∧ 44 ≤ facilityCapacityKV))

/-- R-6.01, s. 85.20. -/
def connectionApplicationDuty (verifiedApplicableVersion : Prop)
    (coveredConnectionApplication submittedToElectricPowerCarrier inConformityWithRatesAndConditions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredConnectionApplication → submittedToElectricPowerCarrier ∧ inConformityWithRatesAndConditions)

/-- R-6.01, s. 85.21. -/
def connectionEconomicAnalysisDuty (verifiedApplicableVersion : Prop)
    (connectionApplication jointAnalysisConducted analysisSubmittedToRegie : Prop) : Prop :=
  verifiedApplicableVersion ∧ (connectionApplication → jointAnalysisConducted ∧ analysisSubmittedToRegie)

/-- R-6.01, s. 85.22. -/
def connectionAuthorizationDuty (verifiedApplicableVersion : Prop)
    (connectionChosen carrierObtainsSection73Authorization : Prop) : Prop :=
  verifiedApplicableVersion ∧ (connectionChosen → carrierObtainsSection73Authorization)

/-- R-6.01, s. 85.23. -/
def authorizedConnectionOpenAccessDuty (verifiedApplicableVersion : Prop)
    (authorizedConnectionUsesAccessibleCarrierFacilities openAccessEnsured agreementNegotiatedUnderDivisionII : Prop) : Prop :=
  verifiedApplicableVersion ∧ (authorizedConnectionUsesAccessibleCarrierFacilities → openAccessEnsured ∧ agreementNegotiatedUnderDivisionII)

/-- R-6.01, s. 85.40. -/
def energyEfficiencyDefinitionsCrossReference (verifiedApplicableVersion : Prop)
    (chapterInterpretation usesEnvironmentMinistryActSection10Point5Definitions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (chapterInterpretation → usesEnvironmentMinistryActSection10Point5Definitions)

/-- R-6.01, s. 85.41. -/
def distributorEfficiencySubmissionDuty (verifiedApplicableVersion : Prop)
    (coveredProgramMeasureInvestmentOrAmendment electricPowerDistributor submittedToRegie : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredProgramMeasureInvestmentOrAmendment ∧ ¬ electricPowerDistributor → submittedToRegie)

/-- R-6.01, s. 85.44. -/
def annualDistributionVolumesStatementDuty (verifiedApplicableVersion : Prop)
    (energyDistributor filedStatementOfApplicablePriorYearVolumes : Prop) (filedByMarch31 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (energyDistributor → filedStatementOfApplicablePriorYearVolumes ∧ filedByMarch31)

/-- R-6.01, s. 86. -/
def rateOrServiceComplaintsChapterScope (verifiedApplicableVersion : Prop)
    (complaintConcernsApplicationOfRateOrServiceCondition : Prop) : Prop :=
  verifiedApplicableVersion ∧ (complaintConcernsApplicationOfRateOrServiceCondition)

/-- R-6.01, s. 87. -/
def complaintProcedureApprovalDuty (verifiedApplicableVersion : Prop)
    (coveredCarrierOrDistributor establishesExaminationProcedure submitsForRegieApproval : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredCarrierOrDistributor → establishesExaminationProcedure ∧ submitsForRegieApproval)

/-- R-6.01, s. 88. -/
def complaintProcedurePublicationDuty (verifiedApplicableVersion : Prop)
    (coveredCarrierOrDistributor publishedByRegieDeadline indicatesFilingLocation : Prop) (numberOfNewspapersDistributedInServedTerritory : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredCarrierOrDistributor → publishedByRegieDeadline ∧ indicatesFilingLocation ∧ 2 ≤ numberOfNewspapersDistributedInServedTerritory)

/-- R-6.01, s. 89. -/
def annualComplaintPamphletDuty (verifiedApplicableVersion : Prop)
    (coveredCarrierOrDistributor annualCustomerPamphletSent describesProcedureAndRegieProceeding : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredCarrierOrDistributor → annualCustomerPamphletSent ∧ describesProcedureAndRegieProceeding)

/-- R-6.01, s. 90. -/
def complaintHandlingDuties (verifiedApplicableVersion : Prop)
    (requestedHelp helpProvided opportunityForObservations clearlyUnfoundedOrVexatious dismissedOnSummaryExamination : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((requestedHelp → helpProvided) ∧ opportunityForObservations ∧ (clearlyUnfoundedOrVexatious → dismissedOnSummaryExamination))

/-- R-6.01, s. 91. -/
def complaintDecisionNotificationDuty (verifiedApplicableVersion : Prop)
    (written includesReasons indicatesRegieRecourse notifiedWithin60DaysOrApprovedPeriod : Prop) : Prop :=
  verifiedApplicableVersion ∧ (written ∧ includesReasons ∧ indicatesRegieRecourse ∧ notifiedWithin60DaysOrApprovedPeriod)

end QuebecLaw.EnergyBoard.Provisions139To184
