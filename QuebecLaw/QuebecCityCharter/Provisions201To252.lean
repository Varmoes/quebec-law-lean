namespace QuebecLaw.QuebecCityCharter.Provisions201To252

/-- C-11.5, s. 132: Applies specified O-9 labour transfer provisions with modifications. -/
def QuebecCityAmalgamationLabourTransitionPredecessorRulesApply (qualifyingAmalgamationOrPersonnelTransfer : Prop) : Prop :=
  qualifyingAmalgamationOrPersonnelTransfer

/-- C-11.5, s. 133: Five to nine minister-designated members and designated chair. -/
def QuebecCityTransitionCommitteeCompositionSatisfied (membersDesignatedByMinister chairDesignatedFromMembers : Prop) (members : Nat) : Prop :=
  membersDesignatedByMinister ∧ chairDesignatedFromMembers ∧ 5 ≤ members ∧ members ≤ 9

/-- C-11.5, s. 134: Amalgamated municipal councillor cannot sit on transition committee. -/
def QuebecCityAmalgamatedCouncilMemberBarredFromTransitionCommittee (councilMemberOfAmalgamatedMunicipality : Prop) : Prop :=
  councilMemberOfAmalgamatedMunicipality

/-- C-11.5, s. 135: Committee is a legal person and a mandatary of the State. -/
def QuebecCityTransitionCommitteeLegalPersonAndStateMandatary (isTransitionCommittee : Prop) : Prop :=
  isTransitionCommittee

/-- C-11.5, s. 136: Member remuneration and allowances set by Minister. -/
def QuebecCityTransitionCommitteeRemunerationTermsSatisfied (memberOfCommittee amountMatchesMinisterialRemunerationAndAllowances : Prop) : Prop :=
  memberOfCommittee ∧ amountMatchesMinisterialRemunerationAndAllowances

/-- C-11.5, s. 137: Chair or authorized staff signatory for binding writing. -/
def QuebecCityTransitionCommitteeSignatoryGate (signedByChair signedByPersonnelAuthorizedUnderBylaws : Prop) : Prop :=
  signedByChair ∨ signedByPersonnelAuthorizedUnderBylaws

/-- C-11.5, s. 138: Authenticity of approved and certified minutes. -/
def QuebecCityTransitionCommitteeMinutesAuthentic (minutesApprovedByCommittee certifiedByChairOrAuthorizedPersonnel : Prop) : Prop :=
  minutesApprovedByCommittee ∧ certifiedByChairOrAuthorizedPersonnel

/-- C-11.5, s. 139: Minister appoints committee secretary and sets terms. -/
def QuebecCityTransitionSecretaryAppointmentTermsSatisfied (ministerAppointed ministerDeterminedRemunerationAndConditions : Prop) : Prop :=
  ministerAppointed ∧ ministerDeterminedRemunerationAndConditions

/-- C-11.5, s. 140: May hire necessary employees and establish conditions of employment. -/
def QuebecCityTransitionEmployeeHiringAuthority (employeesRequiredForCommitteeResponsibilities : Prop) : Prop :=
  employeesRequiredForCommitteeResponsibilities

/-- C-11.5, s. 141: Bars proceedings against covered actor for good-faith official acts. -/
def QuebecCityTransitionGoodFaithOfficialActProceedingBar (coveredMemberEmployeeOrRepresentative officialActInExerciseOfFunctions goodFaith : Prop) : Prop :=
  coveredMemberEmployeeOrRepresentative ∧ officialActInExerciseOfFunctions ∧ goodFaith

/-- C-11.5, s. 142: Minister approves borrowing and its terms. -/
def QuebecCityTransitionBorrowingApprovalSatisfied (transitionCommitteeBorrowingDecision ministerApproved borrowingMatchesApprovalTerms : Prop) : Prop :=
  transitionCommitteeBorrowingDecision ∧ ministerApproved ∧ borrowingMatchesApprovalTerms

/-- C-11.5, s. 143: Municipal body status for the Access Act. -/
def QuebecCityTransitionCommitteeAccessActMunicipalBodyStatus (isTransitionCommittee : Prop) : Prop :=
  isTransitionCommittee

