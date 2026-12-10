/-! Partial models for Code of Penal Procedure sections 236 through 265. -/
namespace QuebecLaw.PenalProcedure.RectificationAndReview

def immediatePaymentDefaultImprisonmentOrderRequired (judicialFindingDefendantWillAbscond
    immediatePaymentNotMade : Prop) : Prop :=
  judicialFindingDefendantWillAbscond ∧ immediatePaymentNotMade

/-- Section 237. The judgment imposing a fine or costs generally contains no
collection order. The separate statutory default order remains available. -/
def ordinaryFineJudgmentContentCompliant (containsRecoveryOrder : Prop) : Prop :=
  ¬ containsRecoveryOrder

def imprisonmentClockBegins (committedUnderWarrant : Prop) : Prop := committedUnderWarrant

def detentionClockInterrupted (releasedLawfully unlawfullyAtLarge : Prop) : Prop :=
  releasedLawfully ∨ unlawfullyAtLarge

inductive RectificationGround where
  | clericalOrCalculationError | makeSentenceOrOrderLawful | inadvertentlyOmittedRequiredMeasure
  | other
  deriving DecidableEq

/-- Shared forum categories for rectification, revocation and costs under the
corresponding provisions. The alternate district rule does not displace subject jurisdiction. -/
def ordinaryPostJudgmentForumAllowed (originalJudgeAvailableAndCompetent originalJudgeSelected
    alternateJudgeCompetent sameDistrict authorizedAlternateDistrict : Prop) : Prop :=
  (originalJudgeAvailableAndCompetent ∧ originalJudgeSelected) ∨
    (alternateJudgeCompetent ∧
      ((¬ originalJudgeAvailableAndCompetent ∧ sameDistrict) ∨ authorizedAlternateDistrict))

def partyRectificationAllowed (appealFiled properForum : Prop) : Prop :=
  ¬ appealFiled ∧ properForum

def appealCourtRectificationForumAllowed (judgeParticipatedOrRenderedDecision
    suchJudgeUnavailable anotherAppealCourtJudge : Prop) : Prop :=
  judgeParticipatedOrRenderedDecision ∨ (suchJudgeUnavailable ∧ anotherAppealCourtJudge)

def urgentRectificationStayMayBeOrderedWithoutPriorNotice (urgent : Prop) : Prop := urgent

inductive DefendantStayEndpoint where
  | scheduledPresentation | adjournedPresentation | decision
  deriving DecidableEq

def defendantRevocationStayEndpoint (extension : Option DefendantStayEndpoint) :
    DefendantStayEndpoint := extension.getD .scheduledPresentation

def prosecutorProgramRevocationMayBeRequested (coveredOffence completedFullyOrPartlyToSatisfaction
    priorEffortsConsidered : Prop) : Prop :=
  coveredOffence ∧ completedFullyOrPartlyToSatisfaction ∧ priorEffortsConsidered

def programRevocationMustBeGranted (judgeSatisfiedProgramMeetsNeeds
    judgeSatisfiedCompletionCompliant judgeSatisfiedInterestsOfJustice prosecutorConfirmed :
    Prop) : Prop :=
  judgeSatisfiedProgramMeetsNeeds ∧ judgeSatisfiedCompletionCompliant ∧
    judgeSatisfiedInterestsOfJustice ∧ prosecutorConfirmed

def prosecutorRevocationExecutorDutiesTriggered (executorInformedApplicationPresented : Prop) :
    Prop := executorInformedApplicationPresented

/-- Section 263 expressly says “without costs” on grant in the English text. -/
def grantedCostReductionCostFormExpressEnglish (granted noCosts : Prop) : Prop :=
  granted → noCosts

def civilProcedureReviewProvisionIncorporated (articleNumber : Nat) : Prop :=
  articleNumber = 82 ∨ (529 ≤ articleNumber ∧ articleNumber ≤ 535)


/-- Section 236. Enhanced penalty only for same-provision offence within two years after prior conviction. -/
def recidivismEnhancementEligible
    (lawProvidesGreaterPenalty sameProvision priorConvictionWithinTwoYearsBeforeOffence : Prop) : Prop :=
  lawProvidesGreaterPenalty ∧ sameProvision ∧ priorConvictionWithinTwoYearsBeforeOffence

/-- Section 237. Minimum thirty-day wait or waiver and generally no recovery order within judgment. Separate judicial default consequence on absconding finding. -/
def fineAndCostsOrdinarilyEnforceable
    (elapsedDays : Nat) (payerWaivedPeriod : Prop) : Prop :=
  30 ≤ elapsedDays ∨ payerWaivedPeriod

