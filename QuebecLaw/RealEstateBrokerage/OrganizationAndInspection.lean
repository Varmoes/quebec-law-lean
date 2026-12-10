namespace QuebecLaw.RealEstateBrokerage.OrganizationAndInspection

def boardComposition57 (directors termYears aggregateYearsInOffice : Nat) : Prop :=
  directors = 12 ∧ termYears = 3 ∧ aggregateYearsInOffice ≤ 10

def appointmentEligible58 (organizationConsulted brokerLicensee agencyLicenseeDirectorOrExecutive
    advocacyOrganizationDirectorOrExecutive holdsOtherPaidOrganizationPost : Prop) : Prop :=
  organizationConsulted ∧ ¬ brokerLicensee ∧ ¬ agencyLicenseeDirectorOrExecutive ∧
    ¬ advocacyOrganizationDirectorOrExecutive ∧ ¬ holdsOtherPaidOrganizationPost

def electedComposition58 (allElectedAreLicensees electionUnderBylaws noneInIncompatibleOffices : Prop)
    (primarilySection23 primarilyOther : Nat) : Prop :=
  allElectedAreLicensees ∧ electionUnderBylaws ∧ noneInIncompatibleOffices ∧
    primarilySection23 = 3 ∧ primarilyOther = 3

def chairDesignation581 (ministerAppointedDirector designatedByBoard underBylaws : Prop) : Prop :=
  ministerAppointedDirector ∧ designatedByBoard ∧ underBylaws

def directorRemains59 (termEnded replaced reappointed reelected : Prop) : Prop :=
  termEnded ∧ ¬ (replaced ∨ reappointed ∨ reelected)

inductive VacancyAuthority where
  | minister | board
  deriving DecidableEq

def vacancyAuthority591 (ministerAppointedSeat : Bool) : VacancyAuthority :=
  if ministerAppointedSeat then .minister else .board

def vacancyTerm591 (replacementTerm unexpiredPredecessorTerm : Nat) : Prop :=
  replacementTerm = unexpiredPredecessorTerm

def attendanceVacancy592 (circumstancesInBylaws : Prop) (absences bylawThreshold : Nat) : Prop :=
  circumstancesInBylaws ∧ bylawThreshold ≤ absences

def conflictForfeiture60 (directOrIndirectConflictingEnterpriseInterest disclosed abstained
    withdrewDuringDiscussions : Prop) : Prop :=
  directOrIndirectConflictingEnterpriseInterest ∧ ¬ (disclosed ∧ abstained ∧ withdrewDuringDiscussions)

def privateSectorPrivacyApplies61 (personalInformationHeldBySection52Fund : Prop) : Prop :=
  personalInformationHeldBySection52Fund

def publicAccessActApplies61 (organizationRecords : Prop) : Prop := organizationRecords

def activityFinancingSource62 (section46LicenseFee otherAmountPayableUnderAct : Prop) : Prop :=
  section46LicenseFee ∨ otherAmountPayableUnderAct

def brokerRegisterEntry63 (name titles businessAddress applicableRepresentedAgency
    applicableCorporatePracticeStatementAndName licenceRestrictionsAndConditions : Prop) : Prop :=
  name ∧ titles ∧ businessAddress ∧ applicableRepresentedAgency ∧
    applicableCorporatePracticeStatementAndName ∧ licenceRestrictionsAndConditions

def agencyRegisterEntry63 (name headOfficeAddress licenceRestrictionsAndConditions brokerNames : Prop) :
    Prop :=
  name ∧ headOfficeAddress ∧ licenceRestrictionsAndConditions ∧ brokerNames

def registerEntryEffects63 (entered goodFaithThirdParty : Prop) : Prop × Prop × Prop :=
  (entered, entered, entered ∧ goodFaithThirdParty)

def ministerMayArrangeAudit64 (organizationFailedAnnualAudit : Prop) : Prop :=
  organizationFailedAnnualAudit

def auditorMayDemand65 (fromDirectorOfficerMandataryOrEmployee neededForAudit : Prop) : Prop :=
  fromDirectorOfficerMandataryOrEmployee ∧ neededForAudit

def auditorMayRequireBoardMeeting66 (matterRelatedToAudit : Prop) : Prop := matterRelatedToAudit

def fiscalYearEnd67 : Nat × Nat := (12, 31)

def annualReport68 (financialPosition activities ministerInformation auditorReportAttached : Prop)
    (elapsedMonths : Nat) : Prop :=
  financialPosition ∧ activities ∧ ministerInformation ∧ auditorReportAttached ∧ elapsedMonths ≤ 4

def tablingTimely68 (daysFromReceiptOrResumption : Nat) : Prop := daysFromReceiptOrResumption ≤ 30

