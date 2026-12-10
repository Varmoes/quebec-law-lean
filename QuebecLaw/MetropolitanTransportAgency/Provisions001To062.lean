namespace QuebecLaw.MetropolitanTransportAgency.Provisions001To062

/-- The instrument-level archive identifies repeal effective 1 June 2017. -/
def historicalScope (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableVersion ∧ dateYYYYMMDD < 20170601

/-- A-7.02, s. 1. -/
def agencyHasLegalPersonality (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (isStatutoryAgency : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (isStatutoryAgency)

/-- A-7.02, s. 2. -/
def agencyPropertyAvailableForAgencyObligation (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (agencyProperty agencyObligation : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (agencyProperty ∧ agencyObligation)

/-- A-7.02, s. 3. -/
def agencyTerritorialScope (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (metropolitanCommunity saintJerome kahnawakeReserve : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (metropolitanCommunity ∨ saintJerome ∨ kahnawakeReserve)

/-- A-7.02, s. 4. -/
def headOfficeLocationGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (withinJurisdiction : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (withinJurisdiction)

/-- A-7.02, s. 5. -/
def agencyBoardComposition (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (members governmentAppointees communityDesignees : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (members = 7 ∧ governmentAppointees = 4 ∧ communityDesignees = 3)

/-- A-7.02, s. 6. -/
def chairDesignationGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (designatedByGovernment fromAmongDirectors : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (designatedByGovernment ∧ fromAmongDirectors)

/-- A-7.02, s. 7. -/
def removalOrResignationMayTakeEffect (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (agencyNotified : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (agencyNotified)

/-- A-7.02, s. 8. -/
def agencyBoardQuorum (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (directorsPresent : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (4 ≤ directorsPresent)

/-- A-7.02, s. 9. -/
def chairMeetingDuties (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (callsMeetings presides ensuresProperConduct : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (callsMeetings ∧ presides ∧ ensuresProperConduct)

/-- A-7.02, s. 10. -/
def directorVotingDuty (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (presentAtBoardMeeting : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (presentAtBoardMeeting)

/-- A-7.02, s. 11. -/
def remoteBoardParticipationGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (unanimousAgreement oralCommunicationPossible : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (unanimousAgreement ∧ oralCommunicationPossible)

/-- A-7.02, s. 12. -/
def secretaryAndTreasurerDesignationGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (boardDesignates bothFromAgencyEmployees : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (boardDesignates ∧ bothFromAgencyEmployees)

/-- A-7.02, s. 13. -/
def staffAppointmentGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (followsStaffingPlan followsBylawStandard : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (followsStaffingPlan ∧ followsBylawStandard)

/-- A-7.02, s. 14. -/
def chairAdministrationWithinPoliciesAndBylaws (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (withinPolicies withinBylaws : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (withinPolicies ∧ withinBylaws)

/-- A-7.02, s. 15. -/
def agencyInternalBylawPower (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (regulatesExerciseOfPowersOrInternalManagement : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (regulatesExerciseOfPowersOrInternalManagement)

/-- A-7.02, s. 16. -/
def directorConflictDutyTriggered
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (directorOtherThanChair conflictingDirectOrIndirectInterest : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (directorOtherThanChair ∧ conflictingDirectOrIndirectInterest)

/-- A-7.02, s. 17. -/
def boardMinutesAuthenticityGate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (approvedByBoard signedByChairDirectorGeneralOrSecretary : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (approvedByBoard ∧ signedByChairDirectorGeneralOrSecretary)

/-- A-7.02, s. 18. -/
def particularMatterCommitteePower (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (matterForCommitteeExamination : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (matterForCommitteeExamination)

/-- A-7.02, s. 19. -/
def transitOperatorDefinitionIncludesNamedSocieties (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (montreal laval longueuil : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (montreal ∨ laval ∨ longueuil)

/-- A-7.02, s. 20. -/
def coveredBodyHasPowerToContractWithAgency
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (coveredPublicAuthority contractOrAgreementUnderActWithAgency : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (coveredPublicAuthority ∧ contractOrAgreementUnderActWithAgency)

/-- A-7.02, s. 21. -/
def agencySharedTransportObjects (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (support develop coordinate promote : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (support ∧ develop ∧ coordinate ∧ promote)

/-- A-7.02, s. 21.1. -/
def integratedTicketingMandateGate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (mandateFromTransitOperatingAuthority developsImplementsOrOperatesIntegratedTicketingAndCollection : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (mandateFromTransitOperatingAuthority ∧
    developsImplementsOrOperatesIntegratedTicketingAndCollection)

/-- A-7.02, s. 21.3. -/
def ticketingContractSpecialScope
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (contractUnderSectionTwentyOneOne coveredTicketSalesOrRevenueOperator : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (contractUnderSectionTwentyOneOne ∧ coveredTicketSalesOrRevenueOperator)

/-- A-7.02, s. 22. -/
def suburbanTrainExclusiveAuthorityScope
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (withinJurisdiction suburbanTrainPublicTransport : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (withinJurisdiction ∧ suburbanTrainPublicTransport)

/-- A-7.02, s. 23. -/
def extraterritorialTrainExtensionGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (governmentApproved governmentConditionsMet : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (governmentApproved ∧ governmentConditionsMet)

/-- A-7.02, s. 24. -/
def railTransportEnterpriseWithinPowers (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (publicRailTransportationEnterprise : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (publicRailTransportationEnterprise)

/-- A-7.02, s. 25. -/
def railFareClassification (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (factorsAndPassengerClassesDeterminedByAgency : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (factorsAndPassengerClassesDeterminedByAgency)

/-- A-7.02, s. 26. -/
def railPassengerConductBylawGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (governmentApproved bylawPrescribesPassengerConduct : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (governmentApproved ∧ bylawPrescribesPassengerConduct)

/-- A-7.02, s. 26.1. -/
def agencyDebtServiceLiabilityGate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (default qualifyingStmDebtServiceForTransferredProperty : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (default ∧ qualifyingStmDebtServiceForTransferredProperty)

/-- A-7.02, s. 27. -/
def metropolitanBusAuthorityPrecedence (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (metropolitanBusTransport : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (metropolitanBusTransport)

/-- A-7.02, s. 28. -/
def localBusAuthorityApplicationGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (localBusTransport coveredTerritoryApplied : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (localBusTransport ∧ coveredTerritoryApplied)

/-- A-7.02, s. 29. -/
def busDeterminationApprovalPublicationGate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (governmentApproved gazettePublished alsoPublishedInLocalNewspaper : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (governmentApproved ∧ gazettePublished ∧ alsoPublishedInLocalNewspaper)

/-- A-7.02, s. 30. -/
def metropolitanBusNetworkChangeGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (agencyEstablishesOrModifies governmentApproved : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (agencyEstablishesOrModifies ∧ governmentApproved)

/-- A-7.02, s. 31. -/
def busSystemApprovalApplicationGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (filedApplicationWithMinister : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (filedApplicationWithMinister)

/-- A-7.02, s. 32. -/
def consultedBodiesMustBeNotifiedOfSubmissionDate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (bodyConsulted ministerIntendsToSubmitApplication : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (bodyConsulted ∧ ministerIntendsToSubmitApplication)

/-- A-7.02, s. 33. -/
def busSystemApprovalSetsEffectiveDate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (governmentApproved governmentDeterminedEffectiveDate : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (governmentApproved ∧ governmentDeterminedEffectiveDate)

/-- A-7.02, s. 34. -/
def ministerMustInformAgencyOfRefusal (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (governmentDidNotApprove : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (governmentDidNotApprove)

/-- A-7.02, s. 35. -/
def publicBusEnterpriseWithinPowers (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (publicBusTransportationEnterprise : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (publicBusTransportationEnterprise)

/-- A-7.02, s. 35.1. -/
def busPassengerSafetyBylawGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (governmentApproved passengerSafetyOrConductBylaw : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (governmentApproved ∧ passengerSafetyOrConductBylaw)

/-- A-7.02, s. 35.2. -/
def alienatedPropertyNoticeThreshold (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (valueCents : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (1000000 ≤ valueCents)

/-- A-7.02, s. 35.3. -/
def grantedPropertyMinisterialAuthorizationRequired
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (specificallyGrantFunded : Prop) (valueCents : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (specificallyGrantFunded ∧ 2500000 ≤ valueCents)

/-- A-7.02, s. 36. -/
def agencyEquipmentIdentificationDuty (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (necessaryForMetropolitanBusSystem : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (necessaryForMetropolitanBusSystem)

/-- A-7.02, s. 37. -/
def agencyAcquisitionDuty (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (equipmentOrFacilityIdentifiedAsNecessary : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (equipmentOrFacilityIdentifiedAsNecessary)

/-- A-7.02, s. 38. -/
def governmentMayDetermineManagementOnDisagreement
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (sectionThirtySevenEquipmentOrFacility disagreement : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (sectionThirtySevenEquipmentOrFacility ∧ disagreement)

/-- A-7.02, s. 39. -/
def terminalCostApportionmentGate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (terminalUnderSectionThirtySevenOrEight operatorUsesTerminal : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (terminalUnderSectionThirtySevenOrEight ∧ operatorUsesTerminal)

/-- A-7.02, s. 40. -/
def metropolitanBusFareFactorsScope (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (fareUnderSectionThirtyFiveListedPower : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (fareUnderSectionThirtyFiveListedPower)

/-- A-7.02, s. 41. -/
def fareTariffTransmissionDue (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (tariffEstablishedOrModified : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (tariffEstablishedOrModified)

/-- A-7.02, s. 42. -/
def localTransitAccessForMetropolitanTicket
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (bearerOfMetropolitanTicket accessMatchesTicketIndications : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (bearerOfMetropolitanTicket ∧ accessMatchesTicketIndications)

/-- A-7.02, s. 43. -/
def operatorMustAdjustSchedule
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (publicTransitOperatingAuthority agencyDirectiveForCoordination : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (publicTransitOperatingAuthority ∧ agencyDirectiveForCoordination)

/-- A-7.02, s. 44. -/
def approvedFareSystemDuty
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (approvedTicketSalesAndCollectionSystem deadlineSetByAgency : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (approvedTicketSalesAndCollectionSystem ∧ deadlineSetByAgency)

/-- A-7.02, s. 45. -/
def transitOperatorFinancialAssistanceScope
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (publicTransitOperatingAuthority qualifyingServiceCost : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (publicTransitOperatingAuthority ∧ qualifyingServiceCost)

/-- A-7.02, s. 46. -/
def defaultMunicipalAssessmentBase (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (cost revenue subsidy : Nat) (netCost : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (netCost = cost - revenue - subsidy)

/-- A-7.02, s. 47. -/
def guidedTransportProjectResponsibilityGate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (subwayExtensionOrGuidedLandInfrastructure governmentConditionsMet : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (subwayExtensionOrGuidedLandInfrastructure ∧ governmentConditionsMet)

/-- A-7.02, s. 48. -/
def municipalSubwayContributionGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (withinAgencyArea outsideMontrealAgglomeration : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (withinAgencyArea ∧ outsideMontrealAgglomeration)

/-- A-7.02, s. 49. -/
def stmFinancialAssistanceGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (qualifyingStmCost agencyConditionsMet : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (qualifyingStmCost ∧ agencyConditionsMet)

/-- A-7.02, s. 50. -/
def contributionCollectionAgreementGate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (agreementWithMetropolitanCommunity concernsSectionFortyEightContributions : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (agreementWithMetropolitanCommunity ∧ concernsSectionFortyEightContributions)

/-- A-7.02, s. 51. -/
def corridorDesignationScope (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (publicHighwayWithinAgencyJurisdiction : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (publicHighwayWithinAgencyJurisdiction)

/-- A-7.02, s. 52. -/
def reservedLaneClassGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (qualifyingVehicleClassOrOccupancy : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (qualifyingVehicleClassOrOccupancy)

/-- A-7.02, s. 53. -/
def reservedLaneApprovalApplicationGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (filedWithMinister requiredShowingMade : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (filedWithMinister ∧ requiredShowingMade)

/-- A-7.02, s. 54. -/
def municipalOppositionNoticeTimely (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (daysElapsed : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (daysElapsed ≤ 15)

/-- A-7.02, s. 55. -/
def reservedLaneApprovedWithEffectiveDate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (governmentApproved governmentSpecifiedEffectiveDate : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (governmentApproved ∧ governmentSpecifiedEffectiveDate)

end QuebecLaw.MetropolitanTransportAgency.Provisions001To062
