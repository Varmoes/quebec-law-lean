namespace QuebecLaw.MontrealCharter.Provisions101To150

/-- C-11.4 s. 57.1.24. Bars compelled testimony and document production. -/
def inspectorGeneralOfficialInformationCompulsionBarred
    (coveredInspectorEmployeeOrProfessional obtainedInDuties testimonyOrProductionSought : Prop) :
      Prop :=
  coveredInspectorEmployeeOrProfessional ∧ obtainedInDuties ∧ testimonyOrProductionSought

/-- C-11.4 s. 57.1.25. Carves value-for-money work out of audit.. -/
def inspectorGeneralAuditScopeComplies (includesValueForMoneyAssessment : Prop) : Prop :=
  ¬ includesValueForMoneyAssessment

/-- C-11.4 s. 57.2. Establishment and statutory name.. -/
def montrealPublicServiceCommissionName : String := "Commission de la fonction publique de Montréal"

/-- C-11.4 s. 57.3. City by-law must fix the membership count.. -/
def publicServiceCommissionSizePrescriptionComplies
    (cityCouncilSpecifiedMemberCountByBylaw : Prop) : Prop :=
  cityCouncilSpecifiedMemberCountByBylaw

/-- C-11.4 s. 57.4. Two oversight duties. -/
def publicServiceCommissionStaffingReviewComplies
    (ascertainsStaffingImpartialityAndFairness ascertainsOtherWorkforcePolicyImpartialityAndFairness
      : Prop) : Prop :=
  ascertainsStaffingImpartialityAndFairness ∧ ascertainsOtherWorkforcePolicyImpartialityAndFairness

/-- C-11.4 s. 57.5. Recommendation originates internally or on qualifying request.. -/
def publicServiceCommissionRecommendationMayIssue
    (ownInitiative requestByCityCouncilOrExecutiveOrBorough considersAppropriate : Prop) : Prop :=
  (ownInitiative ∨ requestByCityCouncilOrExecutiveOrBorough) ∧ considersAppropriate

/-- C-11.4 s. 57.6. Internal management rules established by commission.. -/
def publicServiceCommissionInternalRulesDutyMet
    (commissionEstablishedInternalManagementRules : Prop) : Prop :=
  commissionEstablishedInternalManagementRules

/-- C-11.4 s. 57.7. Appointment, leadership count and terms.. -/
def publicServiceCommissionAppointmentRequirements
    (viceChairs : Nat) (membersAppointedByCityCouncil chairAndViceChairsFromMembers
      termsAndRemunerationAndConditionsSet : Prop) : Prop :=
  membersAppointedByCityCouncil ∧ chairAndViceChairsFromMembers ∧ (viceChairs = 1 ∨ viceChairs = 2)
    ∧ termsAndRemunerationAndConditionsSet

/-- C-11.4 s. 57.8. Council member appointment disqualification.. -/
def publicServiceCommissionCouncilDisqualification
    (cityCouncilMember boroughCouncilMember : Prop) : Prop :=
  cityCouncilMember ∨ boroughCouncilMember

/-- C-11.4 s. 72. Membership counts and representational conditions. -/
def publicSafetyCommitteeCompositionComplies
    (total governmentAppointees councilDesignates : Nat)
      (designatedFromAgglomerationMunicipalCouncils chairAndTwoViceChairs
      specifiedLocalAndOppositionRepresentation : Prop) : Prop :=
  total = 9 ∧ governmentAppointees = 1 ∧ councilDesignates = 8 ∧
    designatedFromAgglomerationMunicipalCouncils ∧ chairAndTwoViceChairs ∧
    specifiedLocalAndOppositionRepresentation

/-- C-11.4 s. 73. Public safety examination and recommendation trigger.. -/
def publicSafetyCommitteeMayExamine
    (concernsPublicSafety councilOrExecutiveRequest ownInitiative : Prop) : Prop :=
  concernsPublicSafety ∧ (councilOrExecutiveRequest ∨ ownInitiative)

/-- C-11.4 s. 74. At least four annual meetings, including at least two public.. -/
def publicSafetyMeetingCadenceComplies (annualMeetings publicMeetings : Nat) : Prop :=
  4 ≤ annualMeetings ∧ 2 ≤ publicMeetings ∧ publicMeetings ≤ annualMeetings

/-- C-11.4 s. 75. Establishment and statutory name.. -/
def montrealPublicConsultationOfficeName : String := "Office de consultation publique de Montréal"

/-- Common two-thirds vote calculation for public consultation office decisions. -/
def officeTwoThirdsOfVotesCast (votesFor votesCast : Nat) : Prop :=
  0 < votesCast ∧ votesFor ≤ votesCast ∧ 2 * votesCast ≤ 3 * votesFor

