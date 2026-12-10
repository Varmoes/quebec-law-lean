namespace QuebecLaw.MontrealTransportReorganization.Provisions001To047

/-- O-7.3, s. 1. -/
def reorganizationObjectives
    (sharedTransportGovernanceChanges newAllocationOfPowers facilitatesMobility : Prop) : Prop :=
  sharedTransportGovernanceChanges ∧ newAllocationOfPowers ∧ facilitatesMobility

/-- O-7.3, s. 2. -/
def sharedTransportPlanningGoal
    (coherentLongTermVision forServiceImprovementAndDevelopment : Prop) : Prop :=
  coherentLongTermVision ∧ forServiceImprovementAndDevelopment

/-- O-7.3, s. 5. -/
def operatorDefinitionIncludesNamedAuthorities
    (metropolitanTransportAgency lavalLongueuilOrMontrealTransitAuthority : Prop) : Prop :=
  metropolitanTransportAgency ∨ lavalLongueuilOrMontrealTransitAuthority

/-- O-7.3, s. 6. -/
def transitionCommitteeComposition (ministerDesignates communityDesignates : Nat) : Prop :=
  ministerDesignates = 3 ∧ communityDesignates = 2

/-- O-7.3, s. 7. -/
def stateDomainCommitteePropertyAvailableForObligations
    (committeeProperty committeeObligation : Prop) : Prop :=
  committeeProperty ∧ committeeObligation

/-- O-7.3, s. 8. -/
def headOfficeNoticeGate (gazettePublished simultaneouslyPostedOnline : Prop) : Prop :=
  gazettePublished ∧ simultaneouslyPostedOnline

/-- O-7.3, s. 9. -/
def committeeCompensationDeterminedByMinister
    (memberRemunerationAndAllowancesDeterminedByMinister : Prop) : Prop :=
  memberRemunerationAndAllowancesDeterminedByMinister

/-- O-7.3, s. 10. -/
def committeeDocumentSignatureGate (signedByChair signedByStaffWithinBylawAuthority : Prop) : Prop :=
  signedByChair ∨ signedByStaffWithinBylawAuthority

/-- O-7.3, s. 11. -/
def committeeEmploymentOrExpertMandate
    (requiredStaff consideredNecessaryExpertServices : Prop) : Prop :=
  requiredStaff ∨ consideredNecessaryExpertServices

/-- O-7.3, s. 12. -/
def committeePersonnelProceedingsBar
    (memberOrEmployee officialActInExerciseOfFunctions goodFaith : Prop) : Prop :=
  memberOrEmployee ∧ officialActInExerciseOfFunctions ∧ goodFaith

/-- O-7.3, s. 13. -/
def committeeBorrowingApprovalGate (ministerApproved financeMinisterAuthorizedTerms : Prop) : Prop :=
  ministerApproved ∧ financeMinisterAuthorizedTerms

/-- O-7.3, s. 14. -/
def committeeMandateEndedByDefault
    (sectionThreeCommencementReached : Prop) (governmentDecidesOtherwise : Bool) : Prop :=
  sectionThreeCommencementReached ∧ governmentDecidesOtherwise = false

/-- O-7.3, s. 15. -/
def residualFinancialRightsOrDebtsPassToFinanceMinister
    (notTransferredToSuccessorAuthorityOrNetwork qualifyingFinanceRightOrDebt : Prop) : Prop :=
  notTransferredToSuccessorAuthorityOrNetwork ∧ qualifyingFinanceRightOrDebt

/-- O-7.3, s. 16. -/
def committeeDebtClassifiedUnderFinancialAdministrationAct
    (committeeDebtBecameDebtOfFinanceMinister : Prop) : Prop :=
  committeeDebtBecameDebtOfFinanceMinister

