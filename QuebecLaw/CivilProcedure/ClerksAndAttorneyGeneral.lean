namespace QuebecLaw.CivilProcedure

inductive EmergencyClerkRequest where
  | ordinary
  | incidentPoliceAssistanceOrPrejudgmentSeizure
  | stay
  | excluded
  deriving DecidableEq, Repr

def article71EmergencyClerkJurisdiction (request : EmergencyClerkRequest)
    (judgeAbsentOrUnable delayRisksLossOrSeriousPrejudice noJudgeOrSpecialClerkInDistrict
      cannotReachAnotherDistrictOrOnCallJudge : Bool) : Bool :=
  judgeAbsentOrUnable && delayRisksLossOrSeriousPrejudice &&
    match request with
    | .ordinary => true
    | .incidentPoliceAssistanceOrPrejudgmentSeizure => noJudgeOrSpecialClerkInDistrict
    | .stay => cannotReachAnotherDistrictOrOnCallJudge
    | .excluded => false

inductive SpecialClerkApplication where
  | enumeratedApplication
  | pleadingDuringProceedingOrExecution
  | other
  deriving DecidableEq, Repr

def article72SpecialClerkMayRule (application : SpecialClerkApplication)
    (contested partiesConsent : Bool) : Bool :=
  match application with
  | .enumeratedApplication => true
  | .pleadingDuringProceedingOrExecution => !contested || partiesConsent
  | .other => false

inductive HomologationRoute where
  | outsideArticle
  | specialClerkMayHomologate
  | referToJudgeOrCourt
  deriving DecidableEq, Repr

def article72HomologationRoute
    (withinAgreementCategories childrenInsufficientlyProtected consentGivenUnderDuress : Bool) :
    HomologationRoute :=
  if !withinAgreementCategories then .outsideArticle
  else if childrenInsufficientlyProtected || consentGivenUnderDuress then .referToJudgeOrCourt
  else .specialClerkMayHomologate

def article73SpecialClerkNonContentiousJurisdiction
    (nonContentious expresslyExcluded : Bool) : Bool :=
  nonContentious && !expresslyExcluded

inductive ClerkReviewDecision where
  | trialNonAdministrative
  | specialClerkReviewable
  | specialClerkExcludedDefault
  | appellateClerk
  | trialAdministrative
  deriving DecidableEq, Repr

inductive ClerkReviewForum where
  | judgeInChambersOrCourt
  | appellateJudge
  deriving DecidableEq, Repr

def article74ClerkReviewForum : ClerkReviewDecision → Option ClerkReviewForum
  | .trialNonAdministrative | .specialClerkReviewable => some .judgeInChambersOrCourt
  | .appellateClerk => some .appellateJudge
  | .specialClerkExcludedDefault | .trialAdministrative => none

def article74ClerkReviewApplicationCompliant
    (groundsStated notifiedOtherParties filed : Bool) (daysAfterDecision : Nat) : Bool :=
  groundsStated && notifiedOtherParties && filed && decide (daysAfterDecision ≤ 10)

def article75StateMayUsePrivateDisputeProcess
    (beforeCourt advisable compliesWithGovernmentRegulations
      permittedByPublicInterestOrApplicableStandards : Bool) : Bool :=
  beforeCourt && advisable && compliesWithGovernmentRegulations &&
    permittedByPublicInterestOrApplicableStandards

inductive AttorneyGeneralNoticeGround where
  | challengeRuleOperabilityConstitutionalApplicabilityOrValidity
  | charterReparationAgainstCoveredPublicDefendant
  | waterNavigabilityFloatabilityOrBedOrBankOwnership
  | other
  deriving DecidableEq, Repr

def article76NoticeRequired (ground : AttorneyGeneralNoticeGround) : Bool :=
  ground != .other

def article76MayRuleOnGround (ground : AttorneyGeneralNoticeGround)
    (noticeValid groundSetOutInNotice : Bool) : Bool :=
  !article76NoticeRequired ground || (noticeValid && groundSetOutInNotice)

structure AttorneyGeneralNoticeFacts where
  specifiesContentionsAndGrounds : Bool
  servedQuebecAttorneyGeneralByBailiff : Bool
  servedAsSoonAsPossible : Bool
  includesAllFiledPleadings : Bool
  daysBeforeApplicableEvent : Nat
  attorneyGeneralWaivedNoticePeriod : Bool
  concernsFederalJurisdiction : Bool
  servedAttorneyGeneralOfCanada : Bool
  concernsCriminalOrPenalMatter : Bool
  notifiedDirectorOfCriminalAndPenalProsecutions : Bool

/-- The reference event is readiness for trial in civil matters and trial otherwise. -/
def article77NoticeRequirementsMet (facts : AttorneyGeneralNoticeFacts) : Bool :=
  facts.specifiesContentionsAndGrounds && facts.servedQuebecAttorneyGeneralByBailiff &&
    facts.servedAsSoonAsPossible && facts.includesAllFiledPleadings &&
    (decide (30 ≤ facts.daysBeforeApplicableEvent) || facts.attorneyGeneralWaivedNoticePeriod) &&
    (!facts.concernsFederalJurisdiction || facts.servedAttorneyGeneralOfCanada) &&
    (!facts.concernsCriminalOrPenalMatter || facts.notifiedDirectorOfCriminalAndPenalProsecutions)

end QuebecLaw.CivilProcedure
