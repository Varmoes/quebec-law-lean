namespace QuebecLaw.CollectiveAgreementDecrees

/-- Section 24. The complaint concerns the implementation of the decree. -/
def complaintMustBeHeardAndConsidered
    (written fromProfessionalEmployer fromEmployee aboutCarryingOutDecree : Prop) : Prop :=
  written ∧ (fromProfessionalEmployer ∨ fromEmployee) ∧ aboutCarryingOutDecree

def disclosureOfEmployeeIdentityProhibited (disclosesConcernedEmployeeIdentity employeeConsents :
    Prop) : Prop :=
  disclosesConcernedEmployeeIdentity ∧ ¬ employeeConsents

/-- Section 25. The end of the decree does not end the committee's statutory continuity. -/
def committeeContinuesAfterDecree (decreeCeased : Prop) : Prop :=
  decreeCeased

def retainedCommitteePower (decreeCeased furthersOriginalObjects : Prop) : Prop :=
  decreeCeased ∧ furthersOriginalObjects

/-- Section 25.1. The designation may be general or special. -/
def verificationDesignation (byMinister verifiesSection23Or23_1Documents : Prop) : Prop :=
  byMinister ∧ verifiesSection23Or23_1Documents

def verificationEntryAllowed (designated reasonableTime reasonToBelieveActivitiesByOrForCommittee :
    Prop) : Prop :=
  designated ∧ reasonableTime ∧ reasonToBelieveActivitiesByOrForCommittee

def verificationInformationPower (designated exercisedForVerification : Prop) : Prop :=
  designated ∧ exercisedForVerification

def verificationDemandComplied (validDemand furnishedWithinAllottedTime : Prop) : Prop :=
  validDemand → furnishedWithinAllottedTime

/-- Sections 25.2–25.4 distinguish good-faith immunity, identification and obstruction. -/
def verifierProceedingsBar (goodFaith inExerciseOfFunctions : Prop) : Prop :=
  goodFaith ∧ inExerciseOfFunctions

def verifierIdentificationComplied (requested identified producedMinisterSignedCredential :
    Prop) : Prop :=
  requested → identified ∧ producedMinisterSignedCredential

def verifierObstructionProhibited (hindered inExerciseOfFunctions : Prop) : Prop :=
  hindered ∧ inExerciseOfFunctions

/-- Section 26. The investigator's authority covers committee administration, operation
or member conduct. Public inquiry commissioner powers do not include imprisonment here. -/
def committeeInquiryDesignation (byMinister relatedToAdministration relatedToOperation
    relatedToMemberConduct : Prop) : Prop :=
  byMinister ∧ (relatedToAdministration ∨ relatedToOperation ∨ relatedToMemberConduct)

def investigatorMayUseCommissionerPower (designated commissionerPower ordersImprisonment :
    Prop) : Prop :=
  designated ∧ commissionerPower ∧ ¬ ordersImprisonment

/-- Section 26.1. Closure of verification or inquiry is not a prerequisite. -/
inductive CorrectiveMeasure where
  | order
  | acceptUndertaking

def correctiveMeasureConditions (measure : CorrectiveMeasure)
    (correctiveActionAppropriateOrNecessary deadlineSpecified undertakingVoluntary : Prop) :
    Prop :=
  correctiveActionAppropriateOrNecessary ∧
    match measure with
    | .order => deadlineSpecified
    | .acceptUndertaking => undertakingVoluntary

/-- Section 26.2. Grounds are assessed on the statutory reason-to-believe standard. -/
structure ProvisionalAdministrationGrounds where
  failedOrderOrUndertaking : Prop
  membersBreachedStatutoryDuties : Prop
  seriousFaultByMemberOrOfficer : Prop
  unsoundManagementByMemberOrOfficer : Prop
  incompatiblePractice : Prop

def ProvisionalAdministrationGrounds.anyGround (g : ProvisionalAdministrationGrounds) : Prop :=
  g.failedOrderOrUndertaking ∨ g.membersBreachedStatutoryDuties ∨
    g.seriousFaultByMemberOrOfficer ∨ g.unsoundManagementByMemberOrOfficer ∨
    g.incompatiblePractice

def observationPeriodDays : Nat := 15