/-- C-11.5, s. 144: Mandate ordinarily ends on January 1, 2002. -/
def QuebecCityTransitionMandateOrdinarilyEndsJanuary1Of2002 (onJanuary1Of2002 section9OrderProvidesOtherwise : Prop) : Prop :=
  onJanuary1Of2002 ∧ ¬ section9OrderProvidesOtherwise

/-- C-11.5, s. 145: Joint preparation of city establishment and operation. -/
def QuebecCityTransitionEstablishmentMissionApplies (participatesWithCoveredPredecessorAdministratorsAndEmployees establishesConditionsForCityOperation : Prop) : Prop :=
  participatesWithCoveredPredecessorAdministratorsAndEmployees ∧ establishesConditionsForCityOperation

/-- C-11.5, s. 146: Majority quorum at committee meetings. -/
def QuebecCityTransitionCommitteeQuorumSatisfied (members present : Nat) : Prop :=
  members < 2 * present

/-- C-11.5, s. 147: Citizen information duty during mandate subject to secrecy restriction. -/
def QuebecCityTransitionCitizenInformationDutyPartialGate (duringCommitteeTerm pertinentInformation confidentialityLimitAllowsDisclosure : Prop) : Prop :=
  duringCommitteeTerm ∧ pertinentInformation ∧ confidentialityLimitAllowsDisclosure

/-- C-11.5, s. 148: Committee may adopt internal operating by-laws. -/
def QuebecCityTransitionInternalManagementBylawAvailable (establishesCommitteeOperatingRules : Prop) : Prop :=
  establishesCommitteeOperatingRules

/-- C-11.5, s. 149: Committee may establish subcommittee to examine specific matters. -/
def QuebecCityTransitionSubcommitteeFormationAvailable (subcommitteeExaminesParticularMatters : Prop) : Prop :=
  subcommitteeExaminesParticularMatters

/-- C-11.5, s. 150: Chair may entrust specified function or examination to eligible members. -/
def QuebecCityTransitionChairDelegationAvailable (committeeOrSubcommitteeMember entrustsSpecifiedFunctionOrMatter : Prop) : Prop :=
  committeeOrSubcommitteeMember ∧ entrustsSpecifiedFunctionOrMatter

/-- C-11.5, s. 151: Committee can require covered records it considers necessary. -/
def QuebecCityTransitionRecordsDemandAvailable (coveredMunicipalityUrbanCommunityOrBody recordsBelongToCoveredEntity committeeDeemsRecordsNecessary : Prop) : Prop :=
  coveredMunicipalityUrbanCommunityOrBody ∧ recordsBelongToCoveredEntity ∧ committeeDeemsRecordsNecessary

/-- C-11.5, s. 152: Committee may require report on relevant municipal decision or matter. -/
def QuebecCityTransitionReportDemandAvailable (coveredMunicipalityUrbanCommunityOrBody decisionOrMatterWithinAndRelevantToMandate : Prop) : Prop :=
  coveredMunicipalityUrbanCommunityOrBody ∧ decisionOrMatterWithinAndRelevantToMandate

/-- C-11.5, s. 153: Information powers operate despite Access Act. -/
def QuebecCityTransitionInformationDemandPrevailsOverAccessAct (demandUnderSection151Or152 : Prop) : Prop :=
  demandUnderSection151Or152

/-- C-11.5, s. 154: Committee may use necessary covered personnel services. -/
def QuebecCityTransitionUseOfMunicipalPersonnelAvailable (officerOrEmployeeOfListedMunicipalityUrbanCommunityOrBody necessaryForResponsibilities : Prop) : Prop :=
  officerOrEmployeeOfListedMunicipalityUrbanCommunityOrBody ∧ necessaryForResponsibilities

/-- C-11.5, s. 155: Mandatory cooperation by covered predecessor municipal and urban community actors. -/
def QuebecCityTransitionCooperationDutyApplies (coveredCouncilMemberOfficerOrEmployee committeeRepresentativeActingInDuties : Prop) : Prop :=
  coveredCouncilMemberOfficerOrEmployee ∧ committeeRepresentativeActingInDuties

/-- C-11.5, s. 156: Establish an advisory committee of selected predecessor mayors when able after designation. -/
def QuebecCityTransitionMayorsAdvisoryCommitteeDutyTriggered (allTransitionMembersDesignated : Prop) : Prop :=
  allTransitionMembersDesignated

