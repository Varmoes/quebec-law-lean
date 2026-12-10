/-! Partial models for E-8.1 archive positions 51–100. -/

namespace QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions051To100

/-- Verify the historical edition separately from the repeal date and any saving. -/
def historicalApplicability (verifiedVersion : Prop) (eventDate : Nat)
    (verifiedSaving : Prop) : Prop :=
  verifiedVersion ∧ (eventDate < 19890701 ∨ verifiedSaving)


/-- Section 51. Complaint merits and recommendation. -/
def complaintCommitteeDutiesMet (applies : Prop) (meritsExamined recommendationMadeToMinister : Prop) : Prop :=
  applies ∧ (meritsExamined ∧ recommendationMadeToMinister)

/-- Section 52. Educational plan and social and cultural objectives. -/
def schoolObjectsMet (applies : Prop) (educatesWithinPlan promotesSocialAndCulturalCommunityInterests : Prop) : Prop :=
  applies ∧ (educatesWithinPlan ∧ promotesSocialAndCulturalCommunityInterests)

/-- Section 53. Board establishes school under principal and identifies required particulars. -/
def schoolEstablishmentMeetsCoreRequirements (applies : Prop) (establishedByBoard underPrincipal nameAndLocationDetermined propertyAndProgramsIdentified : Prop) : Prop :=
  applies ∧ (establishedByBoard ∧ underPrincipal ∧ nameAndLocationDetermined ∧ propertyAndProgramsIdentified)

/-- Section 54. School board can amend or revoke in keeping with immovable property plan. -/
def schoolDeedChangeAuthorized (applies : Prop) (boardAmendsOrRevokes alignsWithThreeYearPlan : Prop) : Prop :=
  applies ∧ (boardAmendsOrRevokes ∧ alignsWithThreeYearPlan)

/-- Section 55. Statutory public and common status. -/
def schoolIsPublicAndCommon (applies : Prop) (schoolUnderAct : Prop) : Prop :=
  applies ∧ (schoolUnderAct)

/-- Section 56. Minister may establish school under agreement for regional or province-wide access. -/
def ministerMayEstablishRegionalOrProvincialSchool (applies : Prop) (agreementWithBoard underBoardJurisdiction openRegionOrProvince : Prop) : Prop :=
  applies ∧ (agreementWithBoard ∧ underBoardJurisdiction ∧ openRegionOrProvince)

/-- Section 57. Ordinary membership requirements. -/
def schoolCouncilMembershipRequirementsMet (applies : Prop) (parentsElectedByPeers teachersElectedByPeers eligiblePupilsElected : Prop) (teachers professionalOrSupportMember pupilMembers : Nat) : Prop :=
  applies ∧ (parentsElectedByPeers ∧ teachersElectedByPeers ∧ eligiblePupilsElected ∧ 2 ≤ teachers ∧ professionalOrSupportMember = 1 ∧ pupilMembers = 2)

/-- Section 58. Principal and relevant ward commissioner have no vote. -/
def principalOrWardCommissionerAttendsWithoutVote (applies : Prop) (principal wardCommissioner : Prop) : Prop :=
  applies ∧ (principal ∨ wardCommissioner)

/-- Section 59. Fifteen-member maximum and strict parent majority including eligible community representative. -/
def councilVotingCompositionCompliant (applies : Prop) (votingMembers parentVoices : Nat) : Prop :=
  applies ∧ (votingMembers ≤ 15 ∧ parentVoices ≤ votingMembers ∧ votingMembers < 2 * parentVoices)

/-- Section 60. Required written meeting call before September 30. -/
def parentElectionMeetingNoticeCompliant (applies : Prop) (principalCalledInWriting parentsOfAttendingPupils beforeSeptember30 : Prop) : Prop :=
  applies ∧ (principalCalledInWriting ∧ parentsOfAttendingPupils ∧ beforeSeptember30)

/-- Section 61. Annual teacher election timing and procedure. -/
def teachersElectionMeetingTimely (applies : Prop) (teacherMeeting beforeSeptember30 collectiveAgreementTermsIfAnyMet : Prop) : Prop :=
  applies ∧ (teacherMeeting ∧ beforeSeptember30 ∧ collectiveAgreementTermsIfAnyMet)

