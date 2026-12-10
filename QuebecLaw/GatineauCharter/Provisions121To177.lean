namespace QuebecLaw.GatineauCharter.Provisions121To177

/-- C-11.1 s. 86. Historical deadline and planning document scope. -/
def planningOrientationDocumentTimely
    (adoptedBeforeMarch31_2006 setsOrientationsAndInterventionAvenues : Prop) : Prop :=
  adoptedBeforeMarch31_2006 ∧ setsOrientationsAndInterventionAvenues

/-- C-11.1 s. 87. Commission review scope and trigger. -/
def jointPlanningCommissionExaminationAllowed
    (planningMatterWithinCoveredTerritories ownInitiative qualifyingCouncilRequest : Prop) : Prop :=
  planningMatterWithinCoveredTerritories ∧ (ownInitiative ∨ qualifyingCouncilRequest)

/-- C-11.1 s. 88. Copy duty to Commission on prescribed plan communications.. -/
def planningPlanDocumentAlsoSentToCommission
    (amendmentOrRevision planningActRequiresClerkTreasurerTransmission : Prop) : Prop :=
  amendmentOrRevision ∧ planningActRequiresClerkTreasurerTransmission

/-- C-11.1 s. 89. Consult opposite municipality and Commission before giving covered opinion.. -/
def ministerialPlanningConsultationComplies
    (opinionUnderListedSections consultedOtherMunicipality consultedCommission : Prop) : Prop :=
  opinionUnderListedSections → consultedOtherMunicipality ∧ consultedCommission

/-- C-11.1 s. 90. Historical report and fifteen-day assembly tabling. -/
def jointCommissionImplementationReportComplies
    (reportedByJan1_2007 : Prop) (daysSinceApplicableTablingTrigger : Nat) : Prop :=
  reportedByJan1_2007 ∧ daysSinceApplicableTablingTrigger ≤ 15

/-- C-11.1 s. 91. Membership range and ministerial choice for committee constituted December 20, 2000.. -/
def transitionCommitteeMembershipComplies
    (members : Nat) (designatedByMinister ministerSelectedChairFromMembers : Prop) : Prop :=
  5 ≤ members ∧ members ≤ 7 ∧ designatedByMinister ∧ ministerSelectedChairFromMembers

/-- C-11.1 s. 92. Council member excluded. -/
def transitionCommitteeCouncilDisqualification (amalgamatedMunicipalityCouncillor : Prop) : Prop :=
  amalgamatedMunicipalityCouncillor

/-- C-11.1 s. 93. Legal personality, mandate and attribution. -/
def transitionCommitteeLegalStatus (legalPerson stateMandatary bindsOnlyItselfInOwnName : Prop) : Prop :=
  legalPerson ∧ stateMandatary ∧ bindsOnlyItselfInOwnName

/-- C-11.1 s. 94. Minister determines remuneration and allowances. -/
def transitionCommitteePayConditionsComply (ministerDeterminedRemunerationAndAllowances : Prop) : Prop :=
  ministerDeterminedRemunerationAndAllowances

/-- C-11.1 s. 95. Signature and facsimile counter-signature. -/
def transitionInstrumentSignatureComplies
    (chairOrAuthorizedPersonnelSigned facsimile authorizedFacsimile countersignedByChairsDelegate :
      Prop) : Prop :=
  chairOrAuthorizedPersonnelSigned ∧ (facsimile → authorizedFacsimile ∧ countersignedByChairsDelegate)

/-- C-11.1 s. 96. Authenticity of approved and certified minutes. -/
def transitionCommitteeMinutesAuthentic
    (committeeApproved certifiedByChairOrAuthorizedStaff : Prop) : Prop :=
  committeeApproved ∧ certifiedByChairOrAuthorizedStaff

/-- C-11.1 s. 97. Secretary appointment and terms. -/
def transitionSecretaryAppointmentComplies
    (ministerAppointed ministerSetPayAndEmploymentConditions : Prop) : Prop :=
  ministerAppointed ∧ ministerSetPayAndEmploymentConditions

