/-! Partial A-8.2 model of credit assessment requests and supervision. -/
namespace QuebecLaw.CreditAssessment.RequestsAndSupervision

inductive RequestReply where
  | grant | refusal (reasonsIncluded : Prop)

def RequestReply.contentCompliant : RequestReply → Prop
  | .grant => True
  | .refusal reasons => reasons

inductive GrantedAction where
  | creditRating (communicated explanationsProvided : Prop)
  | protectionMeasure (requestedTakingSuspensionOrRevocationCompleted : Prop)

def GrantedAction.completed : GrantedAction → Prop
  | .creditRating communicated explanations => communicated ∧ explanations
  | .protectionMeasure completed => completed

inductive ComplaintBody where
  | authority | commission

def ComplaintBody.otherBodyHasJurisdiction (recipient : ComplaintBody)
    (authorityJurisdiction commissionJurisdiction : Prop) : Prop :=
  match recipient with
  | .authority => commissionJurisdiction
  | .commission => authorityJurisdiction

/-- Section 26. Transfer seizes the receiving body by operation of law. -/
def receivingBodySeized (transferCompleted : Prop) : Prop := transferCompleted

def sendingBodyRetainsJurisdiction (authorityJurisdiction commissionJurisdiction : Prop) :
    Prop :=
  authorityJurisdiction ∧ commissionJurisdiction

inductive SupervisedPractice where
  | commercial | management | other

def SupervisedPractice.withinScope : SupervisedPractice → Prop
  | .other => False
  | _ => True

inductive FailureActor where
  | group (controlledByAgent : Prop)
  | controller (groupController actingForAgentInPerformingObligation : Prop)
  | other

def FailureActor.attributable : FailureActor → Prop
  | .group controlled => controlled
  | .controller control performs => control ∧ performs
  | .other => False

structure FairTreatment where
  fairTreatmentOfRecordSubjects : Prop
  adequateInformationAboutRights : Prop
  meansForTimelyExercise : Prop
  complaintAndDisputePolicy : Prop
  complaintsRegister : Prop
  otherwiseSoundCommercialPractices : Prop

def FairTreatment.compliant (facts : FairTreatment) : Prop :=
  facts.fairTreatmentOfRecordSubjects ∧ facts.adequateInformationAboutRights ∧
    facts.meansForTimelyExercise ∧ facts.complaintAndDisputePolicy ∧
    facts.complaintsRegister ∧ facts.otherwiseSoundCommercialPractices

/-- Section 19. Requires the telephone number specified by section 10. -/
def securityAlertRequestCompliant
    (includesSection10TelephoneNumber : Prop) : Prop :=
  includesSection10TelephoneNumber

/-- Section 20. Statement or accepted proposal, non-defamatory explanation, prescribed words and other conditions. -/
def explanatoryStatementRequestCompliant
    (statementSuppliedOrAgentProposalAccepted describesSection11Disagreement nonDefamatorySubjectPerspective : Prop) (words limit : Nat) (otherRegulatoryConditions : Prop) : Prop :=
  statementSuppliedOrAgentProposalAccepted ∧ describesSection11Disagreement ∧ nonDefamatorySubjectPerspective ∧ words ≤ limit ∧ otherRegulatoryConditions

/-- Section 21. Mandatory grant of compliant request. -/
def requestGrantCompliant
    (subdivisionRequirementsMet requestGranted : Prop) : Prop :=
  subdivisionRequirementsMet → requestGranted

/-- Section 22. Prompt written grant or reasoned refusal, with recourse and deadline information. -/
def replyCompliant
    (recordHolderReceivedRequest writtenReplySentToRequester prompt withinPrescribedDeadline informedOfRecoursesAndTimeLimit : Prop) (reply : RequestReply) : Prop :=
  recordHolderReceivedRequest → writtenReplySentToRequester ∧ reply.contentCompliant ∧ prompt ∧ withinPrescribedDeadline ∧ informedOfRecoursesAndTimeLimit

/-- Section 23. Timely rating and explanation or taking, suspending or revoking a protection measure. -/
def grantedRequestFollowUpCompliant
    (requestGranted prompt withinPrescribedDeadline : Prop) (action : GrantedAction) : Prop :=
  requestGranted → prompt ∧ withinPrescribedDeadline ∧ action.completed