/-- Section 62. Biennial elections for professional and support representative. -/
def professionalAndSupportElectionMeetingTimely (applies : Prop) (eligibleStaff biennialMeeting beforeSeptember30 correctProcedure : Prop) : Prop :=
  applies ∧ (eligibleStaff ∧ biennialMeeting ∧ beforeSeptember30 ∧ correctProcedure)

/-- Section 63. Pupil election before September 30 under consulted rules. -/
def pupilElectionCompliant (applies : Prop) (principalPresided beforeSeptember30 rulesSetAfterConsultation : Prop) : Prop :=
  applies ∧ (principalPresided ∧ beforeSeptember30 ∧ rulesSetAfterConsultation)

/-- Section 64. Specified election failures do not prevent council formation. -/
def formationNotBarredByVacancy (applies : Prop) (teacherProfessionalSupportOrPupilElectionFailure : Prop) : Prop :=
  applies ∧ (teacherProfessionalSupportOrPupilElectionFailure)

/-- Section 65. Ordinary two-year terms with one-year stagger for half of first multi-member group representatives. -/
def councilRepresentativeTermYears (selectedForFirstStaggeredTerm : Bool) : Nat :=
  if selectedForFirstStaggeredTerm then 1 else 2

/-- Section 66. Holdover until reappointed or replaced. -/
def memberHoldover (applies : Prop) (memberInOffice reappointedOrReplaced : Prop) : Prop :=
  applies ∧ (memberInOffice ∧ ¬ reappointedOrReplaced)

/-- Section 67. Required replacement mode and term limitation. -/
def vacancyReplacementCompliant (applies : Prop) (departureOrDisqualification originalModeOfAppointment onlyRemainingTerm : Prop) : Prop :=
  applies ∧ (departureOrDisqualification ∧ originalModeOfAppointment ∧ onlyRemainingTerm)

/-- Section 68. Chair must be parent representative outside board staff. -/
def eligibleCouncilChair (applies : Prop) (parentRepresentative boardStaff : Prop) : Prop :=
  applies ∧ (parentRepresentative ∧ ¬ boardStaff)

/-- Section 69. Principal presides before chair election. -/
def principalPresidesPendingElection (applies : Prop) (chairElected : Prop) : Prop :=
  applies ∧ (¬ chairElected)

/-- Section 70. One-year term, renewable. -/
def chairTermYears : Nat :=
  1

/-- Section 71. Chair conducts meetings and performs council assignments. -/
def chairFunctionsMet (applies : Prop) (conductsMeetings performsAssignedDuties : Prop) : Prop :=
  applies ∧ (conductsMeetings ∧ performsAssignedDuties)

/-- Section 72. Council appoints member as absent chair substitute. -/
def replacementChairAppointment (applies : Prop) (chairAbsent replacementIsMember appointedByCouncil : Prop) : Prop :=
  applies ∧ (chairAbsent ∧ replacementIsMember ∧ appointedByCouncil)

/-- Section 73. Strict majority and three-person minimum. -/
def councilQuorumMet (applies : Prop) (presentVotingMembers votingMembers : Nat) : Prop :=
  applies ∧ (3 ≤ presentVotingMembers ∧ presentVotingMembers ≤ votingMembers ∧ votingMembers < 2 * presentVotingMembers)

/-- Section 73. Strict majority and three-person minimum. -/
def boardMaySuspendCouncilFunctions (applies : Prop) (unableToFormQuorum : Prop) (consecutiveWeeks : Nat) : Prop :=
  applies ∧ (unableToFormQuorum ∧ 6 ≤ consecutiveWeeks)

/-- Section 74. Majority of votes cast and chair's tie-breaking vote. -/
def ordinaryVoteCarries (applies : Prop) (votesFor votesCast : Nat) : Prop :=
  applies ∧ (votesCast < 2 * votesFor)

/-- Section 74. Majority of votes cast and chair's tie-breaking vote. -/
def chairMayCastTieVote (applies : Prop) (votesEquallyDivided : Prop) : Prop :=
  applies ∧ (votesEquallyDivided)

/-- Section 75. Council sets internal management rules. -/
def councilEstablishesInternalRules (applies : Prop) (actorIsSchoolCouncil : Prop) : Prop :=
  applies ∧ (actorIsSchoolCouncil)

/-- Section 76. Good-faith immunity for duties. -/
def memberProtectedFromProsecution (applies : Prop) (schoolCouncilMember goodFaith actInDischargeOfDuties : Prop) : Prop :=
  applies ∧ (schoolCouncilMember ∧ goodFaith ∧ actInDischargeOfDuties)

