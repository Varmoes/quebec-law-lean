namespace QuebecLaw.ProfessionalCode.OrderRegulationGovernanceAndDisclosure

/-- Section 95.2. Written progress reports on day 90 and every additional 60 days while approval remains outstanding. -/
def officeProgressReportDue
    (eligible unapproved : Prop) (days : Nat) : Prop :=
  eligible ∧ unapproved ∧ 90 ≤ days ∧ (days - 90) % 60 = 0

/-- Section 95.3. Draft sent to each member at least 30 days before adoption for covered powers. -/
def draftCirculationSatisfied
    (sentBySecretary toEveryMember : Prop) (daysBeforeAdoption : Nat) : Prop :=
  sentBySecretary ∧ toEveryMember ∧ 30 ≤ daysBeforeAdoption

/-- Section 95.4. Secretary distributes operative regulations to members and appointed directors. -/
def regulationDistributionRequired
    (boardRegulation governmentSection183 inForce : Prop) : Prop :=
  (boardRegulation ∨ governmentSection183) ∧ inForce

/-- Section 96. An executive committee may be established within a professional order. -/
def committeeMayBeEstablished
    (professionalOrder : Prop) : Prop :=
  professionalOrder

/-- Section 96.1. Committee may exercise delegated powers except the reserved categories. -/
def committeeMayExercise
    (delegated nonDelegable : Prop) : Prop :=
  delegated ∧ ¬ nonDelegable

/-- Section 97. At least three committee members, strictly fewer than half the board. -/
def committeeSizeValid
    (committee directors : Nat) : Prop :=
  3 ≤ committee ∧ 2 * committee < directors

/-- Section 98. Members continue until replaced by successors. -/
def committeeMemberContinues
    (successorReplacedMember : Prop) : Prop :=
  ¬ successorReplacedMember

/-- Section 99. Vacancy uses the original appointment method. -/
def committeeVacancyModeCorrect
    {Mode : Type} (original replacement : Mode) : Prop :=
  original = replacement

/-- Section 100. Majority of participating members and chair casting vote on tie. -/
def committeeMotionCarries
    (votesFor participants : Nat) (tied chairCastsFor : Prop) : Prop :=
  votesFor ≤ participants ∧ (2 * votesFor > participants ∨ (tied ∧ chairCastsFor))

/-- Section 101.1. Director reports at board-set intervals. -/
def executiveDirectorReports
    (boardReportingIntervalReached reportToBoard : Prop) : Prop :=
  boardReportingIntervalReached → reportToBoard

/-- Section 101.2. Secretary is the exception to restrictions on other statutory functions. -/
def executiveDirectorRoleRuleSatisfied
    (otherRoleUnderCodeOrConstitutingAct secretaryRole : Prop) : Prop :=
  otherRoleUnderCodeOrConstitutingAct → secretaryRole

/-- Section 102. Non-member directors may speak without voting at general meeting. -/
def nonMemberDirectorMeetingRights
    (directorIsNotOrderMember speechRight voteRight : Prop) : Prop :=
  directorIsNotOrderMember → (speechRight ∧ ¬ voteRight)

/-- Section 103. Annual meeting deadline of eight months after fiscal year end. -/
def annualMeetingWithinTime
    (noLaterThanEightCalendarMonthsAfterFiscalEnd : Prop) : Prop :=
  noLaterThanEightCalendarMonthsAfterFiscalEnd

/-- Section 103.1. Consult all members at least 30 days ahead and send prescribed supporting documents. -/
def assessmentConsultationDocuments
    (sentToAll budget directorPayBreakdown draftAnnualReport amendmentApplicable draftAmendment : Prop) (daysBeforeMeeting : Nat) : Prop :=
  sentToAll ∧ budget ∧ directorPayBreakdown ∧ draftAnnualReport ∧ (amendmentApplicable → draftAmendment) ∧ 30 ≤ daysBeforeMeeting

