namespace QuebecLaw.PenalProcedure.ImplementationAndTransition

/-- Article 373 sets 17 substitutions. Repeated targets identify distinct textual locations. -/
def temporarySubstitutionTargets (onOrBeforeOctober31_1993 : Bool) : List Nat :=
  if onOrBeforeOctober31_1993 then
    [64, 71, 72, 76, 76, 77, 150, 174, 174, 181, 182, 184, 184, 186, 198, 198, 220]
  else []

/-- Article 375 applies to instruments from the designated predecessors. -/
def predecessorInstrumentContinues (eligible consistent replaced repealed : Bool) : Bool :=
  eligible && consistent && !replaced && !repealed

def inconsistentMunicipalProvisionVoid (listedInstrument conflictsWithInForceCode : Bool) : Bool :=
  listedInstrument && conflictsWithInForceCode

def summonsRuleContinues (eligible replaced repealed afterOctober31_1993 : Bool) : Bool :=
  eligible && !replaced && !repealed && !afterOctober31_1993

/-- Article 377 deems qualifying acts and decisions to have been taken under the Code. -/
def deemedUnderCode (designatedPredecessor stillUseful : Bool) : Bool :=
  designatedPredecessor && stillUseful

inductive Continuation
  | code | consistentEnablingProvision | furtherAuthorityRequired
  deriving DecidableEq

/-- Article 378. The exceptional fallback is limited to the earlier implementation. -/
def startedActContinuation (qualifies1990 qualifies1993 specialLaw codePossible
    enablingProvisionConsistent : Bool) : Continuation :=
  if specialLaw then .furtherAuthorityRequired
  else if qualifies1990 && !codePossible && enablingProvisionConsistent then
    .consistentEnablingProvision
  else if (qualifies1990 && codePossible) || qualifies1993 then .code
  else .furtherAuthorityRequired

def historicPleadingValid (qualifies1990 qualifies1993 objectAchieved : Bool) : Bool :=
  (qualifies1990 || qualifies1993) && !objectAchieved

def witnessWarrantRenewalAvailable (summaryConvictionsWarrant onOrBeforeOctober1_1991 : Bool) :
    Bool :=
  summaryConvictionsWarrant && onOrBeforeOctober1_1991

/-- Article 381 preserves eligible warrants and generally requires Code compliance. -/
def searchWarrantPreserved (issuedUnderSpecialLawOrSummaryConvictionsAct : Bool) : Bool :=
  issuedUnderSpecialLawOrSummaryConvictionsAct

def searchGovernedByCode (warrantPreserved speciallyProvidedByLaw : Bool) : Bool :=
  warrantPreserved && !speciallyProvidedByLaw

def imprisonmentWarrantRenewalAvailable (eligible issuedBeforeOctober1_1986
    onOrBeforeOctober1_1991 : Bool) : Bool :=
  eligible && (!issuedBeforeOctober1_1986 || onOrBeforeOctober1_1991)

def firstInstanceContinuesUnderCode (pendingFirstInstance specialLaw : Bool) : Bool :=
  pendingFirstInstance && !specialLaw

def priorJudgmentReviewRulesApply (renderedBeforeOctober1_1990 : Bool) : Bool :=
  renderedBeforeOctober1_1990

def appealContinuesUnderCode (appealPending specialLaw : Bool) : Bool :=
  appealPending && !specialLaw

def executionContinuesUnderCode (begunUnderSummaryConvictionsAct : Bool) : Bool :=
  begunUnderSummaryConvictionsAct

def directorMayOfferCompensatoryWork (imprisonmentUnderSection56_1 availableWork : Bool) : Bool :=
  imprisonmentUnderSection56_1 && availableWork

def prisonSentenceContinues (imposedUnderDesignatedPredecessor : Bool) : Bool :=
  imposedUnderDesignatedPredecessor

def formerProsecutorMayContinue (authorityChangedUnder1992Act alreadyBegun finalJudgment : Bool) :
    Bool :=
  authorityChangedUnder1992Act && alreadyBegun && !finalJudgment

/-- Article 387 requires a fresh authorization in the specified class of prosecution. -/
def authorizationApplicationRequired (proceedingUnderArticles9And10 : Bool) : Bool :=
  proceedingUnderArticles9And10

