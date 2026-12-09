namespace QuebecLaw.ProfessionalCode.RevisedOccupationalTherapistInspection

/-- Both archive containers carry a November 2, 2026 implicit replacement
    notice alongside their in-force flag. Confirm the actual legal version. -/
def archivedApplicability (verifiedApplicableVersion : Prop) (date : Nat) : Prop :=
  verifiedApplicableVersion ∧ 20251001 ≤ date ∧ date < 20261102

def committeeMemberEligible (occupationalTherapist disqualifyingOtherRole : Prop)
    (yearsOnRoll : Nat) : Prop :=
  occupationalTherapist ∧ 5 ≤ yearsOnRoll ∧ ¬disqualifyingOtherRole

def committeeCompositionCompliant (boardAppointed allEligible : Prop) (members : Nat) : Prop :=
  boardAppointed ∧ allEligible ∧ members = 5

def committeeOrOfficerHasDelegatedPower (powerUnderSection55_112_Or113 properlyDesignated : Prop) :
    Prop :=
  powerUnderSection55_112_Or113 ∧ properlyDesignated

def substituteChairMayAct (boardDesignatedCommitteeMember chairAbsentOrUnable : Prop) : Prop :=
  boardDesignatedCommitteeMember ∧ chairAbsentOrUnable

def secretariatDesignationCompliant (designatedByCommittee notCommitteeMember : Prop) : Prop :=
  designatedByCommittee ∧ notCommitteeMember

def assistantSecretaryMayAct (properDesignation secretaryAbsentOrUnable : Prop) : Prop :=
  properDesignation ∧ secretaryAbsentOrUnable

def committeeTermYears : Nat := 3

/-- §§5 and 31. Terms served before commencement are not counted toward the cap. -/
def consecutiveAppointmentPermitted (countableConsecutiveTermsAlreadyServed : Nat) : Prop :=
  countableConsecutiveTermsAlreadyServed < 3

def memberContinuesAfterExpiry (reappointed replaced : Prop) : Prop :=
  ¬(reappointed ∨ replaced)

def withinDays (start finish days : Int) : Prop := start ≤ finish ∧ finish ≤ start + days

def prosecutionNoticeCompliant (coveredProsecution notifiedSecretary : Prop)
    (informed notice : Int) : Prop :=
  coveredProsecution → notifiedSecretary ∧ withinDays informed notice 10

def committeeMemberSuspended (disciplinaryComplaintPending competenceInspectionPending
    coveredProsecutionUnresolved : Prop) : Prop :=
  disciplinaryComplaintPending ∨ competenceInspectionPending ∨ coveredProsecutionUnresolved

def mandateTerminates (listedAdverseDecision notified : Prop) : Prop :=
  listedAdverseDecision ∧ notified

def memberCountedPresent (participatesInPerson participatesTechnologically : Prop) : Prop :=
  participatesInPerson ∨ participatesTechnologically

def decisionAdopted (votesInFavour present : Nat) (chairDecidesTieInFavour : Prop) : Prop :=
  votesInFavour ≤ present ∧
    (present < 2 * votesInFavour ∨
      (0 < present ∧ present = 2 * votesInFavour ∧ chairDecidesTieInFavour))

def inspectionOfficialAndAssistantsAppointed (boardAppointedResponsibleOfficial
    officialAppointedInspectorsAndQualifiedExperts : Prop) : Prop :=
  boardAppointedResponsibleOfficial ∧ officialAppointedInspectorsAndQualifiedExperts

def inspectionFileDutyMet (fileCreated updated containsAllInspectionDocuments : Prop) : Prop :=
  fileCreated ∧ updated ∧ containsAllInspectionDocuments

def monitoringProgramCompliant (officialDetermined priorBoardApproval publicAvailabilityThisYear :
    Prop) : Prop :=
  officialDetermined ∧ priorBoardApproval ∧ publicAvailabilityThisYear

def questionnaireResponseCompliant (questionnaireComplete applicableDocumentsIncluded : Prop)
    (notification returned : Int) : Prop :=
  questionnaireComplete ∧ applicableDocumentsIncluded ∧ withinDays notification returned 21

def inspectionModePermitted (inPerson suitableTechnologicalMeans : Prop) : Prop :=
  inPerson ∨ suitableTechnologicalMeans

def inspectorMayUseListedPower (properlyDesignated withinInspection listedActivity : Prop) : Prop :=
  properlyDesignated ∧ withinInspection ∧ listedActivity

