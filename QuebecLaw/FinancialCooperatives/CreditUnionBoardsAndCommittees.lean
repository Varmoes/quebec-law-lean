import Std

namespace QuebecLaw.FinancialCooperatives.CreditUnionBoardsAndCommittees

/-- Section 243, selected governance duties. Each supplied obligation concerns
the union and the credit union board within the applicable statutory scope. -/
def coreBoardDutiesCompliedWith (operationsAndUnionCompliant soundAndPrudentManagement
    isFederationMember requiredUnaffiliatedUnionPolicyEstablished staffedSupervisoryBoard
    requiredRegistersKeptAndPreserved : Prop) : Prop :=
  operationsAndUnionCompliant ∧ soundAndPrudentManagement ∧
    (¬ isFederationMember → requiredUnaffiliatedUnionPolicyEstablished) ∧
    staffedSupervisoryBoard ∧ requiredRegistersKeptAndPreserved

/-- Section 243.1. -/
def complaintHandlingComplies (receivedMemberComplaint ethicsOrConductComplaint
    informedBoardOfSupervision repliedToComplainant : Prop) : Prop :=
  receivedMemberComplaint → (ethicsOrConductComplaint → informedBoardOfSupervision) ∧ repliedToComplainant

def mayTakeComplaintToFederation (unsatisfiedWithBoardReply : Prop) : Prop :=
  unsatisfiedWithBoardReply

/-- Section 244. -/
def boardSizeValid (directors : Nat) (fixedByBylaws : Prop) : Prop :=
  5 ≤ directors ∧ directors ≤ 15 ∧ fixedByBylaws

/-- Sections 245 and 260.1. The election group is created under the union's
by-laws. A director or supervisor elected by a group can only be removed
by members entitled to elect that person. -/
def groupedMemberElectionPermitted (bylawsCreateGroupsAndAllocateSeats : Prop) : Prop :=
  bylawsCreateGroupsAndAllocateSeats

def dismissalOfGroupElectedMemberPermitted (dismissersEntitledToElect : Prop) : Prop :=
  dismissersEntitledToElect

/-- Section 246. -/
def directorBoardOfficerSelectionComplies (atOrAfterOrganizationOrAnnualMeeting
    selectedPresidentVicePresidentAndSecretaryFromBoard : Prop) : Prop :=
  atOrAfterOrganizationOrAnnualMeeting ∧ selectedPresidentVicePresidentAndSecretaryFromBoard

/-- Section 246.1. -/
def presidentRemunerationComplies (consistentWithFederationStandards : Prop) : Prop :=
  consistentWithFederationStandards

/-- Section 247. -/
def vicePresidentMustReplacePresident (presidentAbsent presidentUnableToAct : Prop) : Prop :=
  presidentAbsent ∨ presidentUnableToAct

/-- Section 248. -/
def boardMeetingValidlyCalled (presidentCalled twoBoardMembersCalled
    compliesWithBylaws federationCalled : Prop) : Prop :=
  ((presidentCalled ∨ twoBoardMembersCalled) ∧ compliesWithBylaws) ∨ federationCalled

/-- Section 249. -/
def directorMeetingQuorum (present boardMembers : Nat) (bylawQuorum : Option Nat) : Prop :=
  match bylawQuorum with
  | some minimum => minimum ≤ present
  | none => boardMembers < 2 * present

/-- Section 250. -/
def executiveCommitteeCompositionComplies (committeeMembers directors : Nat)
    (authorizedByBylaws allMembersAreDirectors includesPresidentVicePresidentOrSecretary : Prop) :
    Prop :=
  3 ≤ committeeMembers ∧ 2 * committeeMembers ≤ directors ∧ authorizedByBylaws ∧
    allMembersAreDirectors ∧ includesPresidentVicePresidentOrSecretary

/-- Section 251. -/
def executiveCommitteeMayExercisePower (delegatedByBoard : Prop) : Prop := delegatedByBoard

/-- Section 252. -/
def mayAppointExecutiveCommitteeSubstitute (vacancyExists directorsAppoint
    appointmentForRemainderOfTerm : Prop) : Prop :=
  vacancyExists ∧ directorsAppoint ∧ appointmentForRemainderOfTerm

/-- Section 253. -/
def appliesToExecutiveCommitteeWithAdaptations (sectionNumber : Nat) : Prop :=
  (236 ≤ sectionNumber ∧ sectionNumber ≤ 241) ∨ sectionNumber = 249

/-- Section 253.1. The archives preserve different references for the
federation-member financial report. -/
inductive Edition where
  | french | english

def federationMemberFinancialReportSection : Edition → Nat
  | .french => 135
  | .english => 133

def auditCommitteeCompositionComplies (members : Nat) (allMembersAreDirectors : Prop) : Prop :=
  3 ≤ members ∧ allMembersAreDirectors

/-- Section 254. -/
def specialCommitteeRequired (requestedByGeneralMeeting : Prop) : Prop :=
  requestedByGeneralMeeting

def specialCommitteeSizeComplies (members : Nat) : Prop := 3 ≤ members