/-- Section 24. Commission review of merits of refusal under private-sector privacy review rules. -/
def commissionDisagreementReviewAvailable
    (interestedPerson contestsMeritsOfReasonForRefusingStatutoryRight : Prop) : Prop :=
  interestedPerson ∧ contestsMeritsOfReasonForRefusingStatutoryRight

/-- Section 25. Complaint to Authority for no timely reply or improper follow-up after grant. -/
def authorityComplaintAvailable
    (personMadeRequest noTimelyReply grantedButNoCompliantFollowUp : Prop) : Prop :=
  personMadeRequest ∧ (noTimelyReply ∨ grantedButNoCompliantFollowUp)

/-- Section 26. Reciprocal transfer to body with jurisdiction and concurrent jurisdiction retained. Separate effects account for transfer and retention. -/
def transferRequired
    (recipient : ComplaintBody) (authorityJurisdiction commissionJurisdiction : Prop) : Prop :=
  recipient.otherBodyHasJurisdiction authorityJurisdiction commissionJurisdiction

/-- Section 27. Limited exclusion of Commission jurisdiction for free-access complaints involving section 46. -/
def commissionExcludedFromFreeAccessComplaint
    (complaintUnderP391Section33 concernsApplicationOfSection46 : Prop) : Prop :=
  complaintUnderP391Section33 ∧ concernsApplicationOfSection46

/-- Section 28. Authority supervises commercial and management practices. -/
def authorityHasPracticeOversight
    (practice : SupervisedPractice) : Prop :=
  practice.withinScope

/-- Section 29. Outsourcing by itself leaves the agent's obligations intact. -/
def outsourcingPreservesObligation
    (otherwiseObliged _partOfGovernedActivityOutsourced : Prop) : Prop :=
  otherwiseObliged

/-- Section 30. Controlled groups must comply with agent prohibitions, including aggregate conduct. -/
def controlledGroupProhibitionApplies
    (groupControlled statutoryProhibitionAppliesToAgent individualContravention aggregateConductWouldContraveneIfDoneByOne : Prop) : Prop :=
  groupControlled ∧ statutoryProhibitionAppliesToAgent ∧ (individualContravention ∨ aggregateConductWouldContraveneIfDoneByOne)

/-- Section 31. Treat qualifying failures by controlled group or controller acting for agent as agent's own. -/
def failureAttributedToAgent
    (failureToComply : Prop) (actor : FailureActor) : Prop :=
  failureToComply ∧ actor.attributable

/-- Section 32. Inspection may extend to affiliate when necessary, regardless of its own covered activities. -/
def affiliateInspectionPowerExtends
    (authorizedToInspectAgent affiliatedGroup considersNecessaryToCompleteComplianceCheck _affiliateCarriesOnRegulatedActivity : Prop) : Prop :=
  authorizedToInspectAgent ∧ affiliatedGroup ∧ considersNecessaryToCompleteComplianceCheck

/-- Section 33. Authority prohibits third-party performance after written notice and at least 15 days for observations. -/
def authorityMayProhibitThirdPartyPerformance
    (inAuthorityOpinionDifficultOrIneffective writtenPriorNoticeUnderJ3Section5 : Prop) (daysAllowedForObservations : Nat) : Prop :=
  inAuthorityOpinionDifficultOrIneffective ∧ writtenPriorNoticeUnderJ3Section5 ∧ 15 ≤ daysAllowedForObservations

/-- Section 34. Insurers Act sections 8–19 apply with adaptations. -/
def insurersActSectionAppliesAsAdapted
    (article : Nat) : Prop :=
  8 ≤ article ∧ article ≤ 19

/-- Section 35. Fair treatment and enumerated sound-commercial-practice requirements. -/
def commercialPracticesCompliant
    (facts : FairTreatment) : Prop :=
  facts.compliant

/-- Section 36. Agent must be able to show sound commercial practices to the Authority. -/
def agentCanDemonstrateSoundPractices
    (canDemonstrateToAuthority : Prop) : Prop :=
  canDemonstrateToAuthority

end QuebecLaw.CreditAssessment.RequestsAndSupervision