/-- Section 77. School aims determined locally and made part of educational plan. -/
def schoolAimsComply (applies : Prop) (determinedByCouncil consistentWithNeighbourhoodOrCommunity partOfEducationalPlan : Prop) : Prop :=
  applies ∧ (determinedByCouncil ∧ consistentWithNeighbourhoodOrCommunity ∧ partOfEducationalPlan)

/-- Section 78. Historical power to integrate beliefs or values into plan. -/
def religiousValuesIntegrationPermitted (applies : Prop) (schoolCouncil denominationalBeliefsAndValues educationalPlan : Prop) : Prop :=
  applies ∧ (schoolCouncil ∧ denominationalBeliefsAndValues ∧ educationalPlan)

/-- Section 79. Historical recognition or withdrawal application following consultation. -/
def confessionalRecognitionApplicationPermitted (applies : Prop) (parentsConsultedByBoardUnderRegulation properCatholicOrProtestantCommittee recognitionOrWithdrawal : Prop) : Prop :=
  applies ∧ (parentsConsultedByBoardUnderRegulation ∧ properCatholicOrProtestantCommittee ∧ recognitionOrWithdrawal)

/-- Section 80. Narrow historical rule concerning Charter sections 3 and 10 and religious difference alone. -/
def differenceAloneInsufficientForSpecifiedPrejudice (applies : Prop) (qualifyingPlanIntegrationOrRecognition differenceOfBeliefOnly : Prop) : Prop :=
  applies ∧ (qualifyingPlanIntegrationOrRecognition ∧ differenceOfBeliefOnly)

/-- Section 81. Plan implementation and evaluation. -/
def councilReviewsImplementation (applies : Prop) (ensuresPlanPursued evaluatesEducationalPlan : Prop) : Prop :=
  applies ∧ (ensuresPlanPursued ∧ evaluatesEducationalPlan)

/-- Section 82. Three matters on which council advises board. -/
def adviceDutyWithinScope (applies : Prop) (planImplementation betterServiceOrganization conflictPreventionOrResolution : Prop) : Prop :=
  applies ∧ (planImplementation ∨ betterServiceOrganization ∨ conflictPreventionOrResolution)

/-- Section 83. Required content, date and form for needs report. -/
def schoolNeedsReportingCompliant (applies : Prop) (dateAndFormSpecified personnelNeeds goodsAndServicesNeeds premisesNeeds : Prop) : Prop :=
  applies ∧ (dateAndFormSpecified ∧ personnelNeeds ∧ goodsAndServicesNeeds ∧ premisesNeeds)

/-- Section 84. Estimates submitted for approval including committee operations. -/
def annualSchoolBudgetEstimatesCompliant (applies : Prop) (preparedByCouncil submittedForBoardApproval includesCommitteeOperationsFunding : Prop) : Prop :=
  applies ∧ (preparedByCouncil ∧ submittedForBoardApproval ∧ includesCommitteeOperationsFunding)

/-- Section 85. Council control subject to board norms and agreements and statutory election use. -/
def schoolPremisesDecisionCompliant (applies : Prop) (councilDetermination boardBylawsMet boardAgreementsRespected electoralUseObligationsMet : Prop) : Prop :=
  applies ∧ (councilDetermination ∧ boardBylawsMet ∧ boardAgreementsRespected ∧ electoralUseObligationsMet)

/-- Section 86. Resource apportionment disregards own service revenues except premises leases. -/
def schoolServiceRevenueExcludedFromApportionment (applies : Prop) (revenuesFromSchoolOrganizedService fromPremisesLeasing : Prop) : Prop :=
  applies ∧ (revenuesFromSchoolOrganizedService ∧ ¬ fromPremisesLeasing)

/-- Section 87. Mandatory allowance of requested elementary day care. -/
def primaryDaycareMustBeAllowed (applies : Prop) (elementaryPupils parentsRequested schoolPremises : Prop) : Prop :=
  applies ∧ (elementaryPupils ∧ parentsRequested ∧ schoolPremises)