/-- C-11.5, s. 157: Approval gate for covered extended commitments decided after statutory cutoff. -/
def QuebecCityTransitionFinancialCommitmentApprovalRequired (coveredMunicipalityUrbanCommunityOrBody decisionOnOrAfterNov15Of2000 commitmentExtendsBeyondDec31Of2001 : Prop) : Prop :=
  coveredMunicipalityUrbanCommunityOrBody ∧ decisionOnOrAfterNov15Of2000 ∧ commitmentExtendsBeyondDec31Of2001

/-- C-11.5, s. 158: Committee hires and pays officers for first general election. -/
def QuebecCityTransitionFirstElectionOfficersHiringDutyApplies (officerPrescribedByMunicipalElectionAct servingFirstGeneralElection : Prop) : Prop :=
  officerPrescribedByMunicipalElectionAct ∧ servingFirstGeneralElection

/-- C-11.5, s. 159: Committee prepares borough districts for first election and early by-elections. -/
def QuebecCityTransitionDistrictDivisionDutyApplies (firstGeneralElection byElectionBeforeSecondGeneralElection : Prop) : Prop :=
  firstGeneralElection ∨ byElectionBeforeSecondGeneralElection

/-- C-11.5, s. 160: May review circumstances of covered hires after November 15, 2000. -/
def QuebecCityTransitionLateHiringReviewAvailable (section7OfficerOrEmployee hiredAfterNovember15Of2000 : Prop) : Prop :=
  section7OfficerOrEmployee ∧ hiredAfterNovember15Of2000

/-- C-11.5, s. 161: Committee must reach agreement with covered associations on statutory matters within deadline. -/
def QuebecCityTransitionCertifiedAssociationNegotiationsDutyApplies (certifiedAssociationWithinLabourCode relevantReassignmentMatter : Prop) : Prop :=
  certifiedAssociationWithinLabourCode ∧ relevantReassignmentMatter

/-- C-11.5, s. 162: Notice to Minister of Labour and incorporated O-9 procedures on incomplete agreement. -/
def QuebecCityTransitionUnresolvedNegotiationReferralTriggered (allMattersResolvedWithinPrescribedTime : Prop) : Prop :=
  ¬ allMattersResolvedWithinPrescribedTime

/-- C-11.5, s. 163: Committee negotiates designated agreement subject to section 132. -/
def QuebecCityTransitionSectorAgreementNegotiationGate (coveredAgreementForO9Sections176Point2Through176Point9 consistentWithSection132 : Prop) : Prop :=
  coveredAgreementForO9Sections176Point2Through176Point9 ∧ consistentWithSection132

/-- C-11.5, s. 164: Committee reassignment planning for covered unrepresented personnel. -/
def QuebecCityTransitionUnrepresentedPersonnelReassignmentPlanDutyApplies (officerOrEmployeeOfPredecessorMunicipalityOrUrbanCommunity unrepresentedByCertifiedAssociation : Prop) : Prop :=
  officerOrEmployeeOfPredecessorMunicipalityOrUrbanCommunity ∧ unrepresentedByCertifiedAssociation

/-- C-11.5, s. 165: Five-year cap for appointment to listed senior roles. -/
def QuebecCityTransitionPrincipalOfficerAppointmentTermSatisfied (appointeeIsDirectorGeneralClerkOrTreasurer : Prop) (termYears : Nat) : Prop :=
  appointeeIsDirectorGeneralClerkOrTreasurer ∧ termYears ≤ 5

/-- C-11.5, s. 165.1: Committee authority for joint transition departure agreement. -/
def QuebecCityTransitionDepartureIncentiveAgreementAvailable (coveredMunicipalOrUrbanCommunityOfficerOrEmployee agreedWithinQualifyingDepartureIncentiveProgram : Prop) : Prop :=
  coveredMunicipalOrUrbanCommunityOfficerOrEmployee ∧ agreedWithinQualifyingDepartureIncentiveProgram

/-- C-11.5, s. 167: First-year budget preparation and borough allocation formula. -/
def QuebecCityTransitionFirstFiscalYearBudgetDutySatisfied (firstCityBudgetPrepared boroughAllocationFormulaDetermined : Prop) : Prop :=
  firstCityBudgetPrepared ∧ boroughAllocationFormulaDetermined