/-- O-7.3, s. 17. -/
def committeeTransitionMission
    (facilitatesUserTransition withTransitAuthoritiesAndMetropolitanCommunity : Prop) : Prop :=
  facilitatesUserTransition ∧ withTransitAuthoritiesAndMetropolitanCommunity

/-- O-7.3, s. 18. -/
def committeeMeetingQuorum (present total : Nat) : Prop :=
  present ≤ total ∧ total < 2 * present

/-- O-7.3, s. 19. -/
def committeeInformationDutyGate
    (considersRelevant duringMandate : Prop) (subjectToConfidentialityRestriction : Bool) : Prop :=
  considersRelevant ∧ duringMandate ∧ subjectToConfidentialityRestriction = false

/-- O-7.3, s. 20. -/
def committeeOperationBylawPower (bylawEstablishesRulesOfOperation : Prop) : Prop :=
  bylawEstablishesRulesOfOperation

/-- O-7.3, s. 21. -/
def committeeMayFormSubcommittee (particularMatterForExamination : Prop) : Prop :=
  particularMatterForExamination

/-- O-7.3, s. 22. -/
def chairDelegationGate
    (recipientCommitteeOrApplicableSubcommitteeMember chairSpecifiesFunctionOrMatter : Prop) : Prop :=
  recipientCommitteeOrApplicableSubcommitteeMember ∧ chairSpecifiesFunctionOrMatter

/-- O-7.3, s. 23. -/
def committeeDocumentsDemandGate
    (qualifyingBody recordsBelongToBody committeeConsidersConsultationNecessary : Prop) : Prop :=
  qualifyingBody ∧ recordsBelongToBody ∧ committeeConsidersConsultationNecessary

/-- O-7.3, s. 24. -/
def confidentialityAppliesToSectionTwentyThreeRecords
    (coveredMemberOrEmployee obtainedUnderSectionTwentyThree : Prop) : Prop :=
  coveredMemberOrEmployee ∧ obtainedUnderSectionTwentyThree

/-- O-7.3, s. 25. -/
def designatedEmployeeMustBeMadeAvailable
    (coveredEmployer employeeDesignated timeSpecifiedReached : Prop) : Prop :=
  coveredEmployer ∧ employeeDesignated ∧ timeSpecifiedReached

/-- O-7.3, s. 26. -/
def cooperationDutyGate
    (coveredBoardMemberOrEmployee committeeMemberOrEmployeeActingInFunctions : Prop) : Prop :=
  coveredBoardMemberOrEmployee ∧ committeeMemberOrEmployeeActingInFunctions

/-- O-7.3, s. 27. -/
def financialCommitmentNeedsCommitteeAuthorization
    (commitmentExtendsBeyondCutoff expenditureRelatesToTransferredFunction : Prop) (coveredByExemption : Bool) : Prop :=
  commitmentExtendsBeyondCutoff ∧
    expenditureRelatesToTransferredFunction ∧ coveredByExemption = false

/-- O-7.3, s. 28. -/
def initialBoardProfilesDuty (setFirstProfilesForAuthority setFirstProfilesForNetwork : Prop) : Prop :=
  setFirstProfilesForAuthority ∧ setFirstProfilesForNetwork

/-- O-7.3, s. 29. -/
def committeeMayExamineHiring
    (hiringAfterNovemberTwelve2015 employeesAssignedToTransferredFunctions : Prop) : Prop :=
  hiringAfterNovemberTwelve2015 ∧ employeesAssignedToTransferredFunctions

/-- O-7.3, s. 30. -/
def reassignmentAgreementLimits
    (raisesEmploymentCostsOverMayTwenty2016 increasesWorkforce : Bool) : Prop :=
  raisesEmploymentCostsOverMayTwenty2016 = false ∧ increasesWorkforce = false

/-- O-7.3, s. 31. -/
def particularDisagreementAuthorizationApplicationTimely (daysAfterNotice : Nat) : Prop :=
  daysAfterNotice ≤ 10

