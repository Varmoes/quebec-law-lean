namespace QuebecLaw.MetropolitanTransitNetwork.Provisions001To054

/-- R-25.01, s. 1. -/
def alternativeNameNoticeGate (copyOfResolutionSentToEnterpriseRegistrar : Prop) : Prop :=
  copyOfResolutionSentToEnterpriseRegistrar

/-- R-25.01, s. 2. -/
def networkPropertyAvailableForObligation (networkProperty networkObligation : Prop) : Prop :=
  networkProperty ∧ networkObligation

/-- R-25.01, s. 3. -/
def withinNetworkTerritory
    (inMontrealMetropolitanCommunity inKahnawakeReserve inSaintJerome : Prop) : Prop :=
  inMontrealMetropolitanCommunity ∨ inKahnawakeReserve ∨ inSaintJerome

/-- R-25.01, s. 4. -/
def headOfficeChangeNoticeGate (gazettePublication simultaneousWebsitePosting : Prop) : Prop :=
  gazettePublication ∧ simultaneousWebsitePosting

/-- R-25.01, s. 5. -/
def exclusiveSuburbanTrainOperationScope
    (withinNetworkTerritory suburbanTrainSharedTransportEnterprise : Prop) : Prop :=
  withinNetworkTerritory ∧ suburbanTrainSharedTransportEnterprise

/-- R-25.01, s. 6. -/
def collaborationDutyTriggered
    (requestedByRegionalAuthority sharedTransportationPlanningDevelopmentSupportOrPromotion : Prop) : Prop :=
  requestedByRegionalAuthority ∧ sharedTransportationPlanningDevelopmentSupportOrPromotion

/-- R-25.01, s. 7. -/
def ministerAuthorizationRequiredToAlienate
    (specificallyGrantedFunding : Prop) (valueCents : Nat) : Prop :=
  specificallyGrantedFunding ∧ 2500000 < valueCents

/-- R-25.01, s. 8. -/
def alienationReportEntryRequired (alienatedInPriorSixMonths : Prop) (valueCents : Nat) : Prop :=
  alienatedInPriorSixMonths ∧ 1000000 < valueCents

/-- R-25.01, s. 8.0.1. -/
def subsidiaryAcquisitionOrEstablishmentGate
    (carriesOutMission controlledUnderSectionEightOne : Prop) : Prop :=
  carriesOutMission ∧ controlledUnderSectionEightOne

/-- R-25.01, s. 8.1. -/
def constructionPartnershipAuthorizationGate
    (governmentAuthorized governmentConditionsMet immovableConstructionProject : Prop) : Prop :=
  governmentAuthorized ∧ governmentConditionsMet ∧ immovableConstructionProject

/-- R-25.01, s. 8.2. -/
def constructionAuthorizationContributionGate
    (contributionLimitedToQualifyingImmovableRights : Prop) (providesFinancingOrSuretyship : Bool) : Prop :=
  contributionLimitedToQualifyingImmovableRights ∧ providesFinancingOrSuretyship = false

/-- R-25.01, s. 8.3. -/
def subsidiaryProjectCorporationGate
    (sectionEightOneProject withApplicableThirdPerson governmentConditionsMet : Prop) : Prop :=
  sectionEightOneProject ∧ withApplicableThirdPerson ∧ governmentConditionsMet

/-- R-25.01, s. 8.4. -/
def publicCallMayBeWaived
    (contiguousOwnerSeeksQualifyingProject sufficientExpertise highIntegrity noPublicInterestInCall : Prop) : Prop :=
  contiguousOwnerSeeksQualifyingProject ∧
    sufficientExpertise ∧ highIntegrity ∧ noPublicInterestInCall

/-- R-25.01, s. 8.5. -/
def infrastructureLayoutMandateGate
    (authorizedConstructionProject layoutNeededToSupportOrReceiveBuildingOrUndergroundStructure : Prop) : Prop :=
  authorizedConstructionProject ∧ layoutNeededToSupportOrReceiveBuildingOrUndergroundStructure

/-- R-25.01, s. 8.6. -/
def constructionAgreementRequiredTerms
    (revenueDistribution projectScopeBudgetAndCalendar internalManagement disputeSettlement : Prop) : Prop :=
  revenueDistribution ∧ projectScopeBudgetAndCalendar ∧ internalManagement ∧ disputeSettlement

/-- R-25.01, s. 8.7. -/
def expropriationProhibitedForSoleConstructionPurpose
    (neededOnlyForSectionEightOneProject : Prop) : Prop :=
  neededOnlyForSectionEightOneProject