/-- C-11.1 s. 98. Power to obtain needed employees or expertise.. -/
def transitionPersonnelOrExpertRetentionAllowed (necessaryPersonnelOrExpertServices : Prop) : Prop :=
  necessaryPersonnelOrExpertServices

/-- C-11.1 s. 99. Official good-faith act protection. -/
def transitionCommitteeProceedingsBarred
    (coveredMemberEmployeeOrRepresentative officialAct goodFaith withinFunctions : Prop) : Prop :=
  coveredMemberEmployeeOrRepresentative ∧ officialAct ∧ goodFaith ∧ withinFunctions

/-- C-11.1 s. 100. Approval requirement for borrowing. -/
def transitionCommitteeBorrowingDecisionApproved
    (committeeBorrowingDecision ministerialApprovalObtained : Prop) : Prop :=
  committeeBorrowingDecision → ministerialApprovalObtained

/-- C-11.1 s. 101. Municipal body classification for A-2.1.. -/
def transitionCommitteeTreatedAsMunicipalBody (forAccessAndPrivacyAct : Prop) : Prop :=
  forAccessAndPrivacyAct

/-- C-11.1 s. 102. Ordinary mandate end and dissolution. -/
def transitionCommitteeOrdinaryMandateEnds (cityConstituted section9OrderOverrides : Prop) : Prop :=
  cityConstituted ∧ ¬ section9OrderOverrides

/-- C-11.1 s. 103. Cooperative transition mission. -/
def transitionCommitteeMissionActivityInScope
    (participatesWithCoveredEntities furthersTransitionConditions : Prop) : Prop :=
  participatesWithCoveredEntities ∧ furthersTransitionConditions

/-- C-11.1 s. 104. Meeting and strict majority quorum.. -/
def transitionCommitteeDecisionProcedureComplies
    (members membersPresent : Nat) (decidedAtCommitteeMeeting : Prop) : Prop :=
  decidedAtCommitteeMeeting ∧ members < 2 * membersPresent ∧ membersPresent ≤ members

/-- C-11.1 s. 105. Public information during mandate, subject to section 173.. -/
def transitionCommitteePublicInformationDuty
    (duringMandate citizenOfCoveredMunicipality relevantToMission
      subjectToConfidentialityRestriction : Prop) : Prop :=
  duringMandate ∧ citizenOfCoveredMunicipality ∧ relevantToMission ∧ ¬ subjectToConfidentialityRestriction

/-- C-11.1 s. 106. Power to adopt operating by-laws.. -/
def transitionCommitteeMayAdoptOperatingRules
    (internalManagementBylawSetsOperatingRules : Prop) : Prop :=
  internalManagementBylawSetsOperatingRules

/-- C-11.1 s. 107. Subcommittee structure and chair. -/
def transitionSubcommitteeFormationComplies
    (examinesParticularMatters committeeDeterminesModeAndMembership committeeDesignatesChair : Prop)
      : Prop :=
  examinesParticularMatters ∧ committeeDeterminesModeAndMembership ∧ committeeDesignatesChair

/-- C-11.1 s. 108. Recipients and scope of chair delegation.. -/
def transitionChairDelegationPermitted
    (delegateCommitteeOrApplicableSubcommitteeMember assignedFunctionOrExamination : Prop) : Prop :=
  delegateCommitteeOrApplicableSubcommitteeMember ∧ assignedFunctionOrExamination

/-- C-11.1 s. 109. Information and records request. -/
def transitionRecordsDemandPermitted
    (coveredEntity ownsRequestedInformationOrRecords committeeConsidersNecessaryToConsult : Prop) :
      Prop :=
  coveredEntity ∧ ownsRequestedInformationOrRecords ∧ committeeConsidersNecessaryToConsult

