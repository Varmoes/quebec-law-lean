namespace QuebecLaw.MetropolitanTransportAuthority.Provisions053To104

/-- A-33.3, s. 52. -/
def concurrentTransitBoardMembershipProhibited
    (authorityBoardFunctions coveredOtherTransitBoardFunctions : Prop) : Prop :=
  authorityBoardFunctions ∧ coveredOtherTransitBoardFunctions

/-- A-33.3, s. 53. -/
def ordinaryBoardMemberConflictResponseSatisfied
    (coveredConflict specialStatutoryException writtenDisclosure abstainsFromDiscussionAndDecision : Prop) : Prop :=
  (coveredConflict ∧
    ¬ specialStatutoryException) → writtenDisclosure ∧ abstainsFromDiscussionAndDecision

/-- A-33.3, s. 54. -/
def boardAbsenceCreatesVacancy (bylawAbsenceThresholdMet specifiedCircumstancesMet : Prop) : Prop :=
  bylawAbsenceThresholdMet ∧ specifiedCircumstancesMet

/-- A-33.3, s. 55. -/
def municipalCouncilMemberBoardTermEnds
    (authorityBoardMember wasMunicipalCouncilMember ceasesMunicipalCouncilMembership : Prop) : Prop :=
  authorityBoardMember ∧ wasMunicipalCouncilMember ∧ ceasesMunicipalCouncilMembership

/-- A-33.3, s. 56. -/
def requiredIndependentBoardCommitteesSatisfied
    (governanceEthicsAndPersonnelCommittee auditCommittee projectCommittee allMembersIndependent : Prop) : Prop :=
  governanceEthicsAndPersonnelCommittee ∧
    auditCommittee ∧ projectCommittee ∧ allMembersIndependent

/-- A-33.3, s. 57. -/
def projectMonitoringCommitteeVerificationSatisfied
    (reviewedContractManagementPolicyCompliance : Prop) : Prop :=
  reviewedContractManagementPolicyCompliance

/-- A-33.3, s. 58. -/
def userServicePolicyFollowUpSatisfied
    (formulatedDirections submittedDirections followedUp consideredMunicipalCharacteristics : Prop) : Prop :=
  formulatedDirections ∧ submittedDirections ∧ followedUp ∧ consideredMunicipalCharacteristics

/-- A-33.3, s. 59. -/
def authorityInternalBylawPostingSatisfied
    (madeInternalManagementBylaw postedOnWebsite : Prop) : Prop :=
  madeInternalManagementBylaw → postedOnWebsite

/-- A-33.3, s. 60. -/
def annualActivityMeetingNoticeTimely
    (daysBeforeMeeting : Nat) (placeDateTimePostedOnWebsite : Prop) : Prop :=
  30 ≤ daysBeforeMeeting ∧ placeDateTimePostedOnWebsite

/-- A-33.3, s. 61. -/
def authorityBoardQuorumMet (present total : Nat) (chairOrReplacementPresent : Prop) : Prop :=
  total < 2 * present ∧ present ≤ total ∧ chairOrReplacementPresent

/-- A-33.3, s. 62. -/
def authorityBoardOrdinaryMajorityMet (supportingVotes presentMembers : Nat) : Prop :=
  presentMembers < 2 * supportingVotes ∧ supportingVotes ≤ presentMembers

/-- A-33.3, s. 63. -/
def authorityMinutesAuthentic (approvedByBoard certifiedByChairOrAuthorizedPerson : Prop) : Prop :=
  approvedByBoard ∧ certifiedByChairOrAuthorizedPerson

/-- A-33.3, s. 64. -/
def authorityDocumentSigningGate (signedByChair signedByBylawAuthorizedPersonnel : Prop) : Prop :=
  signedByChair ∨ signedByBylawAuthorizedPersonnel

/-- A-33.3, s. 65. -/
def authorityComplaintPolicyDutySatisfied
    (adoptedPolicyForComplaintsAboutMissionActivities : Prop) : Prop :=
  adoptedPolicyForComplaintsAboutMissionActivities

/-- A-33.3, s. 66. -/
def authoritySeniorOfficerDesignationSatisfied
    (boardDesignated designatedFromAuthorityEmployees : Prop) : Prop :=
  boardDesignated ∧ designatedFromAuthorityEmployees

/-- A-33.3, s. 67. -/
def authorityEmployeeStaffingAppointmentSatisfied (compliedWithAuthorityStaffingPlan : Prop) : Prop :=
  compliedWithAuthorityStaffingPlan

/-- A-33.3, s. 68. -/
def authorityHumanResourcesEqualOpportunityObjectiveSatisfied
    (modelPromotesEqualEmploymentOpportunity : Prop) : Prop :=
  modelPromotesEqualEmploymentOpportunity

