namespace QuebecLaw.LongueuilCharter.Provisions165To205

/-- C-11.3, s. 99: Minister approves borrowing and its terms. -/
def LongueuilTransitionBorrowingApprovalSatisfied (transitionCommitteeBorrowingDecision ministerApproved borrowingMatchesApprovalTerms : Prop) : Prop :=
  transitionCommitteeBorrowingDecision ∧ ministerApproved ∧ borrowingMatchesApprovalTerms

/-- C-11.3, s. 100: Municipal body status for the Access Act. -/
def LongueuilTransitionCommitteeAccessActMunicipalBodyStatus (isTransitionCommittee : Prop) : Prop :=
  isTransitionCommittee

/-- C-11.3, s. 101: Committee mandate ordinarily ends at constitution. -/
def LongueuilTransitionMandateEndsAtConstitutionByDefault (cityConstituted section9OrderProvidesOtherwise : Prop) : Prop :=
  cityConstituted ∧ ¬ section9OrderProvidesOtherwise

/-- C-11.3, s. 102: Joint preparation of conditions for city establishment and operation. -/
def LongueuilTransitionJointEstablishmentMissionApplies (cooperatesWithPredecessorAdministratorsAndEmployees establishesConditionsForCityOperation : Prop) : Prop :=
  cooperatesWithPredecessorAdministratorsAndEmployees ∧ establishesConditionsForCityOperation

/-- C-11.3, s. 103: Majority quorum at committee meetings. -/
def LongueuilTransitionCommitteeQuorumSatisfied (members present : Nat) : Prop :=
  members < 2 * present

/-- C-11.3, s. 104: Citizen information duty during mandate subject to secrecy restriction. -/
def LongueuilTransitionCitizenInformationDutyPartialGate (duringCommitteeTerm pertinentInformation confidentialityLimitAllowsDisclosure : Prop) : Prop :=
  duringCommitteeTerm ∧ pertinentInformation ∧ confidentialityLimitAllowsDisclosure

/-- C-11.3, s. 105: Committee may adopt internal operating by-laws. -/
def LongueuilTransitionInternalManagementBylawAvailable (establishesCommitteeOperatingRules : Prop) : Prop :=
  establishesCommitteeOperatingRules

/-- C-11.3, s. 106: Committee may establish subcommittee to examine specific matters. -/
def LongueuilTransitionSubcommitteeFormationAvailable (subcommitteeExaminesParticularMatters : Prop) : Prop :=
  subcommitteeExaminesParticularMatters

/-- C-11.3, s. 107: Chair may entrust specified function or examination to eligible members. -/
def LongueuilTransitionChairDelegationAvailable (committeeOrSubcommitteeMember entrustsSpecifiedFunctionOrMatter : Prop) : Prop :=
  committeeOrSubcommitteeMember ∧ entrustsSpecifiedFunctionOrMatter

/-- C-11.3, s. 108: Committee can require covered records it considers necessary. -/
def LongueuilTransitionRecordsDemandAvailable (coveredMunicipalityOrBody recordsBelongToCoveredEntity committeeDeemsRecordsNecessary : Prop) : Prop :=
  coveredMunicipalityOrBody ∧ recordsBelongToCoveredEntity ∧ committeeDeemsRecordsNecessary

/-- C-11.3, s. 109: Committee may require report on relevant municipal decision or matter. -/
def LongueuilTransitionReportDemandAvailable (coveredMunicipalityOrBody decisionOrMatterWithinAndRelevantToMandate : Prop) : Prop :=
  coveredMunicipalityOrBody ∧ decisionOrMatterWithinAndRelevantToMandate

/-- C-11.3, s. 110: Information powers operate despite Access Act. -/
def LongueuilTransitionInformationDemandPrevailsOverAccessAct (demandUnderSection108Or109 : Prop) : Prop :=
  demandUnderSection108Or109

/-- C-11.3, s. 111: Committee may use necessary covered personnel services. -/
def LongueuilTransitionUseOfMunicipalPersonnelAvailable (officerOrEmployeeOfListedMunicipalityOrBody necessaryForResponsibilities : Prop) : Prop :=
  officerOrEmployeeOfListedMunicipalityOrBody ∧ necessaryForResponsibilities

/-- C-11.3, s. 112: Mandatory cooperation by covered predecessor municipal actors. -/
def LongueuilTransitionCooperationDutyApplies (coveredCouncilMemberOfficerOrEmployee committeeRepresentativeActingInDuties : Prop) : Prop :=
  coveredCouncilMemberOfficerOrEmployee ∧ committeeRepresentativeActingInDuties