/-- C-11.1 s. 110. Report request related to relevant matter or decision.. -/
def transitionReportDemandPermitted (coveredEntity decisionOrMatterRelevantToMandate : Prop) : Prop :=
  coveredEntity ∧ decisionOrMatterRelevantToMandate

/-- C-11.1 s. 111. Confidentiality duty despite A-2.1 override for information demands.. -/
def transitionInformationConfidentialityDuty
    (committeeOrSubcommitteeMemberOrCommitteeEmployee informationObtainedUnder109Or110 : Prop) :
      Prop :=
  committeeOrSubcommitteeMemberOrCommitteeEmployee ∧ informationObtainedUnder109Or110

/-- C-11.1 s. 112. Use of qualified officers and employees for committee responsibilities.. -/
def transitionUseOfExternalPersonnelPermitted
    (officerOrEmployeeOfCoveredEntity committeeConsidersNecessary : Prop) : Prop :=
  officerOrEmployeeOfCoveredEntity ∧ committeeConsidersNecessary

/-- C-11.1 s. 113. Obligation to cooperate with committee personnel.. -/
def transitionCooperationRequired
    (coveredCouncilMemberOfficerOrEmployee committeeActorInFunctions : Prop) : Prop :=
  coveredCouncilMemberOfficerOrEmployee ∧ committeeActorInFunctions

/-- C-11.1 s. 114. Trigger and timing for mayoral advisory committee. -/
def transitionAdvisoryCommitteeMustBeEstablished (allMembersDesignated ableToEstablish : Prop) : Prop :=
  allMembersDesignated ∧ ableToEstablish

/-- C-11.1 s. 115. Historical commitment gate and separate employment agreement provision. -/
def transitionFinancialCommitmentAuthorizationRequired
    (coveredEntity decisionOnOrAfterNov15_2000 commitmentExtendsPastDec31_2001 : Prop) : Prop :=
  coveredEntity ∧ decisionOnOrAfterNov15_2000 ∧ commitmentExtendsPastDec31_2001

/-- C-11.1 s. 116. Committee hires and remunerates election officers for first election only. -/
def firstElectionOfficersResponsibility
    (prescribedElectionOfficer requiredForCityFirstGeneralElection : Prop) : Prop :=
  prescribedElectionOfficer ∧ requiredForCityFirstGeneralElection

/-- C-11.1 s. 117. Government order necessary for initial division. -/
def initialDistrictDivisionTakesEffect
    (ministerReceivedPreparedDivision governmentAdoptedUnderSection9 : Prop) : Prop :=
  ministerReceivedPreparedDivision ∧ governmentAdoptedUnderSection9

/-- C-11.1 s. 118. Historical personnel review routes. -/
def transitionHiringReviewAllowed
    (coveredHiringAfterNov15_2000 boardEmployeeWithoutContractualEmploymentMaintenance : Prop) :
      Prop :=
  coveredHiringAfterNov15_2000 ∨ boardEmployeeWithoutContractualEmploymentMaintenance

/-- C-11.1 s. 119. Reassignment procedure and remedies. -/
def certifiedEmployeeReassignmentAgreementCore
    (agreedWithAllCoveredCertifiedAssociations withinMinisterDeadline setsReassignmentProcedure
      includesRightsAndRemedies : Prop) : Prop :=
  agreedWithAllCoveredCertifiedAssociations ∧ withinMinisterDeadline ∧ setsReassignmentProcedure ∧
    includesRightsAndRemedies

/-- C-11.1 s. 120. Notice to Labour Minister when unresolved matters remain. -/
def transitionReassignmentFailureNoticeRequired (allRelevantMattersSettledByDeadline : Prop) : Prop :=
  ¬ allRelevantMattersSettledByDeadline

/-- C-11.1 s. 121. Binding effect of listed agreement or decision, subject to statutory scope.. -/
def transitionBargainingUnitResultBindsCity
    (qualifyingAgreementOrLabourCommissionDecision section78ConditionSatisfied : Prop) : Prop :=
  qualifyingAgreementOrLabourCommissionDecision ∧ section78ConditionSatisfied