/-- R-25.01, s. 9. -/
def ancillaryCommercialActivityGate (relatedToSharedTransportationEnterprise : Prop) : Prop :=
  relatedToSharedTransportationEnterprise

/-- R-25.01, s. 10. -/
def adaptedServiceMandateScope (forRegionalAuthority adaptsToMobilityImpairedPersons : Prop) : Prop :=
  forRegionalAuthority ∧ adaptsToMobilityImpairedPersons

/-- R-25.01, s. 11. -/
def agreementTransferProhibited (rightsOrObligationsFromSectionEightAgreement : Prop) : Prop :=
  rightsOrObligationsFromSectionEightAgreement

/-- R-25.01, s. 12. -/
def busServiceAgreementRequirement
    (serviceToRegionalAuthority qualifyingSectionEightAgreement : Prop) : Prop :=
  serviceToRegionalAuthority ∧ qualifyingSectionEightAgreement

/-- R-25.01, s. 13. -/
def highwayWorksAgreementGate
    (otherPartyResponsibleForHighwayMaintenance facilitatesNetworkLinesOrRoutes : Prop) : Prop :=
  otherPartyResponsibleForHighwayMaintenance ∧ facilitatesNetworkLinesOrRoutes

/-- R-25.01, s. 14. -/
def suburbanTrainServiceAgreementRequirement
    (serviceToRegionalAuthority qualifyingSectionEightAgreement : Prop) : Prop :=
  serviceToRegionalAuthority ∧ qualifyingSectionEightAgreement

/-- R-25.01, s. 15. -/
def suburbanTrainExpansionProhibited
    (suburbanTrainSystemExpansion : Prop) (governmentAuthorized : Bool) : Prop :=
  suburbanTrainSystemExpansion ∧ governmentAuthorized = false

/-- R-25.01, s. 16. -/
def railwayServiceContractGate
    (regionalAuthorityAuthorized qualifyingRailwayUndertakingAndService : Prop) : Prop :=
  regionalAuthorityAuthorized ∧ qualifyingRailwayUndertakingAndService

/-- R-25.01, s. 17. -/
def adaptedServiceIsSpecializedService (adaptedToMobilityImpairedPersons : Prop) : Prop :=
  adaptedToMobilityImpairedPersons

/-- R-25.01, s. 18. -/
def strategicPlanCoreContent
    (mission contextAndChallenges directionsObjectivesAndActions targetedResults : Prop) : Prop :=
  mission ∧ contextAndChallenges ∧ directionsObjectivesAndActions ∧ targetedResults

/-- R-25.01, s. 19. -/
def capitalExpendituresProgramHorizon (years : Nat) : Prop :=
  years = 10

/-- R-25.01, s. 20. -/
def capitalProgramPhaseDetails (annualPhases objects amounts financingModes : Prop) : Prop :=
  annualPhases ∧ objects ∧ amounts ∧ financingModes

/-- R-25.01, s. 21. -/
def capitalProgramSubmissionDeadline (monthDay : Nat) : Prop :=
  monthDay ≤ 1031

/-- R-25.01, s. 22. -/
def capitalProgramAmendmentSubmissionDeadline (daysAfterAdoption : Nat) : Prop :=
  daysAfterAdoption ≤ 30

/-- R-25.01, s. 23. -/
def programOrAmendmentTransmissionGate (metropolitanCommunityApproved : Prop) : Prop :=
  metropolitanCommunityApproved

/-- R-25.01, s. 24. -/
def boardSizeAndIndependence (numberOfMembers qualifyingIndependentMembers : Nat) : Prop :=
  numberOfMembers = 15 ∧
    7 ≤ qualifyingIndependentMembers ∧ qualifyingIndependentMembers ≤ numberOfMembers

/-- R-25.01, s. 25. -/
def boardCompositionObjectives
    (tendsTowardGenderParity reflectsCulturalCompositionAsFarAsPossible : Prop) : Prop :=
  tendsTowardGenderParity ∧ reflectsCulturalCompositionAsFarAsPossible

/-- R-25.01, s. 26. -/
def shoreMayorsVotingWeightRatio (municipalPopulation groupPopulation votes groupVotes : Nat) : Prop :=
  0 < groupPopulation ∧
    0 < groupVotes ∧ votes * groupPopulation = municipalPopulation * groupVotes