/-- Section 238. Written reasons for conviction and imprisonment except section 237. -/
def imprisonmentReasonsCompliant
    (imprisonmentImposed article237Exception writtenConvictionReasons writtenSentenceReasons : Prop) : Prop :=
  (imprisonmentImposed ∧ ¬ article237Exception) → writtenConvictionReasons ∧ writtenSentenceReasons

/-- Section 239. Custodial sentence executable immediately, but actual committal starts detention clock. -/
def imprisonmentSentenceExecutable
    (sentenceImposed : Prop) : Prop :=
  sentenceImposed

/-- Section 240. Detention interrupted during lawful or unlawful liberty and resumes when reimprisoned to finish term. -/
def detentionClockResumes
    (reimprisonedToCompleteSentence : Prop) : Prop :=
  reimprisonedToCompleteSentence

/-- Section 241. Consecutive terms may be ordered in two situations subject to sections 350 and 351. -/
def consecutiveSentencesMayBeOrdered
    (multipleTermsImposed newTermWhileAlreadyDetained sections350And351Permit : Prop) : Prop :=
  (multipleTermsImposed ∨ newTermWhileAlreadyDetained) ∧ sections350And351Permit

/-- Section 242. Intermittent imprisonment of at most ninety days with conditions recorded. -/
def intermittentSentenceMayBeOrdered
    (days : Nat) (timesAndConditionsInJudgmentAndWarrant : Prop) : Prop :=
  days ≤ 90 ∧ timesAndConditionsInJudgmentAndWarrant

/-- Section 243. Three permissible grounds and prohibition on unfavourable correction to section 165 judgment. -/
def rectificationAllowed
    (ground : RectificationGround) (section165Judgment adverseToDefendant : Prop) : Prop :=
  ground ≠ .other ∧ ¬ (section165Judgment ∧ adverseToDefendant)

/-- Section 244. Own-motion correction before execution starts. Party application and Court of Appeal rules modeled separately. -/
def ownMotionRectificationAllowed
    (judgeRenderedDecision executionStarted : Prop) : Prop :=
  judgeRenderedDecision ∧ ¬ executionStarted

/-- Section 245. Rectification application stays only upon separately requested judicial order. -/
def rectificationStayEffective
    (applicationForStay judgeOrdersStay : Prop) : Prop :=
  applicationForStay ∧ judgeOrdersStay

/-- Section 246. Ordinary advance notice except for defaulted defendant, with urgent stay exception separately modeled. -/
def rectificationNoticeCompliant
    (defendantConvictedByDefault priorNoticeServedOnAdverseParty : Prop) : Prop :=
  defendantConvictedByDefault ∨ priorNoticeServedOnAdverseParty

/-- Section 247. On service, halt enforcement and immediately return enforcement order to registry. -/
def rectificationStayExecutorDutiesTriggered
    (duplicateDecisionGrantingStayServed : Prop) : Prop :=
  duplicateDecisionGrantingStayServed

/-- Section 248. Appeal time starts on rectification date. -/
def rectifiedAppealClockStarts
    (rectificationDate : Nat) (appealClockStart : Nat) : Prop :=
  appealClockStart = rectificationDate

/-- Section 249. Discretion to dismiss with or without regulated costs. -/
def dismissedRectificationMayCarryCosts
    (rectificationDismissed : Prop) : Prop :=
  rectificationDismissed

/-- Section 250. Application by defaulted defendant unable to defend for serious reason, before specified judge and district. -/
def defendantMaySeekRevocation
    (convictedByDefault seriousReasonPreventedDefence properForum : Prop) : Prop :=
  convictedByDefault ∧ seriousReasonPreventedDefence ∧ properForum

/-- Section 251. Written application and grounds with limited oral option at same hearing. -/
def defendantRevocationFormCompliant
    (writtenGroundsAndMeritsContest appearedAfterJudgmentAtHearing judgeAndProsecutorStillInCourtroom : Prop) : Prop :=
  writtenGroundsAndMeritsContest ∨ (appearedAfterJudgmentAtHearing ∧ judgeAndProsecutorStillInCourtroom)

/-- Section 252. File within fifteen days of knowledge unless judge relieves proven impossibility on written request. -/
def writtenRevocationTimelyOrRelieved
    (daysAfterKnowledge : Nat) (writtenRequestForRelief impossibilityProven judgeGrantedRelief : Prop) : Prop :=
  daysAfterKnowledge ≤ 15 ∨ (writtenRequestForRelief ∧ impossibilityProven ∧ judgeGrantedRelief)

