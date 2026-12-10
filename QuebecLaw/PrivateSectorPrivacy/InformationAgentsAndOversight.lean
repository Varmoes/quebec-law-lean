namespace QuebecLaw.PrivateSectorPrivacy.InformationAgentsAndOversight

/-- Section 70. Registration obligation and personal information agent definition. -/
def agentRegistrationRequired (operatesEnterpriseInQuebec commercialActivity establishesFilesOnOthers preparesAndCommunicatesQualifyingCreditReports : Prop) : Prop :=
  operatesEnterpriseInQuebec ∧ commercialActivity ∧ establishesFilesOnOthers ∧ preparesAndCommunicatesQualifyingCreditReports

/-- Section 70.1. No claim of official endorsement from registration. -/
def registrationEndorsementClaimProhibited (informationAgent invokesCommissionRegistration claimsRecognitionOrApproval : Prop) : Prop :=
  informationAgent ∧ invokesCommissionRegistration ∧ claimsRecognitionOrApproval

/-- Section 71. Accurate, current and compliant communications. -/
def informationAgentOperationComplies (methodEstablishedAndApplied informationCommunicatedAccurateAndCurrent communicationCompliesWithAct : Prop) : Prop :=
  methodEstablishedAndApplied ∧ informationCommunicatedAccurateAndCurrent ∧ communicationCompliesWithAct

/-- Section 72. Registration, information and update duties. -/
def registrationApplicationComplies (commissionProcedure prescribedFees containsAllRequiredInformation : Prop) : Prop :=
  commissionProcedure ∧ prescribedFees ∧ containsAllRequiredInformation

/-- Section 73. Commission’s duty to register on conforming application. -/
def agentMustBeRegistered (applicationConformsToSection72 : Prop) : Prop :=
  applicationConformsToSection72

/-- Section 74. Commission register and required fields. -/
def registerContentsComply (registerCurrent agentNameAddressAndEmail privacyLeadTitleAndContacts : Prop) : Prop :=
  registerCurrent ∧ agentNameAddressAndEmail ∧ privacyLeadTitleAndContacts

/-- Section 75. Public consultation and free excerpts. -/
def registerAccessComplies (publicConsultationDuringBusinessHours personRequestsExtract extractFurnishedWithoutCharge : Prop) : Prop :=
  publicConsultationDuringBusinessHours ∧ (personRequestsExtract → extractFurnishedWithoutCharge)

/-- Section 78. Internal access and rectification rules. -/
def agentAccessAndRectificationRulesComply (rulesEstablishedAndApplied subjectAccessPermitted protectiveProcedure availableRectification : Prop) : Prop :=
  rulesEstablishedAndApplied ∧ subjectAccessPermitted ∧ protectiveProcedure ∧ availableRectification

/-- Section 79. Mandatory public information. -/
def agentPublicDisclosureComplies (holdingReportingAndReceiptDisclosed accessAndRectificationRightsDisclosed section72Paragraphs3To6Disclosed websiteExists publishedOnWebsite availableByAppropriateOtherMeans : Prop) : Prop :=
  holdingReportingAndReceiptDisclosed ∧ accessAndRectificationRightsDisclosed ∧ section72Paragraphs3To6Disclosed ∧ (websiteExists → publishedOnWebsite) ∧ (¬ websiteExists → availableByAppropriateOtherMeans)

/-- Section 79.1. Seven-year destruction and inquiry-file exception. -/
def agentDestructionRequired (personalInformationHeldByAgent collectedMoreThanSevenYearsAgo fileEstablishedForQualifyingOffenceInquiry : Prop) : Prop :=
  personalInformationHeldByAgent ∧ collectedMoreThanSevenYearsAgo ∧ ¬ fileEstablishedForQualifyingOffenceInquiry

/-- Section 80. Which Commission members exercise oversight. -/
def oversightFunctionsAssigned (functionUnder21point1DivisionVIOrThisDivision chairOrAssignedOversightMember : Prop) : Prop :=
  functionUnder21point1DivisionVIOrThisDivision ∧ chairOrAssignedOversightMember

/-- Section 80.1. Exact cross-references for action by one member. -/
def singleMemberSections : List String :=
  ["21.1", "72", "80.2", "81", "81.3", "81.4", "83", "84", "92", "95"]

/-- Section 80.1. Single-member powers and delegation. -/
def memberMayActAlone (commissionMember : Prop) (sectionNumber : String) : Prop :=
  commissionMember ∧ sectionNumber ∈ singleMemberSections

