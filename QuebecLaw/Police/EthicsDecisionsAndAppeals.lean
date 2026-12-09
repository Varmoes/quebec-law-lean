namespace QuebecLaw.Police

/-- Section 231. The chair's directive and an individual member's case management
measures are distinct powers. -/
def ethicsCaseManagementDirective (byChair consultedTribunalMembers properManagementPurpose
    madePublic : Prop) : Prop :=
  byChair ∧ consultedTribunalMembers ∧ properManagementPurpose ∧ madePublic

def ethicsCaseManagementMeasure (byMember considersNecessaryForCaseManagement : Prop) :
    Prop :=
  byMember ∧ considersNecessaryForCaseManagement

/-- Section 232. Without consent an unrelated new count requires a new citation. -/
def ethicsCitationAmendmentAllowed (rightsSafeguarded newCountUnrelated partiesConsent : Prop) :
    Prop :=
  rightsSafeguarded ∧ (¬ newCountUnrelated ∨ partiesConsent)

def ethicsNewCitationRequired (seeksUnrelatedNewCount partiesConsent : Prop) : Prop :=
  seeksUnrelatedNewCount ∧ ¬ partiesConsent

/-- Section 233. The hearing opportunity covers sanctions and any applicable measure. -/
def ethicsPenaltyHearingComplied (opportunityOnPenalty measureApplicable opportunityOnMeasure :
    Prop) : Prop :=
  opportunityOnPenalty ∧ (measureApplicable → opportunityOnMeasure)

def ethicsDecisionRequirements (determinedWhetherTransgression transgressionFound penaltyImposed
    measureAppropriate measureImposed : Prop) : Prop :=
  determinedWhetherTransgression ∧
    (transgressionFound → penaltyImposed ∧ (measureAppropriate → measureImposed))

/-- Section 234. A suspension's length is measured in working days. -/
inductive EthicsPenalty where
  | reprimand
  | unpaidSuspension (workingDays : Nat)
  | demotion
  | dismissal
  deriving DecidableEq, Repr

def EthicsPenalty.withinStatutoryRange (penalty : EthicsPenalty) : Prop :=
  match penalty with
  | .unpaidSuspension workingDays => workingDays ≤ 60
  | _ => True

def ethicsPenaltyAllowed (penalty : EthicsPenalty) (decisionDay penaltyDay : Nat)
    (transgressionFound : Prop) : Prop :=
  transgressionFound ∧ decisionDay ≤ penaltyDay ∧ penaltyDay ≤ decisionDay + 14 ∧
    penalty.withinStatutoryRange

inductive EthicsAdditionalMeasure where
  | training
  | refresherTraining
  deriving DecidableEq, Repr

def ethicsAdditionalMeasureAllowed (measure : EthicsAdditionalMeasure)
    (inAdditionToPenalty belowCompetenceRequiredForPublicProtection : Prop) : Prop :=
  inAdditionToPenalty ∧
    match measure with
    | .training => True
    | .refresherTraining => belowCompetenceRequiredForPublicProtection

def ethicsPeaceOfficerDisqualificationAllowed (years : Nat)
    (cannotPenalizeBecauseResignedDismissedOrRetired : Prop) : Prop :=
  years ≤ 5 ∧ cannotPenalizeBecauseResignedDismissedOrRetired

/-- Section 235. Only unpaid provisional relief for the same facts is considered
when setting the unpaid suspension. Separate rules govern discretionary back pay. -/
def ethicsPenaltyAssessment (gravityConsideredInAllCircumstances ethicalRecordConsidered
    fixingUnpaidSuspension consideredRelevantProvisionalUnpaidPeriod : Prop) : Prop :=
  gravityConsideredInAllCircumstances ∧ ethicalRecordConsidered ∧
    (fixingUnpaidSuspension → consideredRelevantProvisionalUnpaidPeriod)

def ethicsBackPayExcessPeriod (provisionalReliefPeriod imposedSuspensionPeriod : Nat) : Nat :=
  provisionalReliefPeriod - imposedSuspensionPeriod

def ethicsBackPayOrderExecutory (backPayOrdered filedAtCompetentCourtOffice byInterestedPerson :
    Prop) : Prop :=
  backPayOrdered ∧ filedAtCompetentCourtOffice ∧ byInterestedPerson

/-- Sections 236–237. Domestic notification and forwarding to a host authority
are separate requirements. -/
def ethicsDecisionForm (written givesReasons : Prop) : Prop :=
  written ∧ givesReasons

def ethicsDecisionNotice (rendered notified : Nat)
    (byClerk proofOfNotification partiesNotified directorNotified complainantNotified : Prop) :
    Prop :=
  rendered ≤ notified ∧ notified ≤ rendered + 10 ∧ byClerk ∧ proofOfNotification ∧
    partiesNotified ∧ directorNotified ∧ complainantNotified