def suspensionAndProvisionalAppointmentAllowed (durationDays : Nat)
    (grounds : ProvisionalAdministrationGrounds)
    (awareOfComplianceFacts opportunityForWrittenObservationsInNoticePeriod : Prop) : Prop :=
  durationDays ≤ 120 ∧ awareOfComplianceFacts ∧
    opportunityForWrittenObservationsInNoticePeriod ∧ grounds.anyGround

def provisionalDecisionFormalities (reasoned forwardedPromptlyToMembers : Prop) : Prop :=
  reasoned ∧ forwardedPromptlyToMembers

def suspensionDecisionFormalities (reasoned forwardedPromptlyToMembers publishedGazetteNotice :
    Prop) : Prop :=
  provisionalDecisionFormalities reasoned forwardedPromptlyToMembers ∧ publishedGazetteNotice

/-- Section 26.3. Only meeting authorization or approval conditions on validity are lifted. -/
def committeeApprovalRuleWithoutEffect
    (duringProvisionalAdministration requiresMeetingApprovalForValidity : Prop) : Prop :=
  duringProvisionalAdministration ∧ requiresMeetingApprovalForValidity

/-- Section 26.4. Dates are days on a common timeline. -/
def provisionalReportComplied (submission scheduledExpiry : Nat)
    (statesFindingsAndRecommendations includesRequiredInformation : Prop) : Prop :=
  submission + 30 ≤ scheduledExpiry ∧ statesFindingsAndRecommendations ∧
    includesRequiredInformation

/-- Section 26.5. The 90-day limit applies separately to an extension or renewal. -/
inductive ProvisionalDecision where
  | extend (days : Nat)
  | renew (days : Nat)
  | terminateWithConditions
  | reorganize
  | replaceSuspendedMembers

def discretionaryProvisionalDecisionAllowed (decision : ProvisionalDecision)
    (examinedReport reportConfirmsGround ministerConsidersWarrantedToRemedyOrAvoidRecurrence :
      Prop) : Prop :=
  examinedReport ∧ reportConfirmsGround ∧ ministerConsidersWarrantedToRemedyOrAvoidRecurrence ∧
    match decision with
    | .extend days | .renew days => days ≤ 90
    | _ => True

def immediateTerminationRequired (reportReceived reportConfirmsGround : Prop) : Prop :=
  reportReceived ∧ ¬ reportConfirmsGround

/-- Sections 26.6–26.8. Final accounting, costs and good-faith immunity. -/
def finalAccountComplied (administrationTerminated renderedToMinister verifiableDetail
    producedRelatedBooksAndVouchers : Prop) : Prop :=
  administrationTerminated →
    renderedToMinister ∧ verifiableDetail ∧ producedRelatedBooksAndVouchers

def committeeBearsProvisionalCosts (ministerDecidedOtherwise : Prop) : Prop :=
  ¬ ministerDecidedOtherwise

def provisionalAdministratorProceedingsBar (goodFaith inExerciseOfConferredPowersAndFunctions :
    Prop) : Prop :=
  goodFaith ∧ inExerciseOfConferredPowersAndFunctions

/-- Section 26.9. The statutory bar is distinct from the good-faith immunity in section 26.8. -/
inductive RestrictedProvisionalRecourse where
  | judicialReview
  | civilProcedureArticle407
  | civilProcedureArticle408
  | injunction
  deriving DecidableEq, Repr

def provisionalRecourseBar (_recourse : RestrictedProvisionalRecourse)
    (againstAdministratorExercisingConferredPowers : Prop) : Prop :=
  againstAdministratorExercisingConferredPowers

def summaryAnnulmentAllowed
    (judgeOfCourtOfAppeal application rulingOrOrderContravenesSection : Prop) : Prop :=
  judgeOfCourtOfAppeal ∧ application ∧ rulingOrOrderContravenesSection

/-- Section 26.10. The account of this division belongs under a separate heading. -/
def annualReportAccountComplied
    (departmentAnnualReportTabled reportsImplementation separateHeading : Prop) : Prop :=
  departmentAnnualReportTabled ∧ reportsImplementation ∧ separateHeading

end QuebecLaw.CollectiveAgreementDecrees
