namespace QuebecLaw.Police.EthicsConciliationAndInvestigations

/-- Section 148. The statutory examples inform the public-interest classification. -/
def commissionerMustRetain (publicInterest clearlyFrivolousOrVexatious
    validObjectionToConciliation : Bool) : Bool :=
  publicInterest || clearlyFrivolousOrVexatious || validObjectionToConciliation

/-- Section 149. Use the receipt or identification date applicable to the complaint. -/
def preliminaryDispositionInTime (daysSinceApplicableTrigger : Nat) : Bool :=
  daysSinceApplicableTrigger ≤ 40

inductive DispositionNoticeRecipient where
  | complainant | officer | policeForceDirector | competentOutsideQuebecAuthority
  deriving DecidableEq

def dispositionNoticeRecipients (quebecOfficerComplaintLodgedInOtherProvinceOrTerritory : Bool) :
    List DispositionNoticeRecipient :=
  [.complainant, .officer, .policeForceDirector] ++
    (if quebecOfficerComplaintLodgedInOtherProvinceOrTerritory then
      [.competentOutsideQuebecAuthority] else [])

def criminalInvestigationReferralRequired (possibleCriminalOffence : Bool) : Bool :=
  possibleCriminalOffence

/-- Section 150. The event or knowledge date is supplied after legal classification. -/
def complaintOrReportPrescriptionYears : Nat := 1

/-- Section 151. Leaving office does not end jurisdiction over conduct in office. -/
def formerOfficerStillSubject (actCommittedWhileOfficer : Bool) : Bool :=
  actCommittedWhileOfficer

/-- Section 152. Forward the writing without delay and without reading it. -/
def outgoingWritingHandledLawfully (deliveredWithoutDelay contentsUnread : Bool) : Bool :=
  deliveredWithoutDelay && contentsUnread

def inboundWritingMustBeDelivered (fromCommissioner addressedToDetainedPerson : Bool) : Bool :=
  fromCommissioner && addressedToDetainedPerson

/-- Section 153. Registration is required for complaints and reports. Written notice
of receipt is required if the person's identity is known. -/
def receiptProcessingComplies (recorded identityKnown writtenReceiptNoticeSent : Bool) : Bool :=
  recorded && (!identityKnown || writtenReceiptNoticeSent)

/-- Section 154. The extra training condition applies to discriminatory conduct complaints. -/
def conciliatorEligible (currentOrFormerOfficer allegesDiscrimination
    appropriatelyTrained : Bool) : Bool :=
  !currentOrFormerOfficer && (!allegesDiscrimination || appropriatelyTrained)

/-- Section 155. The officer's employer bears the costs at the Minister's rates. -/
def conciliationCostForEmployer (ministerialRate chargeableUnits : Nat) : Nat :=
  ministerialRate * chargeableUnits

/-- Sections 156 and 162. Settlement must have both parties' acceptance and,
to deem withdrawal, written approval and both signatures. -/
def mutualSettlementAccepted (complainantAccepts officerAccepts : Bool) : Bool :=
  complainantAccepts && officerAccepts

def complaintDeemedWithdrawn (written approvedByCommissioner complainantSigned officerSigned :
    Bool) : Bool :=
  written && approvedByCommissioner && complainantSigned && officerSigned

/-- Section 157. Remote proceedings retain both parties' presence and require
real-time sound and video, necessity and reasonable advance notice. -/
def participationComplies (complainantPresent officerPresent officerInUniform : Bool) : Bool :=
  complainantPresent && officerPresent && !officerInUniform

def remoteConciliationComplies (commissionerFindsNecessary canHearInRealTime canSeeInRealTime
    reasonablyNotifiedBothParties : Bool) : Bool :=
  commissionerFindsNecessary && canHearInRealTime && canSeeInRealTime &&
    reasonablyNotifiedBothParties

/-- Section 158. A failed conciliation is reported and the file returns to the Commissioner. -/
def failedConciliationHandledLawfully (reportedToCommissioner fileReturned : Bool) : Bool :=
  reportedToCommissioner && fileReturned

/-- Section 159. An authorized extension supplies the extended time limit from referral. -/
def conciliationCompletedInTime (daysSinceReferral : Nat) (authorizedLimit : Option Nat) : Bool :=
  daysSinceReferral ≤ authorizedLimit.getD 45

/-- Sections 160 and 161. Public interest permits termination, and after failure
the Commissioner may return a complaint to conciliation with both parties' consent. -/
def mayTerminateInPublicInterest (commissionerConsidersInPublicInterest : Bool) : Bool :=
  commissionerConsidersInPublicInterest

def mayReturnFailedConciliation (commissionerConsidersSettlementPossible officerConsents
    complainantConsents : Bool) : Bool :=
  commissionerConsidersSettlementPossible && officerConsents && complainantConsents

/-- Section 163. Neither the complaint nor the settlement may appear in the personal record. -/
def personalRecordAfterSettlementComplies (referenceToComplaint referenceToSettlement : Bool) :
    Bool :=
  !referenceToComplaint && !referenceToSettlement

/-- Section 164. This is the specified exception to the bar on conciliation statements. -/
def statementWithinEvidenceException (beforeEthicsTribunal officerAllegedlyKnewFalse
    allegedIntentToMislead : Bool) : Bool :=
  beforeEthicsTribunal && officerAllegedlyKnewFalse && allegedIntentToMislead

inductive InvestigationDecision where
  | noUnsettledComplaint | discretionary | required
  deriving DecidableEq

/-- Section 165. A discrimination allegation changes the investigation decision. -/
def investigationAfterConciliation (unsettledComplaint allegesDiscriminatoryConduct : Bool) :
    InvestigationDecision :=
  if !unsettledComplaint then .noUnsettledComplaint
  else if allegesDiscriminatoryConduct then .required else .discretionary

def investigationAllowsResumption (bothPartiesConsent : Bool) : Bool :=
  bothPartiesConsent

/-- Section 167. The statutory inquiry concerns whether a Tribunal citation is warranted. -/
def investigationObjectiveIsCitationAssessment : Bool := true

/-- Section 168. Classifications reflect the Commissioner's opinion. -/
def groundsToDeclineOrEndInvestigation (frivolousVexatiousOrBadFaith
    complainantUnjustifiablyDeclinedConciliation complainantRefusedInvestigationCooperation
    unnecessaryInCircumstances : Bool) : Bool :=
  frivolousVexatiousOrBadFaith || complainantUnjustifiablyDeclinedConciliation ||
    complainantRefusedInvestigationCooperation || unnecessaryInCircumstances

def reportMayBeMentionedUnderSection168 (investigationRefusedOrTerminatedFollowingReport : Bool) :
    Bool :=
  !investigationRefusedOrTerminatedFollowingReport

end QuebecLaw.Police.EthicsConciliationAndInvestigations