/-- A-33.3, s. 69. -/
def authorityEthicsCodeApprovalAndPostingSatisfied
    (boardApproved postedOnAuthorityWebsite : Prop) : Prop :=
  boardApproved ∧ postedOnAuthorityWebsite

/-- A-33.3, s. 70. -/
def authorityCivilDefenceCoverageGate
    (coveredEmployeeOrBoardMember suedByThirdPerson forActInFunctions grossOrSeparablePersonalFault : Prop) : Prop :=
  coveredEmployeeOrBoardMember ∧
    suedByThirdPerson ∧ forActInFunctions ∧ ¬ grossOrSeparablePersonalFault

/-- A-33.3, s. 71. -/
def authorityFiscalYearEndMonthAndDay : Nat × Nat :=
  (12, 31)

/-- A-33.3, s. 72. -/
def authorityFinancingPolicyTargetsSatisfied
    (includesFareRevenueTargets includesFinancingTermsForFareInnovations : Prop) : Prop :=
  includesFareRevenueTargets ∧ includesFinancingTermsForFareInnovations

/-- A-33.3, s. 73. -/
def specialFinanceTermsMunicipalConsultationSatisfied
    (establishesItemSevenSpecialTerms concernedMunicipalitiesConsultedFirst : Prop) : Prop :=
  establishesItemSevenSpecialTerms → concernedMunicipalitiesConsultedFirst

/-- A-33.3, s. 74. -/
def authorityFinancingPolicyApprovalSatisfied
    (communityApproves communityPreviouslyConsultedSaintJerome : Prop) : Prop :=
  communityApproves ∧ communityPreviouslyConsultedSaintJerome

/-- A-33.3, s. 75. -/
def authorityBudgetFilingDutySatisfied
    (consistentWithPolicy sentToCommunityAndMinister postedAtThatTime byNovemberFifteenth : Prop) : Prop :=
  consistentWithPolicy ∧ sentToCommunityAndMinister ∧ postedAtThatTime ∧ byNovemberFifteenth

/-- A-33.3, s. 76. -/
def authorityBudgetEstimatesBalanced (estimatedExpenditures estimatedRevenues : Nat) : Prop :=
  estimatedExpenditures ≤ estimatedRevenues

/-- A-33.3, s. 77. -/
def authorityBudgetSurplusAndDeficitRecognitionSatisfied
    (creditedExpectedCurrentAndAvailableSurpluses chargedPreviousAndExpectedCurrentDeficits : Prop) : Prop :=
  creditedExpectedCurrentAndAvailableSurpluses ∧ chargedPreviousAndExpectedCurrentDeficits

/-- A-33.3, s. 78. -/
def specialTransitDevelopmentFundAuthorized
    (fundFinancesDevelopmentAndImprovementOfSharedTransit : Prop) : Prop :=
  fundFinancesDevelopmentAndImprovementOfSharedTransit

/-- A-33.3, s. 79. -/
def authorityFareSalesAreFinancingRevenue
    (collectedFromSharedTransportationTicketSales : Prop) : Prop :=
  collectedFromSharedTransportationTicketSales

/-- A-33.3, s. 80. -/
def standardizedValueContributionInCentsFraction (standardizedValueDollars : Nat) : Nat × Nat :=
  (standardizedValueDollars, 100)

/-- A-33.3, s. 81. -/
def municipalServiceAgreementContributionGate
    (sectionEightAgreement municipalityWithinJurisdiction conformsToFinancingPolicy : Prop) : Prop :=
  sectionEightAgreement ∧ municipalityWithinJurisdiction ∧ conformsToFinancingPolicy

/-- A-33.3, s. 82. -/
def municipalServiceContributionsMeetThreshold
    (totalContributions indexedReferenceThreshold : Nat) : Prop :=
  indexedReferenceThreshold ≤ totalContributions

/-- A-33.3, s. 83. -/
def metropolitanInfrastructureContributionGate
    (expenditureOnDesignatedMetropolitanAsset qualifyingMunicipalContribution : Prop) : Prop :=
  expenditureOnDesignatedMetropolitanAsset ∧ qualifyingMunicipalContribution

/-- A-33.3, s. 84. -/
def reservedLaneContributionGate
    (operationOrManagementOfCoveredLane qualifyingMunicipalContribution : Prop) : Prop :=
  operationOrManagementOfCoveredLane ∧ qualifyingMunicipalContribution

/-- A-33.3, s. 84.1. -/
def transportationDuesMayFundNewAgreementService
    (newSharedTransportService resultsFromSectionEightAgreement lawfulTransportationDues : Prop) : Prop :=
  newSharedTransportService ∧ resultsFromSectionEightAgreement ∧ lawfulTransportationDues