def noticeBeforeRequestedMeetingCompliant (noticeWouldCompromiseInspection
    prescribedDetailsNotified : Prop) (notification meeting : Int) : Prop :=
  noticeWouldCompromiseInspection ∨ (prescribedDetailsNotified ∧ notification + 5 ≤ meeting)

def memberMustAttend (inspectorOrExpertRequires arrangementsAgreed : Prop) : Prop :=
  inspectorOrExpertRequires ∧ arrangementsAgreed

def reschedulingCompliant (seriousReason timelyWarning newArrangementAgreed : Prop) : Prop :=
  seriousReason ∧ timelyWarning ∧ newArrangementAgreed

def thirdPartyAccessRequired (coveredMaterialHeldByThirdParty authorizedPersonRequested : Prop) :
    Prop :=
  coveredMaterialHeldByThirdParty ∧ authorizedPersonRequested

def certificateProductionRequired (inspectorOrExpert certificateRequested : Prop) : Prop :=
  inspectorOrExpert ∧ certificateRequested

def inspectionReportCompliant (findingsConclusionsAndRecommendations sentToResponsibleOfficial :
    Prop) (reportTrigger sent : Int) : Prop :=
  findingsConclusionsAndRecommendations ∧ sentToResponsibleOfficial ∧ withinDays reportTrigger sent 30

/-- §23. A competence inspection can start without prior general monitoring. -/
def competenceInspectionProcedureCompliant (appliedSections16Through22WithAdaptations : Prop) :
    Prop :=
  appliedSections16Through22WithAdaptations

def nonmandatoryRecommendationRouteCompliant (reviewedReport noCompulsoryMeasureRecommended
    promptlyNotifiedMember transmittedReport : Prop) : Prop :=
  reviewedReport ∧ noCompulsoryMeasureRecommended ∧ promptlyNotifiedMember ∧ transmittedReport

inductive CorrectiveObligation where
  | proofOfCorrectionOrPlan
  | evidenceOfTrainingAndUnderstanding
  deriving DecidableEq

def listedCorrectiveObligations : List CorrectiveObligation :=
  [.proofOfCorrectionOrPlan, .evidenceOfTrainingAndUnderstanding]

def preliminaryCorrectiveNoticeCompliant (includedReportReasonsAndObservationRight : Prop)
    (reportReceived notification : Int) : Prop :=
  includedReportReasonsAndObservationRight ∧ withinDays reportReceived notification 30

def officerObservationTimely (notification observations : Int) : Prop :=
  withinDays notification observations 10

def recommendationReferralCompliant (noticeToSecretary includedReportAndReasonedRecommendations :
    Prop) : Prop :=
  noticeToSecretary ∧ includedReportAndReasonedRecommendations

def committeeNoticeCompliant (notifiedOfOralAndWrittenOptions includedMeetingDetails : Prop) :
    Prop :=
  notifiedOfOralAndWrittenOptions ∧ includedMeetingDetails

def committeeObservationTimely (noticeReceived observations : Int) : Prop :=
  withinDays noticeReceived observations 15

def committeeDecisionCompliant (reviewedFile heardMemberWhenApplicable reasoned majorityApproved :
    Prop) (meetingEnd decision : Int) : Prop :=
  reviewedFile ∧ heardMemberWhenApplicable ∧ reasoned ∧ majorityApproved ∧
    withinDays meetingEnd decision 30

def decisionNoticeCompliant (notifiedMemberAndOfficial : Prop) (decision notice : Int) : Prop :=
  notifiedMemberAndOfficial ∧ withinDays decision notice 10

def decisionEffective (receivedByOccupationalTherapist : Prop) : Prop :=
  receivedByOccupationalTherapist

def implementationFollowupCompliant (responsibleOfficialFollowedUpAppropriately : Prop) : Prop :=
  responsibleOfficialFollowedUpAppropriately

/-- §32. A report already sent under predecessor §15 triggers the retained rules. -/
def predecessorProcedureContinues (priorInspection reportSentUnderPredecessor15 : Prop) : Prop :=
  priorInspection ∧ reportSentUnderPredecessor15

/-- §33 replaces C-26, r. 113.1. -/
def predecessorReplaced (archivedRegulationApplies : Prop) : Prop := archivedRegulationApplies

end QuebecLaw.ProfessionalCode.RevisedOccupationalTherapistInspection