/-- Section 88. Separate majorities among parent and teacher members. -/
def delegationToSchoolCouncilAuthorized (applies : Prop) (boardDelegates : Prop) (parentsConsenting parentMembers teachersConsenting teacherMembers : Nat) : Prop :=
  applies ∧ (boardDelegates ∧ parentsConsenting ≤ parentMembers ∧ teachersConsenting ≤ teacherMembers ∧ parentMembers < 2 * parentsConsenting ∧ teacherMembers < 2 * teachersConsenting)

/-- Section 89. Annual public activity report. -/
def schoolCouncilReportCompliant (applies : Prop) (annualActivityReport madePublic : Prop) : Prop :=
  applies ∧ (annualActivityReport ∧ madePublic)

/-- Section 90. Principal appointed by board under consulted criteria. -/
def principalAppointmentCompliant (applies : Prop) (boardAppoints councilConsultedAboutSelectionCriteria selectionCriteriaMet : Prop) : Prop :=
  applies ∧ (boardAppoints ∧ councilConsultedAboutSelectionCriteria ∧ selectionCriteriaMet)

/-- Section 91. Assistant appointment and principal participation. -/
def assistantPrincipalAppointmentCompliant (applies : Prop) (boardAppointment councilConsultedAboutSelectionCriteria criteriaMet principalParticipated : Prop) : Prop :=
  applies ∧ (boardAppointment ∧ councilConsultedAboutSelectionCriteria ∧ criteriaMet ∧ principalParticipated)

/-- Section 92. Designated assistant substitutes in absence. -/
def assistantMaySubstituteForPrincipal (applies : Prop) (designatedByPrincipal principalAbsent : Prop) : Prop :=
  applies ∧ (designatedByPrincipal ∧ principalAbsent)

/-- Section 93. Day-to-day management and enforcement under board director general. -/
def principalManagementRequirements (applies : Prop) (underDirectorGeneralAuthority dayToDayManagement enforcesGoverningProvisions : Prop) : Prop :=
  applies ∧ (underDirectorGeneralAuthority ∧ dayToDayManagement ∧ enforcesGoverningProvisions)

/-- Section 94. Principal supports council through plan and participation duties. -/
def principalCouncilSupportDutiesMet (applies : Prop) (presidesOverPlanImplementationAndEvaluation promotesParentPupilAndStaffParticipation : Prop) : Prop :=
  applies ∧ (presidesOverPlanImplementationAndEvaluation ∧ promotesParentPupilAndStaffParticipation)

/-- Section 95. Policy implementation, quality services, schedule and attendance. -/
def principalServiceDeliveryDutiesMet (applies : Prop) (officialPolicyImplemented qualityServices scheduleWithinBoardCalendar attendanceRollsKept : Prop) : Prop :=
  applies ∧ (officialPolicyImplemented ∧ qualityServices ∧ scheduleWithinBoardCalendar ∧ attendanceRollsKept)

/-- Section 96. Adapted program after consultation and under board norms. -/
def adaptedServiceProgramEstablished (applies : Prop) (qualifyingPupil adaptedProgram pupilParentsAndRelevantStaffConsulted boardBylawNormsMet : Prop) : Prop :=
  applies ∧ (qualifyingPupil ∧ adaptedProgram ∧ pupilParentsAndRelevantStaffConsulted ∧ boardBylawNormsMet)

/-- Section 97. Staff assignments under applicable terms. -/
def staffAllocationCompliant (applies : Prop) (principalAssignsDuties applicableCollectiveAgreementOrRegulationMet : Prop) : Prop :=
  applies ∧ (principalAssignsDuties ∧ applicableCollectiveAgreementOrRegulationMet)

/-- Section 98. Principal responsible for material and financial resources. -/
def principalManagesSchoolResources (applies : Prop) (schoolMaterialOrFinancialResources : Prop) : Prop :=
  applies ∧ (schoolMaterialOrFinancialResources)

/-- Section 99. Written delegation required for mandatory board-assigned duties. -/
def principalMustPerformBoardDelegation (applies : Prop) (boardDelegatesInWriting : Prop) : Prop :=
  applies ∧ (boardDelegatesInWriting)

/-- Section 100. Written parent meeting call, committee formation and 15-member cap. -/
def parentsCommitteeFormationCompliant (applies : Prop) (writtenCall beforeSeptember30 parentsChooseCompositionAndElect : Prop) (members : Nat) : Prop :=
  applies ∧ (writtenCall ∧ beforeSeptember30 ∧ parentsChooseCompositionAndElect ∧ members ≤ 15)

end QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions051To100
