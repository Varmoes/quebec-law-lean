namespace QuebecLaw.CivilProcedure

inductive RecusationListedGround where
  | judgeSpouseOfPartyOrLawyer
  | judgeOrSpouseRelatedOrConnectedToPartyOrLawyer (degree : Nat)
  | judgePartyToProceedingOnSimilarIssue
  | judgeAdvisedOnOrPreviouslyArbitratedOrMediatedDispute
  | judgeRepresentedParty
  | judgeMemberShareholderOrOfficerOfEntityParty
  | seriousConflictWithPartyOrLawyer
  | threatsOrInsults (duringProceedingOrPriorYear : Bool)
  | other
  deriving Repr, DecidableEq

/-- The grounds listed in article 202 are illustrative. -/
def article202ListedGround : RecusationListedGround → Bool
  | .judgeOrSpouseRelatedOrConnectedToPartyOrLawyer degree => decide (0 < degree ∧ degree ≤ 4)
  | .threatsOrInsults withinPeriod => withinPeriod
  | .other => false
  | _ => true

def article203JudgeDisqualified (judgeOrSpouseHasInterestInCase : Bool) : Bool :=
  judgeOrSpouseHasInterestInCase

inductive RecusationTimingBasis where
  | statementPreviouslyNotified (tenDaysExpired : Bool)
  | noStatement (partyJustifiesDiligence : Bool)
  deriving Repr, DecidableEq

def article204TimingRequirementMet : RecusationTimingBasis → Bool
  | .statementPreviouslyNotified expired => expired
  | .noStatement diligent => diligent

def article204ApplicationNotificationMet
    (judgeAndOtherPartiesNotified : Bool) (timing : RecusationTimingBasis) : Bool :=
  judgeAndOtherPartiesNotified && article204TimingRequirementMet timing

def article204OralApplicationRequirementsMet
    (duringTrial reasonsRecordedInHearingMinutes : Bool) : Bool :=
  duringTrial && reasonsRecordedInHearingMinutes

def article204ClerkMustImmediatelyInformChief (applicationConcernsSoleJudgeInDistrict : Bool) :
    Bool :=
  applicationConcernsSoleJudgeInDistrict

inductive RecusationDecisionEffect where
  | judgeWithdrawsAndAbstains
  | judgeRemainsSeized
  deriving Repr, DecidableEq

/-- The judge seized of the case decides the application. -/
def article205DecisionEffect (recusationGranted : Bool) : RecusationDecisionEffect :=
  if recusationGranted then .judgeWithdrawsAndAbstains else .judgeRemainsSeized

def article205AppealAvailable (leaveGrantedByCourtOfAppealJudge : Bool) : Bool :=
  leaveGrantedByCourtOfAppealJudge

def article205ClerkMustAdviseChief (trialPostponedBecauseJudgeRecused : Bool) : Bool :=
  trialPostponedBecauseJudgeRecused

inductive PleadingChangeRequest where
  | withdrawal
  | amendment (createsEntirelyNewUnrelatedApplication : Bool)
  deriving Repr, DecidableEq

def article206MayChangeWithoutPriorCourtAuthorization
    (beforeJudgment causesDelay contraryToInterestsOfJustice : Bool)
    (request : PleadingChangeRequest) : Bool :=
  beforeJudgment && !causesDelay && !contraryToInterestsOfJustice &&
    match request with
    | .withdrawal => true
    | .amendment unrelated => !unrelated

inductive PleadingChangeNotificationEffect where
  | notificationRequired
  | waitForOppositionPeriod
  | acceptedAbsentTimelyOpposition
  | submitContestedChangeToCourt
  deriving Repr, DecidableEq

def article207ChangeEffect (otherPartiesNotified timelyOppositionNotified
    tenDayOppositionPeriodExpired : Bool) : PleadingChangeNotificationEffect :=
  if !otherPartiesNotified then .notificationRequired
  else if timelyOppositionNotified then .submitContestedChangeToCourt
  else if tenDayOppositionPeriodExpired then .acceptedAbsentTimelyOpposition
  else .waitForOppositionPeriod

inductive PleadingChangeResponseDeadlineSource where
  | fixedByParties
  | alreadySpecifiedInCaseProtocol
  | fixedByCourt
  deriving Repr, DecidableEq

/-- Applies when another party must respond to the change. -/
def article207ResponseDeadlineSource (partiesFixedDeadline specifiedInProtocol : Bool) :
    PleadingChangeResponseDeadlineSource :=
  if partiesFixedDeadline then .fixedByParties
  else if specifiedInProtocol then .alreadySpecifiedInCaseProtocol
  else .fixedByCourt

