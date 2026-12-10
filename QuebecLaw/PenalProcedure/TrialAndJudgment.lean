namespace QuebecLaw.PenalProcedure.TrialAndJudgment

inductive TrialVenue where
  | originatingDistrict | pleaDestinationDistrict | otherDistrict
  deriving DecidableEq

/-- Article 187. Special venue powers under articles 175–177 are evaluated separately. -/
def venueAuthorized (deemedNotGuilty prosecutorRequiresOrigin authorizedJudgeFindsJustice :
    Prop) : TrialVenue → Prop
  | .originatingDistrict => True
  | .pleaDestinationDistrict => deemedNotGuilty ∧ ¬ prosecutorRequiresOrigin
  | .otherDistrict =>
    deemedNotGuilty ∧ ¬ prosecutorRequiresOrigin ∧ authorizedJudgeFindsJustice

/-- Article 188. Mandatory trial despite defendant absence, subject to prosecutor absence. -/
def deemedPleaTrialRequired (properService deemedNotGuilty prosecutorPresent : Prop) : Prop :=
  properService ∧ deemedNotGuilty ∧ prosecutorPresent

def deemedPleaDefaultPermittedWithoutProsecutor (properService deemedNotGuilty
    prosecutorAbsent evidenceInRecord : Prop) : Prop :=
  properService ∧ deemedNotGuilty ∧ prosecutorAbsent ∧ evidenceInRecord

def remoteDepositionAuthorized (under188 prosecutorChooses identifiesWitness
    liveAudio liveVideo : Prop) : Prop :=
  under188 ∧ prosecutorChooses ∧ identifiesWitness ∧ liveAudio ∧ liveVideo

/-- Article 188.1. Report and qualifications together support substitution for testimony. -/
def expertReportStandsForTestimony (under188 reportFiled qualificationsDocumentFiled :
    Prop) : Prop :=
  under188 ∧ reportFiled ∧ qualificationsDocumentFiled

/-- Article 189. Default on a prosecutor application where the defendant alone is absent. -/
def defaultAtProsecutorRequest (defendantAbsent provedDulyConvened prosecutorPresent
    prosecutorApplied : Prop) : Prop :=
  defendantAbsent ∧ provedDulyConvened ∧ prosecutorPresent ∧ prosecutorApplied

/-- Article 190. Dismissal is discretionary where the prosecutor alone fails to attend. -/
def dismissalPermittedForProsecutorAbsence (prosecutorAbsent provedDulyConvened
    defendantPresent : Prop) : Prop :=
  prosecutorAbsent ∧ provedDulyConvened ∧ defendantPresent

/-- Article 191. Default disposition is available if both absent parties were convened. -/
def defaultPermittedWhenBothAbsent (bothAbsent proofBothDulyConvened evidenceInRecord :
    Prop) : Prop :=
  bothAbsent ∧ proofBothDulyConvened ∧ evidenceInRecord

inductive TrialRoute where
  | article188 | article189 | article191 | other
  deriving DecidableEq

/-- Article 191.0.1. Special admissibility ground notwithstanding Chapter I, Division IX. -/
def appliesSpecialEvidenceRule : TrialRoute → Bool
  | .other => false
  | _ => true

def admissibleUnderSpecialEvidenceRule (route : TrialRoute)
    (relevant reasonableGuaranteesOfReliability : Prop) : Prop :=
  appliesSpecialEvidenceRule route = true ∧ relevant ∧ reasonableGuaranteesOfReliability

/-- Article 191.1. Clerk may transmit and file documents received from the prosecutor. -/
def clerkMayTransmitAndFile (forSpecialEvidenceRule receivedFromProsecutor : Prop) : Prop :=
  forSpecialEvidenceRule ∧ receivedFromProsecutor

inductive Representative where
  | personal | attorney | director | officer | other

/-- Article 192. Role classifications include the statute’s recognized legal-person officers. -/
def appearanceAuthorized (partyIsLegalPerson : Prop) : Representative → Prop
  | .personal => ¬ partyIsLegalPerson
  | .attorney => True
  | .director | .officer => partyIsLegalPerson
  | .other => False

/-- Article 192.1. One of the lawyer and defendant normally gives written notice. -/
def counselAppearanceNoticeSatisfied (writtenNoticeWithContact
    informedCourtInPresenceOfProsecutorRepresentative : Prop) : Prop :=
  writtenNoticeWithContact ∨ informedCourtInPresenceOfProsecutorRepresentative

/-- Article 193. Judicial choice on a plea of guilty entered before judgment. -/
def pleaAdmissionMayBeConsidered (pleadedGuiltyBeforeTrialJudge beforeJudgment : Prop) :
    Prop :=
  pleadedGuiltyBeforeTrialJudge ∧ beforeJudgment

/-- Article 193.1. An offence related to the same case need not be included in the charge. -/
def alternateGuiltyPleaMayBeAccepted (notGuiltyToOriginal guiltyToSameCaseOffence
    prosecutorConsents : Prop) : Prop :=
  notGuiltyToOriginal ∧ guiltyToSameCaseOffence ∧ prosecutorConsents