/-- C-11.4 s. 76. Presidential appointment, majority, competence and term. -/
def consultationPresidentDesignationComplies
    (votesFor votesCast termYears : Nat) (specialConsultationCompetence fullTime : Prop) : Prop :=
  officeTwoThirdsOfVotesCast votesFor votesCast ∧ termYears ≤ 4 ∧ specialConsultationCompetence ∧ fullTime

/-- C-11.4 s. 77. Additional appointment gate and period. -/
def additionalConsultationCommissionerAppointmentAllowed
    (votesFor votesCast : Nat) (presidentRequested selectedFromExecutiveList consultationCompetence
      appointmentPeriodInResolution : Prop) : Prop :=
  officeTwoThirdsOfVotesCast votesFor votesCast ∧ presidentRequested ∧ selectedFromExecutiveList ∧
    consultationCompetence ∧ appointmentPeriodInResolution

/-- C-11.4 s. 77.1. Ethics code adoption and approval.. -/
def consultationOfficeCommissionerEthicsCodeComplies
    (officeAdopted appliesToCommissioners cityCouncilApproved : Prop) : Prop :=
  officeAdopted ∧ appliesToCommissioners ∧ cityCouncilApproved

/-- C-11.4 s. 78. Councillor exclusion for both offices. -/
def consultationOfficeDisqualified
    (commissionerRole cityOrBoroughCouncillor cityOfficerOrEmployee : Prop) : Prop :=
  cityOrBoroughCouncillor ∨ (commissionerRole ∧ cityOfficerOrEmployee)

/-- C-11.4 s. 79. Remuneration by-law vote and separate expense reimbursement rule.. -/
def consultationRemunerationBylawApproved (votesFor votesCast : Nat) (bylaw : Prop) : Prop :=
  bylaw ∧ officeTwoThirdsOfVotesCast votesFor votesCast

/-- C-11.4 s. 80. Ex officio treasurer. -/
def consultationOfficeTreasurerQualified (cityTreasurer designatedAssistant : Prop) : Prop :=
  cityTreasurer ∨ designatedAssistant

/-- C-11.4 s. 81. City audit and 120-day reporting. -/
def consultationOfficeAuditTimely
    (daysFromFiscalYearEnd : Nat) (cityAuditorAudited cityCouncilReceivedReport : Prop) : Prop :=
  daysFromFiscalYearEnd ≤ 120 ∧ cityAuditorAudited ∧ cityCouncilReceivedReport

/-- C-11.4 s. 82. Sufficient funds, minimum by-law and certificate.. -/
def consultationOfficeFundingRequirements
    (necessaryFundsProvided annualMinimumPrescribedByBylaw treasurerCertificateIncludesMinimum :
      Prop) : Prop :=
  necessaryFundsProvided ∧ annualMinimumPrescribedByBylaw ∧ treasurerCertificateIncludesMinimum

/-- C-11.4 s. 83. Selected non-borough amendment consultation. -/
def planningProgramAmendmentConsultationRequired
    (draftBylawAmendsPlanningProgram adoptedByBoroughCouncil : Prop) : Prop :=
  draftBylawAmendsPlanningProgram ∧ ¬ adoptedByBoroughCouncil

/-- C-11.4 s. 57.1.24. Good-faith official acts and omissions of the inspector's staff. -/
def inspectorGeneralProsecutionBarred
    (inspectorGeneralOrDirectedEmployee goodFaith performanceOfDuties : Prop) : Prop :=
  inspectorGeneralOrDirectedEmployee ∧ goodFaith ∧ performanceOfDuties

/-- C-11.4 s. 57.1.24. Publication protection extends to good-faith extracts or summaries. -/
def reportPublicationCivilActionBarred
    (publicationOfReportMadeUnderAct goodFaithPublicationOfExtractOrSummary : Prop) : Prop :=
  publicationOfReportMadeUnderAct ∨ goodFaithPublicationOfExtractOrSummary

/-- C-11.4 s. 57.1.24. Judicial review and injunction restriction preserves jurisdictional review. -/
def inspectorGeneralRecourseBarred
    (specifiedActorInOfficialCapacity judicialReviewOrInjunction questionOfJurisdiction : Prop) :
    Prop :=
  specifiedActorInOfficialCapacity ∧ judicialReviewOrInjunction ∧ ¬ questionOfJurisdiction

/-- C-11.4 s. 79. Authorized official expenses must be reimbursed. -/
def consultationOfficeExpenseReimbursementDue
    (presidentOrCommissioner authorizedExpense incurredInFunctions : Prop) : Prop :=
  presidentOrCommissioner ∧ authorizedExpense ∧ incurredInFunctions

end QuebecLaw.MontrealCharter.Provisions101To150