/-- A-33.3, s. 85. -/
def authorityLoanApprovalGate
    (temporaryLoan capitalProjectWithGovernmentAssistance municipalAffairsMinisterAuthorized financeMinisterAuthorized : Prop) : Prop :=
  (¬ temporaryLoan ∧
    municipalAffairsMinisterAuthorized ∧ financeMinisterAuthorized) ∨ (temporaryLoan ∧ (capitalProjectWithGovernmentAssistance → financeMinisterAuthorized))

/-- A-33.3, s. 86. -/
def authorityBondSaleMethodSatisfied
    (soldByStatutoryAdjudication agreementSaleAuthorizedByFinanceMinister : Prop) : Prop :=
  soldByStatutoryAdjudication ∨ agreementSaleAuthorizedByFinanceMinister

/-- A-33.3, s. 87. -/
def authoritySecurityRegistrationDivisionApplies
    (subjectToRegistrationUnderIssueTerms : Prop) : Prop :=
  subjectToRegistrationUnderIssueTerms

/-- A-33.3, s. 88. -/
def authoritySecuritiesPresumedSound (securityIssuedByAuthority : Prop) : Prop :=
  securityIssuedByAuthority

/-- A-33.3, s. 90. -/
def authoritySuretyMinisterialAuthorizationRequired (obligationDollars : Nat) : Prop :=
  100000 ≤ obligationDollars

/-- A-33.3, s. 91. -/
def authorityBudgetControlBylawSatisfiesAvailabilityDuty
    (adoptedControlMonitoringBylaw guaranteesFundsBeforeExpenditureApproval : Prop) : Prop :=
  adoptedControlMonitoringBylaw ∧ guaranteesFundsBeforeExpenditureApproval

/-- A-33.3, s. 91.1. -/
def authorityExpenditureDecisionWithoutEffect
    (decisionAuthorizesExpenditure fundsAvailableUnderBylaw : Prop) : Prop :=
  decisionAuthorizesExpenditure ∧ ¬ fundsAvailableUnderBylaw

/-- A-33.3, s. 92. -/
def memberMunicipalityGuaranteesAuthorityObligations
    (localMunicipalityTerritoryWithinJurisdiction : Prop) : Prop :=
  localMunicipalityTerritoryWithinJurisdiction

/-- A-33.3, s. 93. -/
def municipalityMayTaxToPayAuthority
    (localMunicipalityWithinJurisdiction paysSumsOwedToAuthority basedOnTaxableImmovables : Prop) : Prop :=
  localMunicipalityWithinJurisdiction ∧ paysSumsOwedToAuthority ∧ basedOnTaxableImmovables

/-- A-33.3, s. 94. -/
def centralMunicipalityPaysAgglomerationContribution
    (contributionRequired localMunicipalityInAgglomeration : Prop) : Prop :=
  contributionRequired ∧ localMunicipalityInAgglomeration

/-- A-33.3, s. 95. -/
def shoreAgreementMunicipalSupportSatisfied
    (supportingMunicipalities municipalitiesOnShore : Nat) : Prop :=
  0 < municipalitiesOnShore ∧
    supportingMunicipalities ≤ municipalitiesOnShore ∧ 2 * municipalitiesOnShore ≤ 3 * supportingMunicipalities

/-- A-33.3, s. 96. -/
def municipalTariffAgainstAuthorityBarred
    (tariffUnderMunicipalTaxationAct244point1Through244point10 chargedAgainstAuthority : Prop) : Prop :=
  tariffUnderMunicipalTaxationAct244point1Through244point10 ∧ chargedAgainstAuthority

/-- A-33.3, s. 97. -/
def immovableTransferDutiesActExcluded (transferMadeToAuthority : Prop) : Prop :=
  transferMadeToAuthority

/-- A-33.3, s. 97.1. -/
def coordinationZoneSelectionConsiderationsSatisfied
    (metropolitanPlanConsidered saintJeromeCountyPlanApplicable countyPlanConsidered : Prop) : Prop :=
  metropolitanPlanConsidered ∧ (saintJeromeCountyPlanApplicable → countyPlanConsidered)

/-- A-33.3, s. 97.2. -/
def transportDuesWorkThresholdInSnapshot (workValueDollars : Nat) : Prop :=
  954496 < workValueDollars

/-- A-33.3, s. 97.3. -/
def transportDuesBylawCoreSubjectsSatisfied
    (zonesEstablished rateSet floorAreaMethodSpecified valuationElementsListed : Prop) : Prop :=
  zonesEstablished ∧ rateSet ∧ floorAreaMethodSpecified ∧ valuationElementsListed

/-- A-33.3, s. 97.4. -/
def transportDuesBylawOrdinaryCommencementSatisfied
    (priorRequiredConsultations websitePosted newspaperPublished : Prop) (daysAfterPublication : Nat) : Prop :=
  priorRequiredConsultations ∧ websitePosted ∧ newspaperPublished ∧ 15 ≤ daysAfterPublication

end QuebecLaw.MetropolitanTransportAuthority.Provisions053To104
