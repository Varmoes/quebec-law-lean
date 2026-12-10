namespace QuebecLaw.PublicTransitAuthorities.Provisions058To114

/-- S-30.01, s. 55. -/
def advisoryCommitteeMayStudyReferredMatter (boardReferredMatter : Prop) : Prop :=
  boardReferredMatter

/-- S-30.01, s. 56. -/
def advisoryCommitteeSizeSatisfied (members : Nat) : Prop :=
  3 ≤ members ∧ members ≤ 7

/-- S-30.01, s. 57. -/
def advisoryCommitteeMeetingPublicDutySatisfied (meetingPublic : Prop) : Prop :=
  meetingPublic

/-- S-30.01, s. 58. -/
def committeeMeetingNoticeTimely (daysBeforeMeeting : Nat) (publishedUnder60point1 : Prop) : Prop :=
  2 ≤ daysBeforeMeeting ∧ publishedUnder60point1

/-- S-30.01, s. 59. -/
def committeeInternalManagementAuthority
    (concerningCommitteeFunctionsOrInternalManagement : Prop) : Prop :=
  concerningCommitteeFunctionsOrInternalManagement

/-- S-30.01, s. 60. -/
def technicalCommitteeGovernanceSatisfied
    (boardDeterminesComposition operation mandate : Prop) : Prop :=
  boardDeterminesComposition ∧ operation ∧ mandate

/-- S-30.01, s. 60.1. -/
def transitPublicNoticePublicationChannelSatisfied
    (onAuthorityWebsite inNewspaperDistributedInTerritory : Prop) : Prop :=
  onAuthorityWebsite ∨ inNewspaperDistributedInTerritory

/-- S-30.01, s. 61. -/
def directorGeneralInitialTermWithinLimit (years : Nat) : Prop :=
  years ≤ 5

/-- S-30.01, s. 62. -/
def directorGeneralConditionsDeterminedByBoard
    (remunerationFixed benefitsFixed otherConditionsFixed : Prop) : Prop :=
  remunerationFixed ∧ benefitsFixed ∧ otherConditionsFixed

/-- S-30.01, s. 63. -/
def directorGeneralEmploymentRestrictionsSatisfied
    (fullTime otherRemuneratedOccupation expressPermission : Prop) : Prop :=
  fullTime ∧ (otherRemuneratedOccupation → expressPermission)

/-- S-30.01, s. 64. -/
def directorGeneralOfficeIncompatibleWithBoardMembership (holdsCoveredBoardOffice : Prop) : Prop :=
  holdsCoveredBoardOffice

/-- S-30.01, s. 65. -/
def directorGeneralResourceManagementDelegationGate
    (powerUnderItemTwo employeeUnderDirectorGeneral : Prop) : Prop :=
  powerUnderItemTwo ∧ employeeUnderDirectorGeneral

/-- S-30.01, s. 66. -/
def directorGeneralBoardMeetingAttendanceRequired (meetingOfBoard : Prop) : Prop :=
  meetingOfBoard

/-- S-30.01, s. 67. -/
def directorGeneralTemporaryReplacementRequired (absent unableToAct refusesToAct : Prop) : Prop :=
  absent ∨ unableToAct ∨ refusesToAct

/-- S-30.01, s. 68. -/
def directorGeneralVacancyAppointmentTimely (daysAfterVacancy : Nat) : Prop :=
  daysAfterVacancy ≤ 60

/-- S-30.01, s. 69. -/
def transitStaffAppointmentPlanSatisfied
    (compliesWithBoardStaffingPlan compliesWithBoardStandards : Prop) : Prop :=
  compliesWithBoardStaffingPlan ∧ compliesWithBoardStandards

/-- S-30.01, s. 70. -/
def transitEmployeeConflictForfeitureGate
    (coveredConflictingInterest acquisitionByGiftOrSuccession renouncedOrDisposedPromptly : Prop) : Prop :=
  coveredConflictingInterest ∧ ¬ (acquisitionByGiftOrSuccession ∧ renouncedOrDisposedPromptly)

/-- S-30.01, s. 71. -/
def transitEmployeeReliefFundApprovalSatisfied (reliefFund amfApproved : Prop) : Prop :=
  reliefFund → amfApproved

/-- S-30.01, s. 72. -/
def transitEmployeeDisciplineBoardVoteSatisfied (supportingVotes votesCast : Nat) : Prop :=
  0 < votesCast ∧ supportingVotes ≤ votesCast ∧ 2 * votesCast ≤ 3 * supportingVotes

/-- S-30.01, s. 73. -/
def transitEmploymentComplaintTimely
    (writtenComplaint filedWithLabourTribunal : Prop) (daysAfterNotification : Nat) : Prop :=
  writtenComplaint ∧ filedWithLabourTribunal ∧ daysAfterNotification ≤ 30

/-- S-30.01, s. 74. -/
def transitEmploymentTribunalRuleApplicable
    (listedLabourRule necessaryAdaptationsMade : Prop) : Prop :=
  listedLabourRule ∧ necessaryAdaptationsMade