/-- R-25.01, s. 27. -/
def boardChairDesignationGate (designatedByMetropolitanCommunity independentMember : Prop) : Prop :=
  designatedByMetropolitanCommunity ∧ independentMember

/-- R-25.01, s. 28. -/
def boardAppointmentTermAndRenewalGate
    (chair : Bool) (termYears numberOfReappointments : Nat) : Prop :=
  termYears ≤ (if chair then 5 else 4) ∧ numberOfReappointments ≤ 2

/-- R-25.01, s. 29. -/
def boardRemunerationException (conditionsAndExtentDeterminedByMetropolitanCommunity : Prop) : Prop :=
  conditionsAndExtentDeterminedByMetropolitanCommunity

/-- R-25.01, s. 30. -/
def boardMemberHoldsOver (termExpired : Prop) (replacedOrReappointed : Bool) : Prop :=
  termExpired ∧ replacedOrReappointed = false

/-- R-25.01, s. 31. -/
def concurrentOfficeProhibited (holdsNetworkBoardOffice holdsListedOtherBoardOffice : Prop) : Prop :=
  holdsNetworkBoardOffice ∧ holdsListedOtherBoardOffice

/-- R-25.01, s. 32. -/
def chairConflictInterestProhibited (isChair conflictingDirectOrIndirectInterest : Prop) : Prop :=
  isChair ∧ conflictingDirectOrIndirectInterest

/-- R-25.01, s. 33. -/
def absenceConstitutesBoardVacancy (absenceCountAndCircumstancesMatchBylaws : Prop) : Prop :=
  absenceCountAndCircumstancesMatchBylaws

/-- R-25.01, s. 34. -/
def mandatoryBoardCommittees (governanceEthicsAndHr audit projectMonitoring : Prop) : Prop :=
  governanceEthicsAndHr ∧ audit ∧ projectMonitoring

/-- R-25.01, s. 35. -/
def projectMonitoringContractPolicyReview
    (committeeVerifiesComplianceWithContractPolicy : Prop) : Prop :=
  committeeVerifiesComplianceWithContractPolicy

/-- R-25.01, s. 36. -/
def serviceQualityCommitteeDuty
    (boardEstablishesCommitteeForSharedTransportationServiceQuality : Prop) : Prop :=
  boardEstablishesCommitteeForSharedTransportationServiceQuality

/-- R-25.01, s. 37. -/
def internalManagementBylawPostingDue (networkMadeInternalManagementBylaw : Prop) : Prop :=
  networkMadeInternalManagementBylaw

/-- R-25.01, s. 38. -/
def annualPublicMeetingNoticeWithinLeadTime (daysBeforeMeeting : Nat) : Prop :=
  30 ≤ daysBeforeMeeting

/-- R-25.01, s. 39. -/
def boardQuorum (chairOrDesignatedReplacementPresent : Prop) (present total : Nat) : Prop :=
  chairOrDesignatedReplacementPresent ∧ present ≤ total ∧ total < 2 * present

/-- R-25.01, s. 40. -/
def presidingPersonHasCastingVote (tiedVote : Prop) : Prop :=
  tiedVote

/-- R-25.01, s. 41. -/
def minutesAuthentic (boardApproved certifiedByChairOrAuthorizedPerson : Prop) : Prop :=
  boardApproved ∧ certifiedByChairOrAuthorizedPerson

/-- R-25.01, s. 42. -/
def networkDocumentSignatureGate (signedByBylawAuthorizedPerson : Prop) : Prop :=
  signedByBylawAuthorizedPerson

/-- R-25.01, s. 43. -/
def boardDesignationOfOfficerGate (boardDesignated officerRoleListed networkEmployee : Prop) : Prop :=
  boardDesignated ∧ officerRoleListed ∧ networkEmployee

/-- R-25.01, s. 44. -/
def employeeAppointmentConformity (appointmentFollowsStaffingPlan : Prop) : Prop :=
  appointmentFollowsStaffingPlan

/-- R-25.01, s. 45. -/
def humanResourcesOrganizationObjectives
    (supportsEfficiencyAndOptimalHumanResourceUse supportsMinimumHierarchicalDistance : Prop) : Prop :=
  supportsEfficiencyAndOptimalHumanResourceUse ∧ supportsMinimumHierarchicalDistance

/-- R-25.01, s. 46. -/
def ethicsCodeApprovalAndPosting (boardApproved codePostedOnWebsite : Prop) : Prop :=
  boardApproved ∧ codePostedOnWebsite

end QuebecLaw.MetropolitanTransitNetwork.Provisions001To054