/-- C-11.3, s. 113: Establish advisory committee of predecessor mayors as soon as able. -/
def LongueuilTransitionMayorsAdvisoryCommitteeDutyTriggered (allTransitionMembersDesignated : Prop) : Prop :=
  allTransitionMembersDesignated

/-- C-11.3, s. 114: Approval gate for covered post-cutoff municipal commitments. -/
def LongueuilTransitionFinancialCommitmentApprovalRequired (coveredMunicipalityOrBody decisionOnOrAfterNov15Of2000 commitmentExtendsBeyondDec31Of2001 : Prop) : Prop :=
  coveredMunicipalityOrBody ∧ decisionOnOrAfterNov15Of2000 ∧ commitmentExtendsBeyondDec31Of2001

/-- C-11.3, s. 115: Committee hires and pays officers for first general election. -/
def LongueuilTransitionFirstElectionOfficersHiringDutyApplies (officerPrescribedByMunicipalElectionAct servingFirstGeneralElection : Prop) : Prop :=
  officerPrescribedByMunicipalElectionAct ∧ servingFirstGeneralElection

/-- C-11.3, s. 116: Committee prepares borough districts for first election and early by-elections. -/
def LongueuilTransitionDistrictDivisionDutyApplies (firstGeneralElection byElectionBeforeSecondGeneralElection : Prop) : Prop :=
  firstGeneralElection ∨ byElectionBeforeSecondGeneralElection

/-- C-11.3, s. 117: May review circumstances of covered hires after November 15, 2000. -/
def LongueuilTransitionLateHiringReviewAvailable (section7OfficerOrEmployee hiredAfterNovember15Of2000 : Prop) : Prop :=
  section7OfficerOrEmployee ∧ hiredAfterNovember15Of2000

/-- C-11.3, s. 118: Committee must reach agreement with covered associations on statutory matters within deadline. -/
def LongueuilTransitionCertifiedAssociationNegotiationsDutyApplies (certifiedAssociationWithinLabourCode relevantReassignmentMatter : Prop) : Prop :=
  certifiedAssociationWithinLabourCode ∧ relevantReassignmentMatter

/-- C-11.3, s. 119: Notice to Minister of Labour and incorporated O-9 procedures on incomplete agreement. -/
def LongueuilTransitionUnresolvedNegotiationReferralTriggered (allMattersResolvedWithinPrescribedTime : Prop) : Prop :=
  ¬ allMattersResolvedWithinPrescribedTime

/-- C-11.3, s. 120: Committee negotiates designated agreement subject to section 89. -/
def LongueuilTransitionSectorAgreementNegotiationGate (coveredAgreementForO9Sections176Point2Through176Point9 consistentWithSection89 : Prop) : Prop :=
  coveredAgreementForO9Sections176Point2Through176Point9 ∧ consistentWithSection89

/-- C-11.3, s. 121: Committee reassignment planning for unrepresented personnel. -/
def LongueuilTransitionUnrepresentedPersonnelReassignmentPlanDutyApplies (officerOrEmployeeOfPredecessorMunicipality unrepresentedByCertifiedAssociation : Prop) : Prop :=
  officerOrEmployeeOfPredecessorMunicipality ∧ unrepresentedByCertifiedAssociation

/-- C-11.3, s. 122: Five-year cap for appointment to listed senior roles. -/
def LongueuilTransitionPrincipalOfficerAppointmentTermSatisfied (appointeeIsDirectorGeneralClerkOrTreasurer : Prop) (termYears : Nat) : Prop :=
  appointeeIsDirectorGeneralClerkOrTreasurer ∧ termYears ≤ 5

/-- C-11.3, s. 122.1: Committee authority to make qualifying departure incentive agreement. -/
def LongueuilTransitionDepartureIncentiveAgreementAvailable (coveredMunicipalOfficerOrEmployee agreedWithinQualifyingDepartureIncentiveProgram : Prop) : Prop :=
  coveredMunicipalOfficerOrEmployee ∧ agreedWithinQualifyingDepartureIncentiveProgram

/-- C-11.3, s. 124: First-year budget preparation and borough allocation formula. -/
def LongueuilTransitionFirstFiscalYearBudgetDutySatisfied (firstCityBudgetPrepared boroughAllocationFormulaDetermined : Prop) : Prop :=
  firstCityBudgetPrepared ∧ boroughAllocationFormulaDetermined

/-- C-11.3, s. 125: Committee may review city name on initiative or request. -/
def LongueuilTransitionCityNameReviewAvailable (committeeOwnInitiative requestedByMinister : Prop) : Prop :=
  committeeOwnInitiative ∨ requestedByMinister