/-- S-30.01, s. 75. -/
def transitEmploymentLostSalaryIndemnityWithinLimit (indemnity salaryOtherwiseReceived : Nat) : Prop :=
  indemnity ≤ salaryOtherwiseReceived

/-- S-30.01, s. 76. -/
def transitSuspensionDisciplineRulesApply
    (workingDays : Nat) (within12MonthsAfterLongUnpaidSuspension : Prop) : Prop :=
  20 < workingDays ∨ within12MonthsAfterLongUnpaidSuspension

/-- S-30.01, s. 77. -/
def accruedTransitEmploymentBenefitTransferAvailable
    (coveredEmploymentChange benefitInPriorPlanOrFund retraiteQuebecConditionsMet : Prop) : Prop :=
  coveredEmploymentChange ∧ benefitInPriorPlanOrFund ∧ retraiteQuebecConditionsMet

/-- S-30.01, s. 78. -/
def transitServiceLinkWithinMetropolitanAuthority
    (listedMetropolitanTransitAuthority agreementAllowsLink : Prop) : Prop :=
  listedMetropolitanTransitAuthority → agreementAllowsLink

/-- S-30.01, s. 78.1. -/
def transitPlanRequirementsSatisfied
    (identifiesOfferedTransit meetsMetropolitanStandardsAndObjectives amendedPeriodicallyAccordingToAgreement : Prop) : Prop :=
  identifiesOfferedTransit ∧
    meetsMetropolitanStandardsAndObjectives ∧ amendedPeriodicallyAccordingToAgreement

/-- S-30.01, s. 79. -/
def ordinaryLineDecisionEffectiveDay (publicationDay : Nat) (laterBoardDay : Option Nat) : Nat :=
  laterBoardDay.elim (publicationDay + 15) (max (publicationDay + 15))

/-- S-30.01, s. 80. -/
def transitAuthorityPermitInterventionTimely (daysAfterNotice : Nat) : Prop :=
  daysAfterNotice ≤ 30

/-- S-30.01, s. 81. -/
def ordinaryTransitCarrierContractAvailable
    (busPermitHolderOrSchoolCarrier adaptedMobilityService : Prop) : Prop :=
  busPermitHolderOrSchoolCarrier ∧ ¬ adaptedMobilityService

/-- S-30.01, s. 82. -/
def publicInterestTransitServiceContractAvailable
    (publicInterestLegalPerson authorizedTransitOperator qualifyingServices : Prop) : Prop :=
  publicInterestLegalPerson ∧ authorizedTransitOperator ∧ qualifyingServices

/-- S-30.01, s. 83. -/
def adaptedNonBusServiceTaxiRestrictionSatisfied
    (servicesIntendedForDisabledPersons busOrMinibus statutoryTaxi : Prop) : Prop :=
  (servicesIntendedForDisabledPersons ∧ ¬ busOrMinibus) → statutoryTaxi

/-- S-30.01, s. 84. -/
def wholeSchoolServiceCentreTerritoryMayBeServed
    (coveredStudentTransportContract territoryPartlyWithinAuthority : Prop) : Prop :=
  coveredStudentTransportContract ∧ territoryPartlyWithinAuthority

/-- S-30.01, s. 85. -/
def charterOrShuttleAuthorityAvailable (charteredTouristService shuttleService : Prop) : Prop :=
  charteredTouristService ∨ shuttleService

/-- S-30.01, s. 86. -/
def transitCommercialActivityAuthority (commercialActivityRelatedToTransitEnterprise : Prop) : Prop :=
  commercialActivityRelatedToTransitEnterprise

/-- S-30.01, s. 87. -/
def transitHighwayWorksAgreementGate
    (agreementWithHighwayMaintenanceResponsible facilitatesLinesOrRoutes : Prop) : Prop :=
  agreementWithHighwayMaintenanceResponsible ∧ facilitatesLinesOrRoutes

/-- S-30.01, s. 88. -/
def externalTransportPromotionOrSupportAvailable
    (servicesNotOperatedByAuthority promotesOrSupportsService : Prop) : Prop :=
  servicesNotOperatedByAuthority ∧ promotesOrSupportsService

/-- S-30.01, s. 89. -/
def transitSubsidiaryAcquisitionGate
    (furthersMission controlledAsSection92point0point8Requires : Prop) : Prop :=
  furthersMission ∧ controlledAsSection92point0point8Requires

/-- S-30.01, s. 89.1. -/
def sharedTransitNonprofitFormationGate
    (numberOfAuthorities : Nat) (principalPurposeProvidesGoodsAndServicesNeededForMission : Prop) : Prop :=
  2 ≤ numberOfAuthorities ∧ principalPurposeProvidesGoodsAndServicesNeededForMission

/-- S-30.01, s. 90. -/
def transitFareCommencementDelaySatisfied
    (outsideNamedExcludedAuthorities exceptionalCircumstancesDecision reasonsPublished : Prop) (daysAfterPublication : Nat) : Prop :=
  outsideNamedExcludedAuthorities ∧
    (30 ≤ daysAfterPublication ∨ (exceptionalCircumstancesDecision ∧ reasonsPublished ∧ 10 ≤ daysAfterPublication))