/-- Section 80.1.1. Limited statutory deeming. -/
def politicalPartyTreatedAsNaturalPerson (politicalParty forSubdivision4point1Or5 : Prop) : Prop :=
  politicalParty ∧ forSubdivision4point1Or5

/-- Section 80.2. Appointment of inspectors. -/
def commissionMayAuthorizeInspector (commissionAuthorized forOversightFunction : Prop) : Prop :=
  commissionAuthorized ∧ forOversightFunction

/-- Section 80.3. Inspection entry and examination powers. -/
def inspectorEntryAuthorized (authorizedInspector establishmentSubjectToOversight reasonableTime : Prop) : Prop :=
  authorizedInspector ∧ establishmentSubjectToOversight ∧ reasonableTime

/-- Section 80.4. Inspector identification and good-faith protection. -/
def inspectorIdentificationComplies (identityRequested identifiedAndProducedAuthorityCertificate : Prop) : Prop :=
  identityRequested → identifiedAndProducedAuthorityCertificate

/-- Section 81. Initiation or delegation of inquiry. -/
def inquiryAvailable (commissionInitiativeOrComplaint relevantPrivacyMatterOrCoveredEnterprisePractices : Prop) : Prop :=
  commissionInitiativeOrComplaint ∧ relevantPrivacyMatterOrCoveredEnterprisePractices

/-- Section 81.1. Reprisal and deterrent threat prohibition. -/
def reprisalProhibited (reprisal becauseGoodFaithComplaintOrCooperation threat toDissuadeComplaintOrCooperation : Prop) : Prop :=
  (reprisal ∧ becauseGoodFaithComplaintOrCooperation) ∨ (threat ∧ toDissuadeComplaintOrCooperation)

/-- Section 81.2. Employment measures raising reprisal presumption. -/
def reprisalPresumed (demotionSuspensionDismissalTransfer otherDiscipline adverseEmploymentOrConditionMeasure : Prop) : Prop :=
  demotionSuspensionDismissalTransfer ∨ otherDiscipline ∨ adverseEmploymentOrConditionMeasure

/-- Section 81.3. Formal demand even for previously filed materials. -/
def formalDemandComplianceRequired (commissionFormalDemand appropriatelyNotified relevantForVerification reasonableSpecifiedTime : Prop) : Prop :=
  commissionFormalDemand ∧ appropriatelyNotified ∧ relevantForVerification ∧ reasonableSpecifiedTime

/-- Section 81.4. Protective orders and urgent exception. -/
def incidentOrderMayIssue (confidentialityIncidentBroughtToAttention protectiveMeasure opportunityForPriorObservations urgentActionOrDangerOfIrreparableInjury : Prop) : Prop :=
  confidentialityIncidentBroughtToAttention ∧ protectiveMeasure ∧ (opportunityForPriorObservations ∨ urgentActionOrDangerOfIrreparableInjury)

/-- Section 83. Remedial recommendations and orders. -/
def remedialMeasureMayIssue (coveredNonAdversarialInquiry opportunityForEnterpriseObservations appropriatePrivacyMeasure reasonableSpecifiedDeadline : Prop) : Prop :=
  coveredNonAdversarialInquiry ∧ opportunityForEnterpriseObservations ∧ appropriatePrivacyMeasure ∧ reasonableSpecifiedDeadline

/-- Section 83.1. Information on implementation furnished on request. -/
def enterpriseInformationDutyApplies (carriesOnEnterprise commissionRequestsImplementationInformation : Prop) : Prop :=
  carriesOnEnterprise ∧ commissionRequestsImplementationInformation

/-- Section 84. Public notice after insufficient measures. -/
def noncomplianceNoticeMayBePublished (commissionOrderAgainstEnterprise reasonableTimePassed commissionConsidersAppropriateMeasuresNotTaken : Prop) : Prop :=
  commissionOrderAgainstEnterprise ∧ reasonableTimePassed ∧ commissionConsidersAppropriateMeasuresNotTaken


/-- Section 72. A change notice is due within 30 days. -/
def registrationChangeNoticeComplies (qualifyingChange noticeGiven : Prop) (elapsedDays : Nat) :
    Prop :=
  qualifyingChange → noticeGiven ∧ elapsedDays ≤ 30

/-- Section 80.1. Exact cross-references for delegation by the chair to staff. -/
def staffDelegationSections : List String :=
  ["21.1", "80.2", "95"]

def staffMayExerciseDelegatedPower (chairDelegatedToStaff : Prop) (sectionNumber : String) :
    Prop :=
  chairDelegatedToStaff ∧ sectionNumber ∈ staffDelegationSections

end QuebecLaw.PrivateSectorPrivacy.InformationAgentsAndOversight