/-- C-11.1 s. 122. Reassignment planning for unrepresented personnel. -/
def nonCertifiedEmployeeReassignmentPlanRequired
    (coveredMunicipalOrUrbanCommunityPersonnel notRepresentedByCertifiedAssociation : Prop) : Prop
      :=
  coveredMunicipalOrUrbanCommunityPersonnel ∧ notRepresentedByCertifiedAssociation

/-- C-11.1 s. 123. Maximum initial term for director general, clerk and treasurer. -/
def initialCityOfficerAppointmentTermAllowed (termYears : Nat) : Prop :=
  termYears ≤ 5

/-- C-11.1 s. 123.1. Covered persons and program condition. -/
def transitionDepartureAgreementEligible
    (coveredOfficerOrEmployee withinDepartureIncentiveProgram : Prop) : Prop :=
  coveredOfficerOrEmployee ∧ withinDepartureIncentiveProgram

/-- C-11.1 s. 125. Initial budget and supporting resolutions.. -/
def initialGatineauBudgetPreparationComplies
    (firstFiscalBudgetPrepared proposesBudgetBasisResolutions : Prop) : Prop :=
  firstFiscalBudgetPrepared ∧ proposesBudgetBasisResolutions

/-- C-11.1 s. 126. Discretionary name review, with recommendation and consultation options.. -/
def transitionCityNameReviewAllowed (ownInitiative ministerRequested : Prop) : Prop :=
  ownInitiative ∨ ministerRequested

/-- C-11.1 s. 127. Territorial and activity criteria for identifying bodies. -/
def economicDevelopmentBodyWithinTransitionStudy
    (engagedInEconomicDevelopment headOfficeOrBusinessInSection3Territory : Prop) : Prop :=
  engagedInEconomicDevelopment ∧ headOfficeOrBusinessInSection3Territory

/-- C-11.1 s. 128. Government-assigned additional matters or mandate.. -/
def additionalTransitionMandateWithinScope (governmentEntrusted inPursuitOfMission : Prop) : Prop :=
  governmentEntrusted ∧ inPursuitOfMission

/-- C-11.1 s. 129. End-of-mandate or requested report. -/
def transitionActivityReportRequired (mandateEnded ministerRequested : Prop) : Prop :=
  mandateEnded ∨ ministerRequested

/-- C-11.1 s. 130. Required provision of activity information.. -/
def transitionInformationToMinisterRequired
    (ministerRequestedInformationOnCommitteeActivities : Prop) : Prop :=
  ministerRequestedInformationOnCommitteeActivities

/-- C-11.1 s. 131. November 4, 2001 first general election.. -/
def gatineauFirstElectionPollingDate : Nat := 20011104

/-- C-11.1 s. 132. Qualifying earlier residence, ownership or occupancy treated as in city.. -/
def formerTerritorialQualificationPeriodCounts
    (beforeSection1EffectiveDate formerMunicipalityResidenceOwnershipOrOccupancy : Prop) : Prop :=
  beforeSection1EffectiveDate ∧ formerMunicipalityResidenceOwnershipOrOccupancy

/-- C-11.1 s. 133. Dual office permission for first election transition.. -/
def temporarySimultaneousCouncilOfficesPermitted
    (firstElection memberOfCoveredPriorCouncil electedOrAppointedMontrealCouncillor : Prop) : Prop
      :=
  firstElection ∧ memberOfCoveredPriorCouncil ∧ electedOrAppointedMontrealCouncillor

/-- C-11.1 s. 134. Minister sets first and any replacement council meeting.. -/
def initialGatineauCouncilMeetingFixed
    (ministerFixedPlaceDateAndTime initialMeetingNotHeld ministerFixedReplacement : Prop) : Prop :=
  ministerFixedPlaceDateAndTime ∧ (initialMeetingNotHeld → ministerFixedReplacement)