/-- C-11.3, s. 126: Committee identifies economically active bodies with qualifying location. -/
def LongueuilTransitionEconomicDevelopmentBodyIdentificationApplies (engagedInEconomicDevelopment headOfficeOrEstablishmentInCoveredTerritory : Prop) : Prop :=
  engagedInEconomicDevelopment ∧ headOfficeOrEstablishmentInCoveredTerritory

/-- C-11.3, s. 127: Committee must examine or carry out additional assigned matters in its mission. -/
def LongueuilTransitionAdditionalMandateDutyApplies (governmentEntrustedMatterOrMandate withinCommitteeMission : Prop) : Prop :=
  governmentEntrustedMatterOrMandate ∧ withinCommitteeMission

/-- C-11.3, s. 128: Committee reports activity on mandate end or request. -/
def LongueuilTransitionActivitiesReportingDutyTriggered (mandateEnded ministerRequestedReport : Prop) : Prop :=
  mandateEnded ∨ ministerRequestedReport

/-- C-11.3, s. 129: Committee furnishes activity information required by Minister. -/
def LongueuilTransitionMinisterActivitiesInformationDutyTriggered (ministerRequiresInformationAboutCommitteeActivities : Prop) : Prop :=
  ministerRequiresInformationAboutCommitteeActivities

/-- C-11.3, s. 130: First general election polling date November 4, 2001. -/
def longueuilFirstGeneralElectionDate : Nat :=
  20011104

/-- C-11.3, s. 131: Crediting qualifying predecessor connection before January 1, 2002. -/
def LongueuilTransitionPre2002QualifyingPeriodCounts (periodBeforeJanuary1Of2002 coveredPredecessorResidencePropertyOrBusinessOccupancy : Prop) : Prop :=
  periodBeforeJanuary1Of2002 ∧ coveredPredecessorResidencePropertyOrBusinessOccupancy

/-- C-11.3, s. 132: Initial candidacy and dual office exception for predecessor councillor. -/
def LongueuilTransitionDualOfficeFirstElectionGate (firstGeneralElection predecessorCouncilMember electedOrAppointedToCityCouncil : Prop) : Prop :=
  firstGeneralElection ∧ predecessorCouncilMember ∧ electedOrAppointedToCityCouncil

/-- C-11.3, s. 133: Minister fixes first meeting or reschedules if missed. -/
def LongueuilTransitionMinisterFirstCouncilMeetingSettingDutyApplies (firstCouncilMeetingNeeded priorScheduledFirstMeetingNotHeld : Prop) : Prop :=
  firstCouncilMeetingNeeded ∨ priorScheduledFirstMeetingNotHeld

/-- C-11.3, s. 133.1: Official-capacity deeming for specified preconstitution personnel duties. -/
def LongueuilTransitionPersonnelPreconstitutionDutiesDeemedOfficial (appointedOrIntegratedIntoCityStaff necessaryForCoveredCouncilBusiness performedBeforeConstitution : Prop) : Prop :=
  appointedOrIntegratedIntoCityStaff ∧ necessaryForCoveredCouncilBusiness ∧ performedBeforeConstitution

/-- C-11.3, s. 134: Council adopts transition budget with or without amendment. -/
def LongueuilTransitionCityMustAdoptPrepared2002Budget (transitionCommitteePreparedBudget forFiscal2002 : Prop) : Prop :=
  transitionCommitteePreparedBudget ∧ forFiscal2002

/-- C-11.3, s. 134.1: Offset other municipal remuneration from covered first remuneration. -/
def longueuilTransitionFirstRemunerationNetAmount (municipalRemuneration otherMunicipalityRemunerationSamePeriod : Nat) : Nat :=
  municipalRemuneration - otherMunicipalityRemunerationSamePeriod

/-- C-11.3, s. 135: Statutory end date for sections 86–88.6. -/
def longueuilTransitionSections86Through88Point6EndDate : Nat :=
  20211231

/-- C-11.3, s. 136: Repeals covered predecessor special provisions from January 1, 2002 subject to exceptions. -/
def LongueuilTransitionPredecessorSpecialProvisionRepealGate (specialProvisionGovernsCoveredMunicipality section9OrderOverrides protectedValidationTitleOrPropertyPower : Prop) : Prop :=
  specialProvisionGovernsCoveredMunicipality ∧ ¬ section9OrderOverrides ∧ ¬ protectedValidationTitleOrPropertyPower

end QuebecLaw.LongueuilCharter.Provisions165To205