/-- Section 253. Grant on serious grounds and reason to contest merits, restoring pretrial position and allowing new or adjourned trial. -/
def defendantRevocationMustBeGranted
    (judgeSatisfiedSeriousGrounds judgeSatisfiedGroundToContestMerits : Prop) : Prop :=
  judgeSatisfiedSeriousGrounds ∧ judgeSatisfiedGroundToContestMerits

/-- Section 254. Dismissal with or without prescribed costs. Grant without costs or determination later. -/
def revocationCostsCompliant
    (granted noCosts costsArePrescribed costsDeferredUntilProsecutionJudgment : Prop) : Prop :=
  (granted → noCosts ∨ costsDeferredUntilProsecutionJudgment) ∧ (¬ granted → noCosts ∨ costsArePrescribed)

/-- Section 255. Judicial stay on defendant request with prosecutor notice, presence or urgency. Separate endpoint predicate. -/
def defendantRevocationStayCompliant
    (defendantApplied judgeOrdered prosecutorPresent prosecutorNotified urgent : Prop) : Prop :=
  defendantApplied ∧ judgeOrdered ∧ (prosecutorPresent ∨ prosecutorNotified ∨ urgent)

/-- Section 256. On duplicate grant served, stay execution and return execution order without delay. -/
def revocationExecutorDutiesTriggered
    (servedDuplicateOfGrantingRevocationOrStay : Prop) : Prop :=
  servedDuplicateOfGrantingRevocationOrStay

/-- Section 257. Mandatory prosecutor application on administrative-error default conviction absent appeal. Separate adjustment-program path. -/
def prosecutorMustSeekAdministrativeErrorRevocation
    (discoveredDefaultConvictionCausedByAdministrativeError appealFiled : Prop) : Prop :=
  discoveredDefaultConvictionCausedByAdministrativeError ∧ ¬ appealFiled

/-- Section 258. Oral prosecutor request with possible judicial notice and adjournment. -/
def prosecutorRevocationFormCompliant
    (madeOrally orderedNoticeAndAdjournment noticeServedAndAdjournmentDateSpecified : Prop) : Prop :=
  madeOrally ∧ (orderedNoticeAndAdjournment → noticeServedAndAdjournmentDateSpecified)

/-- Section 259. Grant when reasons justify new trial. Separate adjustment-program merits conditions and prosecutor confirmation. -/
def prosecutorOrdinaryRevocationMustBeGranted
    (judgeSatisfiedGroundsJustifyNewTrial : Prop) : Prop :=
  judgeSatisfiedGroundsJustifyNewTrial

/-- Section 260. Automatic stay in prosecutor division and immediate obligation on executor once informed. -/
def prosecutorRevocationAutomaticallyStays
    (qualifiedProsecutorRevocationApplicationPresented : Prop) : Prop :=
  qualifiedProsecutorRevocationApplicationPresented

/-- Section 261. Defaulted defendant may seek regulated minimum costs even if accepting guilt. -/
def defaultDefendantMaySeekMinimumCosts
    (convictedByDefault : Prop) : Prop :=
  convictedByDefault

/-- Section 262. Written request to proper judge and district. -/
def costReductionApplicationCompliant
    (written properForum : Prop) : Prop :=
  written ∧ properForum

/-- Section 263. Grant when inability to know of service occurred without negligence. Dismissal can carry regulated costs, and English expressly says grant without costs. -/
def costReductionMustBeGranted
    (judgeSatisfiedCouldNotKnowOfService withoutNegligence : Prop) : Prop :=
  judgeSatisfiedCouldNotKnowOfService ∧ withoutNegligence

/-- Section 264. Incorporates time, stay and executor duties into reduction with adaptations. -/
def incorporatedReductionRule
    (articleNumber : Nat) : Prop :=
  articleNumber = 252 ∨ articleNumber = 255 ∨ articleNumber = 256

/-- Section 265. Incorporates Civil Procedure arts. 82 and 529–535 and bars remedies if appeal is or was available. Costs depend on outcome. -/
def extraordinaryRemedyNotBarredByAppeal
    (availableAppealAsOfRightOrByLeave wasAvailableAppealAsOfRightOrByLeave : Prop) : Prop :=
  ¬ availableAppealAsOfRightOrByLeave ∧ ¬ wasAvailableAppealAsOfRightOrByLeave

/-- Section 265. The costs rule applies on either judicial review or habeas corpus. -/
def reviewOrHabeasCorpusCostsCompliant (granted noCosts costsFixedByRegulation
    costsDeferredUntilJudgmentOnProsecution : Prop) : Prop :=
  (granted → noCosts ∨ costsDeferredUntilJudgmentOnProsecution) ∧
    (¬ granted → noCosts ∨ costsFixedByRegulation)

end QuebecLaw.PenalProcedure.RectificationAndReview