def ethicsDecisionHostCopyComplied (conductInOtherCanadianJurisdiction
    commissionerPromptlySentToHostComplaintAuthority : Prop) : Prop :=
  conductInOtherCanadianJurisdiction → commissionerPromptlySentToHostComplaintAuthority

def ethicsHearingBylawProcess (members yesVotes : Nat) (submittedToGovernmentForApproval : Prop) :
    Prop :=
  yesVotes ≤ members ∧ members < 2 * yesVotes ∧ submittedToGovernmentForApproval

/-- Sections 238 and 241–242. Party standing and designation of the judge are separate
from finality, the appropriate matter and the penalty gate. -/
def ethicsAppealLeaveAvailable (finalDecision matterOughtToBeSubmitted penaltyRequired
    penaltyImposed : Prop) : Prop :=
  finalDecision ∧ matterOughtToBeSubmitted ∧ (penaltyRequired → penaltyImposed)

def ethicsAppealLeaveApplicantEligible (partyBeforeTribunal : Prop) : Prop :=
  partyBeforeTribunal

def ethicsAppealJudgeHasJurisdiction (courtOfQuebecJudge designatedByChiefJudge : Prop) : Prop :=
  courtOfQuebecJudge ∧ designatedByChiefJudge

/-- Section 239. Execution begins at expiry, with a separate suspension mechanism under
section 244.1. The two enumerated arbitration routes are barred. -/
inductive EthicsArbitrationRoute where
  | labourCodeChapterIV
  | syndicalPlanDivisionIII
  deriving DecidableEq, Repr

def ethicsDecisionArbitrationBar (_route : EthicsArbitrationRoute) (tribunalDecision : Prop) :
    Prop :=
  tribunalDecision

def ethicsDecisionExecutory (appealPeriodExpired executionSuspendedByCourt : Prop) : Prop :=
  appealPeriodExpired ∧ ¬ executionSuspendedByCourt

def ethicsEnforcementReport (directorInformedCommissionerOfPenalty applicableMeasure
    directorInformedCommissionerOfMeasure : Prop) : Prop :=
  directorInformedCommissionerOfPenalty ∧
    (applicableMeasure → directorInformedCommissionerOfMeasure)

/-- Section 240. The complainant's opportunity to convey views is distinct from a
party's appeal application. -/
def ethicsComplainantAppealViewsTimely (notified sent : Nat)
    (bySection143Complainant writtenToCommissioner : Prop) : Prop :=
  notified ≤ sent ∧ sent ≤ notified + 20 ∧ bySection143Complainant ∧ writtenToCommissioner

/-- Section 243. Ordinary filing and incidental appeal have different trigger dates. -/
structure EthicsLeaveApplicationFormalities where
  correctJudicialDistrictOffice : Prop
  decisionCopyAndContestationDocumentsAsRequired : Prop
  presentationNotice : Prop
  servedOtherParty : Prop
  servedPoliceDirector : Prop
  servedTribunal : Prop
  servedComplainant : Prop
  filedInCourtOffice : Prop
  specifiesConclusionsAndBriefGrounds : Prop

def EthicsLeaveApplicationFormalities.comply (f : EthicsLeaveApplicationFormalities) : Prop :=
  f.correctJudicialDistrictOffice ∧ f.decisionCopyAndContestationDocumentsAsRequired ∧
    f.presentationNotice ∧ f.servedOtherParty ∧ f.servedPoliceDirector ∧ f.servedTribunal ∧
    f.servedComplainant ∧ f.filedInCourtOffice ∧ f.specifiesConclusionsAndBriefGrounds

def ethicsLeaveApplicationTimely (decision application : Nat)
    (inabilityToActEstablished extensionGrantedCoversApplication : Prop) : Prop :=
  decision ≤ application ∧
    (application ≤ decision + 30 ∨
      (inabilityToActEstablished ∧ extensionGrantedCoversApplication))

def ethicsIncidentalAppealTimely (mainApplicationServed incidentalAppeal : Nat)
    (byRespondent filedInSameManner : Prop) : Prop :=
  mainApplicationServed ≤ incidentalAppeal ∧ incidentalAppeal ≤ mainApplicationServed + 30 ∧
    byRespondent ∧ filedInSameManner

/-- Section 244.1. Filing alone does not stay execution. -/
def ethicsAppealStayAllowed (byCourtOfQuebecJudge stayRequested seriousPrejudiceEstablished
    leaveApplicationFiled : Prop) : Prop :=
  byCourtOfQuebecJudge ∧ stayRequested ∧ seriousPrejudiceEstablished ∧ leaveApplicationFiled

end QuebecLaw.Police