def requestedInformation69 (ministerRequestedForAct : Prop) : Prop := ministerRequestedForAct

def assistanceServiceFunctions70 (firstReview decidesHandling helpsPresentRequest exercisesSection34 :
    Prop) : Prop :=
  firstReview ∧ decidesHandling ∧ helpsPresentRequest ∧ exercisesSection34

def mustNotifySyndic71 (assistanceServiceHasReasonableGroundsOfOffence : Prop) : Prop :=
  assistanceServiceHasReasonableGroundsOfOffence

def referralNoticeRequired72 (initiatorOfRequest : Prop) : Prop := initiatorOfRequest

def inspectionCommitteeRequired73 : Bool := true

def auditDocumentsInScope74 (licenseeRecords corporationWhereLicenseeBrokerPracticesRecords : Prop) :
    Prop := licenseeRecords ∨ corporationWhereLicenseeBrokerPracticesRecords

def mayRecommend75 (licenseeInspected committeeConsidersRecommendationAppropriate : Prop) : Prop :=
  licenseeInspected ∧ committeeConsidersRecommendationAppropriate

def mustNotifyOfNotedOffence75 (committeeNotesOffenceUnderAct : Prop) : Prop :=
  committeeNotesOffenceUnderAct

def mayRequireTraining75 (brokerLicensee agencyLicenseeExecutive : Prop) : Prop :=
  brokerLicensee ∨ agencyLicenseeExecutive

def reviewAvailable75 (trainingDecision brokerLicensee agencyLicenseeExecutive : Prop) : Prop :=
  trainingDecision ∧ mayRequireTraining75 brokerLicensee agencyLicenseeExecutive

def committeeOperatingRules76 (setByOrganizationRegulations : Prop) : Prop :=
  setByOrganizationRegulations

def inspectionMayBeInitiated77 (organizationRequests committeeInitiative : Prop) : Prop :=
  organizationRequests ∨ committeeInitiative

def entryPermitted78 (coveredEstablishment reasonableHour : Prop) : Prop :=
  coveredEstablishment ∧ reasonableHour

def inspectionDocumentDuty78 (coveredDocument requested custodianPossessorOrController : Prop) : Prop :=
  coveredDocument ∧ requested ∧ custodianPossessorOrController

def inspectorIdentification79 (requested producedIdentification producedSecretarySignedCertificate :
    Prop) : Prop :=
  requested → producedIdentification ∧ producedSecretarySignedCertificate

def obstructsOrMisleads80 (hindersInspector misleadsInspector : Prop) : Prop :=
  hindersInspector ∨ misleadsInspector

def inspectionReport81 (annual submittedToOrganization specifiedDate specifiedForm : Prop) : Prop :=
  annual ∧ submittedToOrganization ∧ specifiedDate ∧ specifiedForm

def syndicAppointment82 (syndicAppointed assistantNeeded assistantAppointed appointmentsUnderRules :
    Prop) : Prop :=
  syndicAppointed ∧ (assistantNeeded → assistantAppointed) ∧ appointmentsUnderRules

def assistantSyndic83 (underSyndicDirection hasAllSyndicPowers : Prop) : Prop :=
  underSyndicDirection ∧ hasAllSyndicPowers

def adHocSyndicPowers831 (withinMandate exerciseAuthorityOverAssistant : Prop) : Prop :=
  withinMandate ∧ ¬ exerciseAuthorityOverAssistant

def adHocAppointment831 (reviewCommitteeSuggested independencePreserved : Prop) : Prop :=
  reviewCommitteeSuggested ∧ independencePreserved

def investigationGround84 (coveredActor groundsToBelieveActOffence : Prop) : Prop :=
  coveredActor ∧ groundsToBelieveActOffence

def complaintFilingGround84 (coveredActor groundsToBelieveActOffence filingWarranted : Prop) : Prop :=
  investigationGround84 coveredActor groundsToBelieveActOffence ∧ filingWarranted

def investigationDecisionNotice85 (written reasonableTime filing reasonsProvided : Prop) : Prop :=
  written ∧ reasonableTime ∧ (¬ filing → reasonsProvided)

def disciplineDecisionCommunicationRequired85 (complaintFiled requesterAskedForDecision : Prop) : Prop :=
  complaintFiled ∧ requesterAskedForDecision

def formerLicenseeComplaintPermitted86 (personOrPartnership formerLicensee licensedAtAllegedOffence :
    Prop) : Prop :=
  personOrPartnership ∧ formerLicensee ∧ licensedAtAllegedOffence

end QuebecLaw.RealEstateBrokerage.OrganizationAndInspection