inductive PrescriptionRule
  | earlier | codeOrImplementationAct | alreadyInstituted
  deriving DecidableEq

def prescriptionForEarlierOffence (alreadyInstituted expiresInProtectedWindow : Bool) :
    PrescriptionRule :=
  if expiresInProtectedWindow then .earlier
  else if alreadyInstituted then .alreadyInstituted
  else .codeOrImplementationAct

inductive CustodyDisposition
  | retain | transferToClerk | otherLawOrDisposal
  deriving DecidableEq

def historicalSeizureCustody (heldBeforeNovember1_1993 disposed submittedInEvidence specialLaw :
    Bool) : CustodyDisposition :=
  if !heldBeforeNovember1_1993 || disposed || (submittedInEvidence && specialLaw) then
    .otherLawOrDisposal
  else if submittedInEvidence then .transferToClerk
  else .retain

def earlierWrittenProceedingValid (listedKind issuedBeforeNovember1_1993 : Bool) : Bool :=
  listedKind && issuedBeforeNovember1_1993

def statementRequiredBeforeBeginning (prosecutionAlreadyBegunAtTransition : Bool) : Bool :=
  !prosecutionAlreadyBegunAtTransition

def summonsEquivalentOnFirstAppearance (qualifyingWrittenProceeding onFirstAppearanceDate
    minimumOnly writtenProceedingIndicatesSentence : Bool) : Bool :=
  qualifyingWrittenProceeding && onFirstAppearanceDate && minimumOnly &&
    writtenProceedingIndicatesSentence

def pleaRequiredOnSummons (appeared applicableException : Bool) : Bool :=
  appeared && !applicableException

def judgeMayPermitImmediateStatement (atAppearance requestedSentenceOmitted aboveMinimum : Bool) :
    Bool :=
  atAppearance && (requestedSentenceOmitted || aboveMinimum)

def supplementCanMakeEquivalent (atAppearance immediatelyServed filed includesRequiredInformation :
    Bool) : Bool :=
  atAppearance && immediatelyServed && filed && includesRequiredInformation

def pleaPeriodDays : Nat := 30

inductive AppearancePlea
  | guilty | notGuilty | deferred
  deriving DecidableEq

inductive AppearanceDisposition
  | convictionAndLawfulSentence | scheduleTrial | allowTimeToPlead
  deriving DecidableEq

def appearanceDisposition : AppearancePlea → AppearanceDisposition
  | .guilty => .convictionAndLawfulSentence
  | .notGuilty => .scheduleTrial
  | .deferred => .allowTimeToPlead

def pendingHearingMayContinueWithOriginalDocument (eligibleHearingPending begunBeforeNovember1_1993 :
    Bool) : Bool :=
  eligibleHearingPending && begunBeforeNovember1_1993

def judgmentNeedsNewStatementUnderTransition : Bool := false

def mayOrderDispositionAtJudgment (renderingJudgment qualifyingPreNovember1993Seizure : Bool) : Bool :=
  renderingJudgment && qualifyingPreNovember1993Seizure

def noCostAdjournmentRequired (application noticeNeededBeforeJudgment noticeDueWithinWindow
    designatedProvision qualifyingOrder : Bool) : Bool :=
  application && noticeNeededBeforeJudgment && noticeDueWithinWindow &&
    designatedProvision && qualifyingOrder

def article230TransitionAllowsApplication (judgmentAlreadyRenderedOnNovember1_1993 : Bool) : Bool :=
  !judgmentAlreadyRenderedOnNovember1_1993

/-- Article 400 does not exclude judgments rendered before the transition date. -/
def costReductionTransitionAllowsEarlierJudgment : Bool := true

def article326WarrantValidityYears (issuedInDesignatedYear : Bool) : Option Nat :=
  if issuedInDesignatedYear then some 2 else none

def qualifyingImprisonmentCancelled (article348SentenceApplies onOrAfterNovember1_1993 : Bool) :
    Bool :=
  article348SentenceApplies && onOrAfterNovember1_1993

end QuebecLaw.PenalProcedure.ImplementationAndTransition