inductive OffenceDisposition where
  | acquitted | declaredGuilty
  deriving DecidableEq

def dispositionsForAcceptedAlternatePlea : OffenceDisposition × OffenceDisposition :=
  (.acquitted, .declaredGuilty)

/-- Article 194. The presiding judge may order an in-camera trial on the specified grounds. -/
def closedTrialAuthorized (presidingJudgeOrders generalInterest publicOrder : Prop) : Prop :=
  presidingJudgeOrders ∧ (generalInterest ∨ publicOrder)

/-- Article 194.1. Applies to identification of an under-18 defendant or witness. -/
def identifyingPublicationProhibited (defendantOrWitness identifies
    necessaryForAdministrationOfJustice necessaryForQuebecAct disclosedToPublic : Prop)
    (age : Nat) : Prop :=
  age < 18 ∧ defendantOrWitness ∧ identifies ∧ ¬ necessaryForAdministrationOfJustice ∧
    ¬ (necessaryForQuebecAct ∧ ¬ disclosedToPublic)

def minorIdentificationFineBounds : Nat × Nat := (625, 5000)

/-- Article 194.2. Only proven journalists may make an audio recording, unless prohibited. -/
def audioRecordingPermitted (provedJournalist judgeProhibited : Prop) : Prop :=
  provedJournalist ∧ ¬ judgeProhibited

inductive HearingMediaActivity where
  | imageRecording | audioBroadcast | imageBroadcast | other

def hearingMediaActivityProhibited : HearingMediaActivity → Bool
  | .imageRecording | .audioBroadcast | .imageBroadcast => true
  | .other => false

/-- Article 195. A serious inability calls for a replacement from the same jurisdiction. -/
def sameJurisdictionJudgeCanResume (seriousInability sameJurisdiction : Prop) : Prop :=
  seriousInability ∧ sameJurisdiction

def newlyAppointedJudgeMayFinish (ceasedDueToNewCourtAppointment alreadySeized
    agreementOfCourtHeads : Prop) : Prop :=
  ceasedDueToNewCourtAppointment ∧ alreadySeized ∧ agreementOfCourtHeads

/-- Article 196. A decision on a preliminary application binds the trial judge. -/
def priorDecisionBindsTrialJudge (decisionOnPreliminaryApplication madeBeforeTrial : Prop) :
    Prop :=
  decisionOnPreliminaryApplication ∧ madeBeforeTrial

/-- Article 197. The cost order may be made against the party requesting the adjournment. -/
def mayAssessAdjournmentCosts (partyRequested trialAdjourned regulatoryCosts : Prop) : Prop :=
  partyRequested ∧ trialAdjourned ∧ regulatoryCosts

/-- Article 198. The judge may continue or adjourn for the missing notification. -/
def minorNotificationChoiceApplies (applicableParentServiceOrNoticeMissing : Prop)
    (age : Nat) : Prop :=
  age < 18 ∧ applicableParentServiceOrNoticeMissing

/-- Article 199. Eight-day maximum when detention rests solely on these proceedings. -/
def adjournmentWithinDetentionRule (detained defendantConsents detainedForAnotherReason : Prop)
    (days : Nat) : Prop :=
  detained → days ≤ 8 ∨ defendantConsents ∨ detainedForAnotherReason

/-- Article 200. An earlier resumption date requires application, consent and judicial satisfaction. -/
def earlierTrialResumptionAuthorized (applicationMade partiesConsent
    judgeSatisfiedFacilitatesJustice : Prop) (newDate originallyFixedDate : Nat) : Prop :=
  newDate < originallyFixedDate ∧ applicationMade ∧ partiesConsent ∧
    judgeSatisfiedFacilitatesJustice

/-- Article 201. The prosecutor’s freedom operates within legal limits. -/
def prosecutionConductWithinProtectedScope (withinLegalLimits : Prop) : Prop := withinLegalLimits

def fullDefenceRequirementSatisfied (fullAndCompleteDefenceAllowed : Prop) : Prop :=
  fullAndCompleteDefenceAllowed

inductive EvidenceStage where
  | prosecution | defence | rebuttal
  deriving DecidableEq

/-- Article 202. Omit defence or rebuttal evidence when the applicable party declines. -/
def ordinaryEvidenceOrder (defenceElected rebuttalOffered : Bool) : List EvidenceStage :=
  [.prosecution] ++ (if defenceElected then [.defence] else []) ++
    (if rebuttalOffered then [.rebuttal] else [])

/-- Article 203. Testimony may be ordered on a finding of usefulness. -/
def trialJudgeMayOrderTestimony (personBeforeCourt testimonyMayBeUseful : Prop) : Prop :=
  personBeforeCourt ∧ testimonyMayBeUseful

/-- Article 204. The judge may authorize qualified interpretation when required. -/
def interpretationAuthorized (required judgeConsidersQualified : Prop) : Prop :=
  required ∧ judgeConsidersQualified

end QuebecLaw.PenalProcedure.TrialAndJudgment