/-- Section 255. -/
def specialCommitteeInformationUsePermitted (authorizedByBoard relevantToMandate : Prop) : Prop :=
  authorizedByBoard ∧ relevantToMandate

/-- Section 256. -/
def specialCommitteeReportingComplies (underBoardDirection findingsAndRecommendationsToBoard
    requestedByGeneralMeeting reportedToGeneralMeeting : Prop) : Prop :=
  underBoardDirection ∧ findingsAndRecommendationsToBoard ∧
    (requestedByGeneralMeeting → reportedToGeneralMeeting)

/-- Section 257, eight statutory oversight subjects. -/
inductive SupervisionSubject where
  | ethicsAndProfessionalConduct | officerAndManagerResponsibilities | memberRights
  | economicSocialAndCooperativeEducation | cooperation | communityCommitment
  | cooperativeManagementAndCommercialValues | memberAdmissionSuspensionAndExpulsion

def supervisorySubjects : List SupervisionSubject :=
  [.ethicsAndProfessionalConduct, .officerAndManagerResponsibilities, .memberRights,
    .economicSocialAndCooperativeEducation, .cooperation, .communityCommitment,
    .cooperativeManagementAndCommercialValues, .memberAdmissionSuspensionAndExpulsion]

/-- Section 259, for an unaffiliated credit union. -/
def independentSupervisionEthicsRulesComply (daysAfterApproval : Nat)
    (rulesCoverAuditorAndPartnerContracts submittedForBoardApproval sentCopyToAuthority : Prop) :
    Prop :=
  daysAfterApproval ≤ 30 ∧ rulesCoverAuditorAndPartnerContracts ∧ submittedForBoardApproval ∧
    sentCopyToAuthority

/-- Section 260. -/
def supervisionBoardSizeComplies (members : Nat) (largerSizePrescribedByBylaw : Prop) : Prop :=
  members = 3 ∨ (3 < members ∧ largerSizePrescribedByBylaw)

/-- Section 261. -/
def supervisionBoardOfficerSelectionComplies
    (firstMeetingAfterOrganizationOrDuringOrAfterAnnualMeeting
      presidentAndSecretarySelectedFromMembers : Prop) : Prop :=
  firstMeetingAfterOrganizationOrDuringOrAfterAnnualMeeting ∧
    presidentAndSecretarySelectedFromMembers

/-- Section 262. -/
def supervisionBoardQuorum (present boardMembers : Nat) : Prop := boardMembers < 2 * present

/-- Section 263. -/
def supervisorMayRequireRecords (requestedFromOfficerManagerOrOtherEmployee
    documentsOrInformationUsefulToDuties : Prop) : Prop :=
  requestedFromOfficerManagerOrOtherEmployee ∧ documentsOrInformationUsefulToDuties

/-- Section 264. -/
def supervisionBoardMayRequireSpecialInspection (considersNecessary : Prop) : Prop :=
  considersNecessary

/-- Section 265. The required judgment about prejudice from delay is a
parameter because the two editions differ in how they express the threshold. -/
def ordinarySuspensionNoticeComplies (clearDays : Nat)
    (servedOnSubject statesGrounds statesProposedEffectiveDate statesOpportunityForObservations :
      Prop) : Prop :=
  3 ≤ clearDays ∧ servedOnSubject ∧ statesGrounds ∧ statesProposedEffectiveDate ∧
    statesOpportunityForObservations

def provisionalSuspensionWithoutNoticePermitted (durationDays : Nat)
    (boardFindsApplicableRiskOfDelay : Prop) : Prop :=
  durationDays ≤ 10 ∧ boardFindsApplicableRiskOfDelay

def suspensionReportingComplies (daysSinceSuspension : Nat)
    (boardAndFederationNotifiedInWriting officerOrManagerSuspended authorityNotifiedInWriting :
      Prop) : Prop :=
  daysSinceSuspension ≤ 5 ∧ boardAndFederationNotifiedInWriting ∧
    (officerOrManagerSuspended → authorityNotifiedInWriting)

/-- Section 266. -/
inductive EthicsBreachRecipient where
  | federationEthicsAndProfessionalConductBoard | authority
  deriving DecidableEq

def ethicsBreachNoticeRecipient (isFederationMember : Bool) : EthicsBreachRecipient :=
  if isFederationMember then .federationEthicsAndProfessionalConductBoard else .authority

/-- Section 267. -/
def supervisionBoardMayIntervene (boardFailedToResolveConflictOrEnforceEthicsRule
    followsApplicableInterventionProcedure : Prop) : Prop :=
  boardFailedToResolveConflictOrEnforceEthicsRule ∧ followsApplicableInterventionProcedure

/-- Section 268. -/
def mustNotifyBoardAndFederationImmediately (believesUnionBreachesEthicsOrConductRule : Prop) :
    Prop :=
  believesUnionBreachesEthicsOrConductRule

def mustEscalateEthicsBreachToAuthority (believesBoardAndFederationNeglectPromptNecessaryMeasures :
    Prop) : Prop :=
  believesBoardAndFederationNeglectPromptNecessaryMeasures

end QuebecLaw.FinancialCooperatives.CreditUnionBoardsAndCommittees