def article207NewDefendantMustBeNotifiedWithoutDelay (changeAddsNewDefendant : Bool) : Bool :=
  changeAddsNewDefendant

/-- The court records its decision in the minutes. An amendment is filed as soon
as possible without separate notification under this route. -/
def article208CourtMayAuthorizeInformalChange (duringTrial otherPartiesPresent : Bool) : Bool :=
  duringTrial && otherPartiesPresent

def article208CourtMayOrderImmediateCorrection (beforeJudgment
    clericalFormExpressionOrCalculationErrorInPleading : Bool) : Bool :=
  beforeJudgment && clericalFormExpressionOrCalculationErrorInPleading

inductive JointQuestionOfLawTiming where
  | determineDuringProceeding
  | deferUntilMeritsJudgment
  deriving Repr, DecidableEq

def article209DecisionTiming (jointlySubmittedControversyOnLegalIssueRaisedByDispute
    courtConsidersEarlyDecisionUsefulForOrderlyProgress : Bool) :
    Option JointQuestionOfLawTiming :=
  if !jointlySubmittedControversyOnLegalIssueRaisedByDispute then none
  else if courtConsidersEarlyDecisionUsefulForOrderlyProgress then some .determineDuringProceeding
  else some .deferUntilMeritsJudgment

def article210OrdinaryConsolidationPermitted (multipleProceedingsSamePartiesAndCourt
    undueDelayToAnyParty seriousPrejudiceToThirdPerson : Bool) : Bool :=
  multipleProceedingsSamePartiesAndCourt && !undueDelayToAnyParty && !seriousPrejudiceToThirdPerson

inductive PendingProceedingCoordination where
  | simultaneousTrialAndCommonEvidence
  | useEvidenceFromOneInAnother
  | tryAndDecideOneBeforeOthers
  deriving Repr, DecidableEq

/-- Applies to several proceedings pending before the court, with or without the same parties. -/
def article210CoordinationOptions (multipleProceedingsPendingBeforeCourt : Bool) :
    List PendingProceedingCoordination :=
  if multipleProceedingsPendingBeforeCourt then
    [.simultaneousTrialAndCommonEvidence, .useEvidenceFromOneInAnother, .tryAndDecideOneBeforeOthers]
  else []

def article210SeparationPermitted (applicationsJoinedInSameProceeding
    courtConsidersSeparationAdvisableToProtectPartiesRights : Bool) : Bool :=
  applicationsJoinedInSameProceeding && courtConsidersSeparationAdvisableToProtectPartiesRights

def article211MaySplit (courtConsidersSplitAdvisableToProtectPartiesRights : Bool) : Bool :=
  courtConsidersSplitAdvisableToProtectPartiesRights

def article211ResultingApplicationsTriedBySameJudge (chiefJusticeOrJudgeDecidesOtherwise : Bool) :
    Bool :=
  !chiefJusticeOrJudgeDecidesOtherwise

inductive SplitProceedingAppealAnchor where
  | dateOfNoticeOfJudgmentEndingProceeding
  | dateOfJudgmentEndingProceedingRenderedAtHearing
  deriving Repr, DecidableEq

def article211AppealAnchor (terminatingJudgmentRenderedAtHearing : Bool) :
    SplitProceedingAppealAnchor :=
  if terminatingJudgmentRenderedAtHearing then .dateOfJudgmentEndingProceedingRenderedAtHearing
  else .dateOfNoticeOfJudgmentEndingProceeding

/-- The Court of Québec may act on its own initiative. -/
def article212CourtOfQuebecMayStay
    (superiorCourtApplicationSameLegalBasisOrSameIssuesOfLawAndFact seriousPrejudiceToOtherParties :
      Bool) : Bool :=
  superiorCourtApplicationSameLegalBasisOrSameIssuesOfLawAndFact && !seriousPrejudiceToOtherParties

def article212StayContinues (superiorCourtJudgmentFinal stayRevoked : Bool) : Bool :=
  !superiorCourtJudgmentFinal && !stayRevoked

def article212StayMayBeRevoked (newCircumstancesWarrant : Bool) : Bool :=
  newCircumstancesWarrant

/-- Effective discontinuance restores matters to their former state. -/
def article213TotalDiscontinuanceEffective (plaintiffDiscontinuedWholeApplication
    notifiedOtherParties noticeFiled atCourtInPresenceOfParties : Bool) : Bool :=
  plaintiffDiscontinuedWholeApplication &&
    (atCourtInPresenceOfParties || (notifiedOtherParties && noticeFiled))

def article213PlaintiffBearsCostsByDefault (agreementOrCourtDecisionProvidesOtherwise : Bool) :
    Bool :=
  !agreementOrCourtDecisionProvidesOtherwise