/-- S-30.01, s. 91. -/
def foundTransitPropertyOwnershipPasses
    (foundOnAuthorityImmovableOrRollingStock claimPeriodExpired claimedWithin15Days : Prop) : Prop :=
  foundOnAuthorityImmovableOrRollingStock ∧ claimPeriodExpired ∧ ¬ claimedWithin15Days

/-- S-30.01, s. 92. -/
def transitExpropriationAvailable
    (propertyNeededForMission budgetAdoptingCityAuthorized expropriationActRequirementsSatisfied : Prop) : Prop :=
  propertyNeededForMission ∧ budgetAdoptingCityAuthorized ∧ expropriationActRequirementsSatisfied

/-- S-30.01, s. 92.0.1. -/
def transitPreemptionMayBeExercised
    (withinBylawTerritory publicBodyOwns registeredNotice higherPriorityRightsRespected : Prop) : Prop :=
  withinBylawTerritory ∧ ¬ publicBodyOwns ∧ registeredNotice ∧ higherPriorityRightsRespected

/-- S-30.01, s. 92.0.2. -/
def transitPreemptionBylawContentsSatisfied
    (establishesTerritory specifiesAcquisitionPurposes : Prop) : Prop :=
  establishesTerritory ∧ specifiesAcquisitionPurposes

/-- S-30.01, s. 92.0.3. -/
def transitPreemptionNoticeTermWithinLimit (years : Nat) : Prop :=
  years ≤ 10

/-- S-30.01, s. 92.0.4. -/
def transitPreemptionAlienationNullityGate
    (subjectToAuthorityNotice proposedAlienation statutoryBuyerException noticeOfIntentNotified : Prop) : Prop :=
  subjectToAuthorityNotice ∧
    proposedAlienation ∧ ¬ statutoryBuyerException ∧ ¬ noticeOfIntentNotified

/-- S-30.01, s. 92.0.5. -/
def transitPreemptionExerciseNoticeTimely (daysAfterAlienationNotice : Nat) : Prop :=
  daysAfterAlienationNotice ≤ 60

/-- S-30.01, s. 92.0.6. -/
def transitPreemptionPaymentTimely (daysAfterAcquisitionNotice : Nat) : Prop :=
  daysAfterAcquisitionNotice ≤ 60

/-- S-30.01, s. 92.0.7. -/
def transitPreemptionNegotiationCostCompensationRequired
    (authorityExercises recipientWasProspectiveBuyer reasonableNegotiationExpenses : Prop) : Prop :=
  authorityExercises ∧ recipientWasProspectiveBuyer ∧ reasonableNegotiationExpenses

/-- S-30.01, s. 92.0.8. -/
def transitConstructionParticipationAuthorized
    (coveredProject governmentAuthorized governmentConditionsMet specialPartnerOrShareholderWithThirdPerson : Prop) : Prop :=
  coveredProject ∧
    governmentAuthorized ∧ governmentConditionsMet ∧ specialPartnerOrShareholderWithThirdPerson

/-- S-30.01, s. 92.0.9. -/
def transitAdjacentProjectSiteCondition
    (ownedByAuthorityOrSubsidiary adjacentOrSeparatedOnlyByPublicHighway notNeededForSharedTransitInfrastructure : Prop) : Prop :=
  ownedByAuthorityOrSubsidiary ∧
    adjacentOrSeparatedOnlyByPublicHighway ∧ notNeededForSharedTransitInfrastructure

/-- S-30.01, s. 92.0.10. -/
def transitManagementCorporationSubscriptionWithinCap
    (subscriptionDollars : Nat) (providesFinancingOrSurety : Prop) : Prop :=
  subscriptionDollars ≤ 100 ∧ ¬ providesFinancingOrSurety

/-- S-30.01, s. 92.0.11. -/
def transitJointDevelopmentOrdinarySelectionSatisfied
    (publicCallForProjects meetsGovernmentTermsAndCriteria : Prop) : Prop :=
  publicCallForProjects ∧ meetsGovernmentTermsAndCriteria

/-- S-30.01, s. 92.0.12. -/
def transitInfrastructureLayoutMandateAvailable
    (authorizedProject requiresInfrastructureLayout forObtainingProjectSuppliesServicesOrWorks : Prop) : Prop :=
  authorizedProject ∧ requiresInfrastructureLayout ∧ forObtainingProjectSuppliesServicesOrWorks

/-- S-30.01, s. 92.0.13. -/
def transitJointProjectAgreementContentsSatisfied
    (setsRevenueDistribution setsScopeBudgetCalendar setsInternalManagement setsDisputeMechanism : Prop) : Prop :=
  setsRevenueDistribution ∧
    setsScopeBudgetCalendar ∧ setsInternalManagement ∧ setsDisputeMechanism

/-- S-30.01, s. 92.0.14. -/
def transitProjectOnlyExpropriationBar (necessarySolelyForCoveredConstructionProject : Prop) : Prop :=
  necessarySolelyForCoveredConstructionProject

end QuebecLaw.PublicTransitAuthorities.Provisions058To114