/-- C-11.1 s. 134.1. Qualifying pre-constitution functions deemed performed in office.. -/
def preConstitutionOfficialDutiesDeemed
    (appointedOrReassigned coveredNecessaryCouncilDuties performedBeforeCityConstitution : Prop) :
      Prop :=
  appointedOrReassigned ∧ coveredNecessaryCouncilDuties ∧ performedBeforeCityConstitution

/-- C-11.1 s. 135. First budget transmission and separate quarter-appropriation trigger.. -/
def firstGatineauBudgetTransmissionTimely
    (daysSinceAdoption : Nat) (fiscalYear2002 sentToMinister : Prop) : Prop :=
  fiscalYear2002 ∧ sentToMinister ∧ daysSinceAdoption ≤ 30

/-- C-11.1 s. 135.1. Offset prior municipal remuneration during statutory period. -/
def transitionOfficerNetRemunerationComplies (gross otherMunicipalRemuneration net : Nat) : Prop :=
  net + otherMunicipalRemuneration = gross

/-- C-11.1 s. 136. Discretion to retain either or both former municipalities as districts for applicable elections.. -/
def formerMunicipalityDistrictOption
    (section14Resolution qualifyingBuckinghamOrMassonAngersTerritory
      applicableElectionBeforeNextGeneralElection : Prop) : Prop :=
  section14Resolution ∧ qualifyingBuckinghamOrMassonAngersTerritory ∧
    applicableElectionBeforeNextGeneralElection

/-- C-11.1 s. 137. Expiration on December 31, 2024 for sections 75–77.6.. -/
def specifiedGatineauTransitionSectionsCutoff : Nat := 20241231

/-- C-11.1 s. 138. Replaced former charters from January 1, 2002 with order and immovable-title savings.. -/
def priorGatineauSpecialLawsRepealedAtTransition
    (formerCharterOrCoveredSpecialProvision preservedBySection9Order
      qualifyingTitleOrParticularImmovableSaving : Prop) : Prop :=
  formerCharterOrCoveredSpecialProvision ∧ ¬ preservedBySection9Order ∧ ¬
    qualifyingTitleOrParticularImmovableSaving

/-- C-11.1 s. 139. Continued Sûreté du Québec service through 2002.. -/
def buckinghamPoliceServiceContinuationApplies
    (formerBuckinghamTerritory onOrBeforeDec31_2002WithinTransition : Prop) : Prop :=
  formerBuckinghamTerritory ∧ onOrBeforeDec31_2002WithinTransition

/-- C-11.1 s. 92. Former committee members cannot stand at the first general election. -/
def formerTransitionMemberIneligibleAtFirstElection
    (actedAsTransitionMember firstGatineauGeneralElection : Prop) : Prop :=
  actedAsTransitionMember ∧ firstGatineauGeneralElection

/-- C-11.1 s. 92. Wait two years for the specified positions. -/
def formerTransitionMemberEmploymentBarred
    (yearsSinceTermEnd : Nat) (actedAsTransitionMember coveredPosition : Prop) : Prop :=
  actedAsTransitionMember ∧ coveredPosition ∧ yearsSinceTermEnd < 2

/-- C-11.1 s. 115. Employment instruments increasing remuneration and benefits. -/
def transitionEmploymentInstrumentAuthorizationRequired
    (coveredEmployer enteredOrAmendedOnOrAfterNov15_2000
      increasesRemunerationAndBenefits : Prop) : Prop :=
  coveredEmployer ∧ enteredOrAmendedOnOrAfterNov15_2000 ∧ increasesRemunerationAndBenefits

/-- C-11.1 s. 135. Interim deemed appropriation applies to one quarter at each listed date. -/
def firstBudgetInterimAppropriationApplies
    (listedQuarterStartIn2002 budgetStillPending : Prop) : Prop :=
  listedQuarterStartIn2002 ∧ budgetStillPending

end QuebecLaw.GatineauCharter.Provisions121To177
