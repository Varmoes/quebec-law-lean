namespace QuebecLaw.AccessAndPrivacy.RequestProcessing

/-- Section 48. Supply the applicable provenance classification from the archived text. -/
def referralRequired48 (moreAppropriateBodyInOfficersOpinion documentByOrForOtherBody : Bool) :
    Bool :=
  moreAppropriateBodyInOfficersOpinion || documentByOrForOtherBody

def referralNoticeSufficient48 (within47FirstParagraphDeadline namesCompetentBody
    namesItsAccessOfficer providesApplicable45Or46Particulars writtenRequest writtenNotice :
    Bool) : Bool :=
  within47FirstParagraphDeadline && namesCompetentBody && namesItsAccessOfficer &&
    providesApplicable45Or46Particulars && (!writtenRequest || writtenNotice)

/-- Elapsed days from receipt, with calendar conventions resolved by the caller. -/
def initialThirdPartyNotice49 (daysSinceReceipt : Nat) (writtenNoticeSent
    opportunityForWrittenObservations applicantToldOfNoticeAndDeadlines : Bool) : Bool :=
  daysSinceReceipt <= 20 && writtenNoticeSent && opportunityForWrittenObservations &&
    applicantToldOfNoticeAndDeadlines

def alternativeNotificationAvailable49 (reasonableStepsTaken directNotificationFailed : Bool) :
    Bool :=
  reasonableStepsTaken && directNotificationFailed

def collectivePublicationComplete49 (published : List Bool) : Bool :=
  !published.isEmpty && published.all id

def deemedThirdPartyConsent49 (observationPeriodExpired timelyObservations : Bool) : Bool :=
  observationPeriodExpired && !timelyObservations

def thirdPartyDecisionNoticeRequired49 (usedPublicNotice writtenObservationsFromThirdParty : Bool) :
    Bool :=
  !usedPublicNotice || writtenObservationsFromThirdParty

/-- The fifteen days run from presentation of observations or the expiry of their period. -/
def writtenDecisionNoticeSufficient49 (daysSinceApplicableTrigger : Nat)
    (writtenNoticeToApplicant thirdPartyNoticeRequired writtenNoticeToThirdParty : Bool) : Bool :=
  daysSinceApplicableTrigger <= 15 && writtenNoticeToApplicant &&
    (!thirdPartyNoticeRequired || writtenNoticeToThirdParty)

def accessDecisionExecutory49 (decisionGrantsAccess fifteenDaysAfterSendingExpired : Bool) : Bool :=
  decisionGrantsAccess && fifteenDaysAfterSendingExpired

def decisionExplanationSufficient50 (refusesDisclosure givesReasons identifiesActProvision
    assistanceRequested providesAssistance : Bool) : Bool :=
  (!refusesDisclosure || (givesReasons && identifiesActProvision)) &&
    (!assistanceRequested || providesAssistance)

structure WrittenDecision51 where
  decisionMadeInWriting : Bool
  applicantSentCopy : Bool
  thirdPartyProperlySubmittedObservations : Bool
  thirdPartySentCopy : Bool
  refusal : Bool
  refusalProvisionTextEnclosed : Bool
  reviewNoticeWithDeadlineEnclosed : Bool

def writtenDecisionSufficient51 (f : WrittenDecision51) : Bool :=
  f.decisionMadeInWriting && f.applicantSentCopy &&
    (!f.thirdPartyProperlySubmittedObservations || f.thirdPartySentCopy) &&
    (!f.refusal || f.refusalProvisionTextEnclosed) && f.reviewNoticeWithDeadlineEnclosed

def deemedDenial52 (applicableDeadlineExpired requestGivenEffectInTime : Bool) : Bool :=
  applicableDeadlineExpired && !requestGivenEffectInTime

def reviewAvailableFromDelay52 (writtenRequest applicableDeadlineExpired
    requestGivenEffectInTime : Bool) : Bool :=
  writtenRequest && deemedDenial52 applicableDeadlineExpired requestGivenEffectInTime

def preservationRequired52_1 (documentSubjectToAccessRequest
    stillNeededToAllowExhaustionOfActRecourses : Bool) : Bool :=
  documentSubjectToAccessRequest && stillNeededToAllowExhaustionOfActRecourses

def protectionResponsibility52_2 (publicBody holdsPersonalInformation : Bool) : Bool :=
  publicBody && holdsPersonalInformation

end QuebecLaw.AccessAndPrivacy.RequestProcessing