def article214RemainingPlaintiffMayContinue (onePlaintiffDiscontinuedJointApplication : Bool) :
    Bool :=
  onePlaintiffDiscontinuedJointApplication

def article214ContinuedApplicationRequirementsMet (amendedApplicationNotifiedToOthers : Bool) :
    Bool :=
  amendedApplicationNotifiedToOthers

inductive JudicialTenderForm where
  | financialInstitutionUndertaking (letterCopyAndProofOfNotificationFiled : Bool)
  | moneyOrSecurity (depositedWithTrustCompany receiptFiled : Bool)
  deriving Repr, DecidableEq

def article215TenderDocumentationMet (judicialDeclarationRecorded : Bool)
    (form : JudicialTenderForm) : Bool :=
  judicialDeclarationRecorded &&
    match form with
    | .financialInstitutionUndertaking recordsFiled => recordsFiled
    | .moneyOrSecurity deposited receipt => deposited && receipt

/-- Applies to properly deposited money or security. Obtaining it does not prejudice a balance claim. -/
def article215RecipientMayObtainDeposit (tenderConditional : Bool) : Bool :=
  !tenderConditional

/-- A qualifying money deposit excludes a term deposit not repayable at any time before maturity. -/
structure TrustCompanyTenderDepositFacts where
  companyAuthorizedUnderApplicableAct : Bool
  undertakingForQualifyingDepositOfMoneyWhereApplicable : Bool
  undertakingToRemitOnProofOfPerformance : Bool
  documentRecordingUndertakingsFiled : Bool
  deriving Repr

def TrustCompanyTenderDepositFacts.article216RequirementsMet (facts : TrustCompanyTenderDepositFacts) :
    Bool :=
  facts.companyAuthorizedUnderApplicableAct && facts.undertakingForQualifyingDepositOfMoneyWhereApplicable &&
    facts.undertakingToRemitOnProofOfPerformance && facts.documentRecordingUndertakingsFiled

inductive CivilAcquiescenceActor where
  | defendant
  | mandatary (speciallyAuthorized authorizationAttached : Bool)
  | other
  deriving Repr, DecidableEq

def article217DeclarationMeetsRequirements (filedWithCourtOffice plaintiffNotified : Bool)
    (actor : CivilAcquiescenceActor) : Bool :=
  filedWithCourtOffice && plaintiffNotified &&
    match actor with
    | .defendant => true
    | .mandatary authorized attached => authorized && attached
    | .other => false

inductive QualifiedAcquiescenceReply where
  | acceptedInTime
  | refusedInTime
  | unanswered
  deriving Repr, DecidableEq

inductive CivilAcquiescenceEffect where
  | immediateJudgmentBySpecialClerk
  | judgmentAccordingToAcceptedTermsBySpecialClerk
  | proceedingContinuesWithOptionOfJudgmentForSpecifiedAmount
  | awaitReplyDeadline
  | acceptanceWithQualificationsPresumed
  deriving Repr, DecidableEq

/-- If the plaintiff obtains judgment for the specified amount despite refusal,
the proceeding continues only for the balance. -/
def article218Effect (unqualified : Bool) (reply : QualifiedAcquiescenceReply)
    (fifteenDayReplyPeriodExpired : Bool) : CivilAcquiescenceEffect :=
  if unqualified then .immediateJudgmentBySpecialClerk
  else
    match reply with
    | .acceptedInTime => .judgmentAccordingToAcceptedTermsBySpecialClerk
    | .refusedInTime => .proceedingContinuesWithOptionOfJudgmentForSpecifiedAmount
    | .unanswered =>
        if fifteenDayReplyPeriodExpired then .acceptanceWithQualificationsPresumed
        else .awaitReplyDeadline

def article218CourtMayRelieveDefault (plaintiffDefaulted judgmentOnAcquiescenceAlreadyRendered :
    Bool) : Bool :=
  plaintiffDefaulted && !judgmentOnAcquiescenceAlreadyRendered

def article219CourtMayEnterJudgmentAgainstAcquiescingDefendants
    (someButNotAllOfMultipleDefendantsAcquiesced noticeNotifiedToAllParties : Bool) : Bool :=
  someButNotAllOfMultipleDefendantsAcquiesced && noticeNotifiedToAllParties

def article219CourtMayContinueForUniformJudgment
    (someButNotAllOfMultipleDefendantsAcquiesced subjectMatterWarrantsOrAvoidsConflictingJudgments :
      Bool) : Bool :=
  someButNotAllOfMultipleDefendantsAcquiesced && subjectMatterWarrantsOrAvoidsConflictingJudgments

end QuebecLaw.CivilProcedure