/-- O-7.3, s. 32. -/
def unresolvedMattersMustProceedToArbitration
    (mediationAttempted matterRemainsUnresolved mediatorConsidersTimelyAgreementUnlikely : Prop) : Prop :=
  mediationAttempted ∧ matterRemainsUnresolved ∧ mediatorConsidersTimelyAgreementUnlikely

/-- O-7.3, s. 33. -/
def labourCodeRulesApplyToArbitration
    (listedLabourCodeProvision applicableAfterMandatoryModifications : Prop) : Prop :=
  listedLabourCodeProvision ∧ applicableAfterMandatoryModifications

/-- O-7.3, s. 34. -/
def arbitratorRemunerationRegulationApplies (qualifyingMediationArbitration : Prop) : Prop :=
  qualifyingMediationArbitration

/-- O-7.3, s. 35. -/
def mediatorArbitratorMayHoldHearings (considersHearingsNecessary : Prop) : Prop :=
  considersHearingsNecessary

/-- O-7.3, s. 36. -/
def settledMatterConsignedUnamended
    (reachedPartyAgreementOnDisputedMatter consignedInAward : Prop) (awardAmendsAgreement : Bool) : Prop :=
  reachedPartyAgreementOnDisputedMatter ∧ consignedInAward ∧ awardAmendsAgreement = false

/-- O-7.3, s. 37. -/
def mediatorArbitratorDeterminationScope
    (reassignmentProcedure employeeRightsOrRemedies : Prop) : Prop :=
  reassignmentProcedure ∨ employeeRightsOrRemedies

/-- O-7.3, s. 38. -/
def awardDeadlineExtensionGate
    (requestedByMediatorArbitrator ministerFindsExceptionalCircumstances newDeadlineNoLaterThanSectionThreeCommencement : Prop) : Prop :=
  requestedByMediatorArbitrator ∧
    ministerFindsExceptionalCircumstances ∧ newDeadlineNoLaterThanSectionThreeCommencement

/-- O-7.3, s. 39. -/
def awardBindsNamedInstitutionalParties
    (certifiedAssociationConcerned committee authorityOrNetwork : Prop) : Prop :=
  certifiedAssociationConcerned ∨ committee ∨ authorityOrNetwork

/-- O-7.3, s. 40. -/
def reassignmentPlanRequiredForEmployees
    (operatingAuthorityEmployee assignedToTransferredFunctions : Prop) : Prop :=
  operatingAuthorityEmployee ∧ assignedToTransferredFunctions

/-- O-7.3, s. 41. -/
def committeeAssetLiabilityIdentificationGate
    (assetOrLiabilityOfMetropolitanTransportAgency relatesToTransferredFunction : Prop) : Prop :=
  assetOrLiabilityOfMetropolitanTransportAgency ∧ relatesToTransferredFunction

/-- O-7.3, s. 42. -/
def firstFiscalEstimatesMustAlign
    (authorityEstimatesConsistentWithAuthorityFinancingPolicy : Prop) : Prop :=
  authorityEstimatesConsistentWithAuthorityFinancingPolicy

/-- O-7.3, s. 43. -/
def chairActsAsNetworkSecretaryForDesignations (forNetworkActSectionTwentySix : Prop) : Prop :=
  forNetworkActSectionTwentySix

/-- O-7.3, s. 44. -/
def ministerialMandateDuty (entrustedByMinister inPursuitOfMission : Prop) : Prop :=
  entrustedByMinister ∧ inPursuitOfMission

/-- O-7.3, s. 45. -/
def activityReportDue (endOfMandate ministerRequests : Prop) : Prop :=
  endOfMandate ∨ ministerRequests

/-- O-7.3, s. 46. -/
def activityInformationDisclosureDue (ministerRequiresInformationOnActivities : Prop) : Prop :=
  ministerRequiresInformationOnActivities

end QuebecLaw.MontrealTransportReorganization.Provisions001To047