/-- C-11.5, s. 168: Committee must examine or carry out additional assigned matters in its mission. -/
def QuebecCityTransitionAdditionalMandateDutyApplies (governmentEntrustedMatterOrMandate withinCommitteeMission : Prop) : Prop :=
  governmentEntrustedMatterOrMandate ∧ withinCommitteeMission

/-- C-11.5, s. 169: Committee reports activity on mandate end or request. -/
def QuebecCityTransitionActivitiesReportingDutyTriggered (mandateEnded ministerRequestedReport : Prop) : Prop :=
  mandateEnded ∨ ministerRequestedReport

/-- C-11.5, s. 170: Committee furnishes activity information required by Minister. -/
def QuebecCityTransitionMinisterActivitiesInformationDutyTriggered (ministerRequiresInformationAboutCommitteeActivities : Prop) : Prop :=
  ministerRequiresInformationAboutCommitteeActivities

/-- C-11.5, s. 171: First general election polling date November 4, 2001. -/
def quebecCityFirstGeneralElectionDate : Nat :=
  20011104

/-- C-11.5, s. 172: Crediting qualifying predecessor connection before January 1, 2002. -/
def QuebecCityTransitionPre2002QualifyingPeriodCounts (periodBeforeJanuary1Of2002 coveredPredecessorResidencePropertyOrBusinessOccupancy : Prop) : Prop :=
  periodBeforeJanuary1Of2002 ∧ coveredPredecessorResidencePropertyOrBusinessOccupancy

/-- C-11.5, s. 173: Initial candidacy and dual office exception for predecessor councillor. -/
def QuebecCityTransitionDualOfficeFirstElectionGate (firstGeneralElection predecessorCouncilMember electedOrAppointedToCityCouncil : Prop) : Prop :=
  firstGeneralElection ∧ predecessorCouncilMember ∧ electedOrAppointedToCityCouncil

/-- C-11.5, s. 174: Minister fixes first meeting or reschedules if missed. -/
def QuebecCityTransitionMinisterFirstCouncilMeetingSettingDutyApplies (firstCouncilMeetingNeeded priorScheduledFirstMeetingNotHeld : Prop) : Prop :=
  firstCouncilMeetingNeeded ∨ priorScheduledFirstMeetingNotHeld

/-- C-11.5, s. 174.1: Official-capacity deeming for specified preconstitution personnel duties. -/
def QuebecCityTransitionPersonnelPreconstitutionDutiesDeemedOfficial (appointedOrIntegratedIntoCityStaff necessaryForCoveredCouncilBusiness performedBeforeConstitution : Prop) : Prop :=
  appointedOrIntegratedIntoCityStaff ∧ necessaryForCoveredCouncilBusiness ∧ performedBeforeConstitution

/-- C-11.5, s. 175: Council adopts transition budget with or without amendment. -/
def QuebecCityTransitionCityMustAdoptPrepared2002Budget (transitionCommitteePreparedBudget forFiscal2002 : Prop) : Prop :=
  transitionCommitteePreparedBudget ∧ forFiscal2002

/-- C-11.5, s. 175.1: Offset other municipal remuneration from covered first remuneration. -/
def quebecCityTransitionFirstRemunerationNetAmount (municipalRemuneration otherMunicipalityRemunerationSamePeriod : Nat) : Nat :=
  municipalRemuneration - otherMunicipalityRemunerationSamePeriod

/-- C-11.5, s. 176: Statutory expiry date of sections 129–131.6. -/
def quebecCityTransitionSections129Through131Point6EndDate : Nat :=
  20211231

/-- C-11.5, s. 177: Repeal from January 1, 2002 with order and other exceptions. -/
def QuebecCityPriorCharterOrPredecessorProvisionRepealGate (priorQuebecCharterOrCoveredSpecialProvision section9OrderOverrides protectedValidationTitleOrPropertyPower : Prop) : Prop :=
  priorQuebecCharterOrCoveredSpecialProvision ∧ ¬ section9OrderOverrides ∧ ¬ protectedValidationTitleOrPropertyPower

end QuebecLaw.QuebecCityCharter.Provisions201To252
