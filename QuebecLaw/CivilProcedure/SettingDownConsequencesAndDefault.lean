namespace QuebecLaw.CivilProcedure

inductive SettingDownDisposition where
  | inadmissible
  | mayCancelOnOwnInitiative
  | clearsArticle176
  deriving DecidableEq, Repr

def article176SettingDownDisposition (outOfTime prematureOrIrregular : Bool) :
    SettingDownDisposition :=
  if outOfTime then .inadmissible
  else if prematureOrIrregular then .mayCancelOnOwnInitiative
  else .clearsArticle176

def article177PresumedDiscontinuance (plaintiffFiledWithinStrictLimit : Bool)
    (otherPartyDaysAfterExpiry : Option Nat) : Bool :=
  !plaintiffFiledWithinStrictLimit &&
    !(otherPartyDaysAfterExpiry.any fun days => decide (days ≤ 30))

def article177CourtMayRelieve (inFactImpossibleToActInTime : Bool) : Bool :=
  inFactImpossibleToActInTime

def article177NewTimeLimitMayBeExtended (compellingReason : Bool) : Bool :=
  compellingReason

def article178ClerkMustNotifyTrialDate
    (setDownForTrial dateSetByCourt dateSetWithPartiesConsent : Bool) : Bool :=
  setDownForTrial && !dateSetByCourt && !dateSetWithPartiesConsent

def article178NoticeTimingCompliant
    (withinOneToTwoMonths shorterThanOneMonth partiesAgreedToShorterNotice : Bool) : Bool :=
  withinOneToTwoMonths || (shorterThanOneMonth && partiesAgreedToShorterNotice)

def article178ReceiptPresumed (notificationRecorded : Bool) : Bool :=
  notificationRecorded

def article178NonReceiptGroundNotBarred (partyReceived lawyerReceived : Bool) : Bool :=
  !partyReceived && !lawyerReceived

def article179MayConveneLawyers (caseSetDown presidingOrDesignatedJudge : Bool) : Bool :=
  caseSetDown && presidingOrDesignatedJudge

def article179LawyerMustProvideEvidence
    (requestedByJudge intendedForTrial alreadyFiled : Bool) : Bool :=
  requestedByJudge && intendedForTrial && !alreadyFiled

inductive DefaultNoticeRoute where
  | noFurtherNotice
  | attorneyGeneralOneMonthBeforeSettingDown
  | defendantFiveDaysBeforeTrial
  deriving DecidableEq, Repr

inductive DefendantDefaultGround where
  | noAnswer (attributableToAttorneyGeneral : Bool)
  | missedConferenceWithoutValidCause
  | failedToDefendInTime
  deriving DecidableEq, Repr

def article180NoticeRoute : DefendantDefaultGround → DefaultNoticeRoute
  | .noAnswer false => .noFurtherNotice
  | .noAnswer true => .attorneyGeneralOneMonthBeforeSettingDown
  | .missedConferenceWithoutValidCause | .failedToDefendInTime => .defendantFiveDaysBeforeTrial

inductive SpecialClerkDefaultRoute where
  | onApplicationExhibitsAndAffidavit
  | afterEvidence
  | outsideSpecialClerkJurisdiction
  deriving DecidableEq, Repr

def article181SpecialClerkDefaultRoute
    (soleServiceOrMovableSalePrice amountClearInAuthenticActOrPrivateWriting familyMatter :
      Bool) : SpecialClerkDefaultRoute :=
  if soleServiceOrMovableSalePrice || amountClearInAuthenticActOrPrivateWriting then
    .onApplicationExhibitsAndAffidavit
  else if familyMatter then .outsideSpecialClerkJurisdiction
  else .afterEvidence

inductive DefaultEvidenceAction where
  | presentAffidavit
  | defendantCallsWitness
  | defendantCrossExaminesPlaintiffWitness
  | examinationByClerkOrJudgeInChambers
  deriving DecidableEq, Repr

def article182EvidenceActionPermitted : DefaultEvidenceAction → Bool
  | .defendantCallsWitness => false
  | _ => true

def article182DepositionMustBeRecorded (partiesWaivedRecording : Bool) : Bool :=
  !partiesWaivedRecording

inductive PartialDefaultRoute where
  | outsideArticle
  | mayProceedFirstAgainstDefaulters
  | noticeRequiredBeforeProceedingAgainstDefaulters
  | proceedAgainstAllUnderProtocol
  deriving DecidableEq, Repr

def article183PartialDefaultRoute
    (someButNotAllDefendantsInDefault needsUniformDecision notifiedAllProtocolParties : Bool) :
    PartialDefaultRoute :=
  if !someButNotAllDefendantsInDefault then .outsideArticle
  else if needsUniformDecision then .proceedAgainstAllUnderProtocol
  else if notifiedAllProtocolParties then .mayProceedFirstAgainstDefaulters
  else .noticeRequiredBeforeProceedingAgainstDefaulters

end QuebecLaw.CivilProcedure