/-- Section 104. Report becomes public upon submission at general meeting. -/
def annualReportPublic
    (submittedAtGeneralMeeting : Prop) : Prop :=
  submittedAtGeneralMeeting

/-- Section 105. Apply quorum prescribed by regulation. -/
def generalMeetingQuorumMet
    (present prescribed : Nat) : Prop :=
  prescribed ≤ present

/-- Section 106. Written member request reaches both quorum and ten-percent thresholds. -/
def specialMeetingMemberRequest
    (written : Prop) (supporters quorum members : Nat) : Prop :=
  written ∧ quorum ≤ supporters ∧ members ≤ 10 * supporters ∧ supporters ≤ members

/-- Section 107. Audit each year or when the Government orders. -/
def auditRequired
    (annualAuditDue governmentOrders : Prop) : Prop :=
  annualAuditDue ∨ governmentOrders

/-- Section 108. Fiscal year ends March 31. -/
def fiscalYearEndsOn
    (month day : Nat) : Prop :=
  month = 3 ∧ day = 31

/-- Section 108.1. Purpose gate for the public access statute as applied to professional orders. -/
def publicAccessActScope
    (documentHeldForPracticeSupervision : Prop) : Prop :=
  documentHeldForPracticeSupervision

/-- Section 108.2. General private-sector privacy route subject to health-information custodianship. -/
def privatePrivacyApplies
    (personalInformationHeld practiceSupervision healthCustodianshipException : Prop) : Prop :=
  personalInformationHeld ∧ ¬ practiceSupervision ∧ ¬ healthCustodianshipException

/-- Section 108.3. Discretion to refuse covered opinion during ongoing decision process under the time rule. -/
def processOpinionRefusalAvailable
    (supervision coveredOpinion noDecision : Prop) (yearsElapsed : Nat) : Prop :=
  supervision ∧ coveredOpinion ∧ noDecision ∧ yearsElapsed < 5

/-- Section 108.4. Five grounds for mandatory refusal or refusal to confirm existence. -/
def refusalRequired
    (deliberation source safety prejudice fairHearing : Prop) : Prop :=
  deliberation ∨ source ∨ safety ∨ prejudice ∨ fairHearing

/-- Section 108.5. President may delegate to secretary or management staff. -/
def eligibleAccessDelegate
    (secretary management : Prop) : Prop :=
  secretary ∨ management

/-- Section 108.6. Names, titles and duties under the first public-information category. -/
def publicPersonnelFields
    (coveredPersonnel nameTitleOrDuties : Prop) : Prop :=
  coveredPersonnel ∧ nameTitleOrDuties

/-- Section 108.7. Covered complaint or request’s name and subject public upon service. -/
def complaintIdentifyingFieldsPublic
    (coveredNameOrSubject servedByDisciplineSecretary : Prop) : Prop :=
  coveredNameOrSubject ∧ servedByDisciplineSecretary

/-- Section 108.8. Specific-person request with statutory necessity exception and safety or prejudice exclusions. -/
def memberInformationRequestEligible
    (covered safetyRisk personPrejudice specificPerson necessaryForAct : Prop) : Prop :=
  covered ∧ ¬ safetyRisk ∧ ¬ personPrejudice ∧ (specificPerson ∨ necessaryForAct)

/-- Section 108.9. On request, accessible insurance fund report with audited statements once sent to board. -/
def insuranceFundReportAccessible
    (requested transmittedToBoard : Prop) : Prop :=
  requested ∧ transmittedToBoard

/-- Section 108.10. Necessity gate for consent-free disclosure to other covered order or public-protection body. -/
def orderToOrderDisclosureMayProceed
    (recipientQualified necessaryForInvestigationInspectionOrPermit : Prop) : Prop :=
  recipientQualified ∧ necessaryForInvestigationInspectionOrPermit

end QuebecLaw.ProfessionalCode.OrderRegulationGovernanceAndDisclosure
