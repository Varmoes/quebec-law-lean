namespace QuebecLaw.AdministrativeLabourTribunal.DecisionsAndMembership

/-- Section 39: parties offering witnesses and documents must follow the applicable rules. -/
def compliantPresentationOfEvidence (followsEvidenceAndProcedureRules : Prop) : Prop :=
  followsEvidenceAndProcedureRules

inductive WitnessIndemnityPayer where
  | proposingParty | tribunal
  deriving DecidableEq

/-- Section 40: outside the OHS division the salary exception preserves expense reimbursement. -/
def witnessExpensesReimbursable (summoned outsideOhsDivision : Prop) : Prop :=
  summoned ∧ outsideOhsDivision

def witnessIndemnityPayer
    (summoned ohsDivision receivingSalary tribunalInitiative : Bool) :
    Option WitnessIndemnityPayer :=
  if summoned && !ohsDivision && !receivingSalary then
    some (if tribunalInitiative then .tribunal else .proposingParty)
  else none

/-- Section 41: case-linked visit, designated qualified expert, and facilitation duty. -/
def mayVisitPremises (memberSeizedOfMatter : Prop) : Prop := memberSeizedOfMatter

def mayOrderExpertAppraisal (memberSeizedOfMatter qualified designated : Prop) : Prop :=
  memberSeizedOfMatter ∧ qualified ∧ designated

def mustFacilitatePremisesAccess
    (visitRequested owner lessee occupant : Prop) : Prop :=
  visitRequested ∧ (owner ∨ lessee ∨ occupant)

structure ContinuationFacts where
  cannotAct : Prop
  ceasedOffice : Prop
  removedFromHeardUndecidedMatter : Prop
  successorDesignatedByPresident : Prop
  partiesConsent : Prop

/-- Section 42: successor is designated and receives consent, while a panel continues by its remaining members. -/
def successorMayContinue (facts : ContinuationFacts) : Prop :=
  (facts.cannotAct ∨ facts.ceasedOffice ∨ facts.removedFromHeardUndecidedMatter) ∧
    facts.successorDesignatedByPresident ∧ facts.partiesConsent

def remainingMembersContinue (multiMemberHearing memberUnavailable : Prop) : Prop :=
  multiMemberHearing ∧ memberUnavailable

def mayUsePriorTestimonialRecord (authorizedToContinue consent recognizedRecord : Prop) : Prop :=
  authorizedToContinue ∧ consent ∧ recognizedRecord

def mayRecallWitnessOrRequireEvidence (authorizedToContinue recordInsufficient : Prop) : Prop :=
  authorizedToContinue ∧ recordInsufficient

/-- Section 43: a lacuna may be remedied by compatible procedure. -/
def mayFillProceduralGap (noApplicableProvision compatibleWithAct compatibleWithRules : Prop) : Prop :=
  noApplicableProvision ∧ compatibleWithAct ∧ compatibleWithRules

/-- Section 44: the hearing member decides, or the panel decides by majority. -/
def hearingMemberDecides (heardAlone : Prop) : Prop := heardAlone

def panelMajority (members votes : Nat) : Prop :=
  1 < members ∧ votes ≤ members ∧ members < 2 * votes

def mustReferTiedIssue (continuedByTwoUnder42 opinionsEquallyDivided : Prop) : Prop :=
  continuedByTwoUnder42 ∧ opinionsEquallyDivided

/-- Section 45: the OHS filing clock is additional to the ordinary advisement clock. -/
def compliantDefaultDecisionTiming (ohsDivision : Prop) (monthsFromAdvisement monthsFromFiling : Nat) :
    Prop :=
  monthsFromAdvisement ≤ 3 ∧ (ohsDivision → monthsFromFiling ≤ 9)

def mayExtendDecisionDeadline
    (statutoryDecisionDeadline circumstancesAndInterestsConsidered : Prop) : Prop :=
  statutoryDecisionDeadline ∧ circumstancesAndInterestsConsidered

/-- Section 46: delay alone leaves authority and validity intact. -/
def delayAloneRemovesAuthorityOrInvalidates : Prop := False

def presidentMayRemoveMemberForDelay
    (missedApplicableDeadline ownInitiative partyRequest consideredCircumstancesAndInterests : Prop) :
    Prop :=
  missedApplicableDeadline ∧ (ownInitiative ∨ partyRequest) ∧ consideredCircumstancesAndInterests

structure DecisionNotice where
  clearAndConcise : Prop
  terminatesMatterForPerson : Prop
  writtenReasonedSigned : Prop
  interestedPersonsOrPartiesNotified : Prop
  ohsDivision : Prop
  cnesstNotified : Prop

/-- Section 47: terminating decisions have additional form and notice requirements. -/
def compliantCommunication (facts : DecisionNotice) : Prop :=
  facts.clearAndConcise ∧
    (facts.terminatesMatterForPerson →
      facts.writtenReasonedSigned ∧ facts.interestedPersonsOrPartiesNotified ∧
        (facts.ohsDivision → facts.cnesstNotified))

/-- Section 48: correction on the record by the original decision-maker or a qualified successor. -/
def mayCorrectClericalError
    (clericalError originalDecisionMaker originalUnavailable designatedMatchingRole : Prop) : Prop :=
  clericalError ∧ (originalDecisionMaker ∨ (originalUnavailable ∧ designatedMatchingRole))

inductive ReviewGround where
  | materialNewFact | sufficientReasonForInabilityToParticipate | invalidatingDefect
  deriving DecidableEq

/-- Section 49: grounds are classified, including materiality or sufficiency as applicable. -/
def mayReviewOrRevoke (application : Prop) (ground : ReviewGround)
    (originalMember : Prop) : Prop :=
  application ∧ (ground = .invalidatingDefect → ¬originalMember)

/-- Section 50: filing, required contents, notice, response clock and oral hearing exceptions. -/
def compliantReviewMotion
    (filedWithTribunal withinReasonableTime decisionSpecified groundsStated requiredInformation : Prop) :
    Prop :=
  filedWithTribunal ∧ withinReasonableTime ∧ decisionSpecified ∧ groundsStated ∧ requiredInformation

def reviewMotionCopyRequired (section17Exception : Prop) : Prop := ¬section17Exception

inductive ReviewResponseDeadline where
  | daysFromReceipt (days : Nat)
  | presidentSpecified
  deriving DecidableEq

def reviewResponseDeadline (underLabourCodeChapterV1 : Bool) : ReviewResponseDeadline :=
  if underLabourCodeChapterV1 then .presidentSpecified else .daysFromReceipt 30

def reviewProceedsOnRecord (partyRequestsHearing tribunalFindsAppropriate : Prop) : Prop :=
  ¬(partyRequestsHearing ∨ tribunalFindsAppropriate)

/-- Section 51: immediate compliance duty and enforcement after receipt or other notice. -/
def appealAvailableUnderSection51 : Prop := False

def immediateComplianceRequired (personConcerned : Prop) : Prop := personConcerned

def decisionEnforceable (partiesReceivedCopies otherwiseAdvised satisfiesDecisionTerms : Prop) :
    Prop :=
  (partiesReceivedCopies ∨ otherwiseAdvised) ∧ satisfiesDecisionTerms

def forcedExecutionCommenced (filedInSuperiorCourtAtOriginDistrict ccpRulesFollowed : Prop) : Prop :=
  filedInSuperiorCourtAtOriginDistrict ∧ ccpRulesFollowed

def specialContemptRuleApplies
    (ohsMatter orderToDoOrRefrain designated contravened refused knowinglyContravened : Prop) :
    Prop :=
  ¬ohsMatter ∧ orderToDoOrRefrain ∧
    ((designated ∧ (contravened ∨ refused)) ∨ (¬designated ∧ knowinglyContravened))

def withinSpecialContemptPenaltyCaps (fineDollars imprisonmentMonths : Nat) : Prop :=
  fineDollars ≤ 50000 ∧ imprisonmentMonths ≤ 12

def mayReimposeContemptPenalty (ruleApplies stillNoncompliant : Prop) : Prop :=
  ruleApplies ∧ stillNoncompliant

/-- Section 52: knowledge and the minimum relevant experience. -/
def meetsStatutoryMemberQualifications (knowsApplicableLegislation : Prop) (relevantYears : Nat) :
    Prop :=
  knowsApplicableLegislation ∧ 10 ≤ relevantYears

structure RecruitmentRegulation where
  publicityAndContents : Prop
  applicationProcedure : Prop
  selectionCommitteesAndMandate : Prop
  committeeCompositionAndAppointments : Prop
  selectionCriteria : Prop
  informationAndConsultations : Prop

/-- Section 53: appointments draw from qualified persons under the prescribed procedure. -/
def maySelectMember (declaredQualifiedByPrescribedProcedure : Prop) : Prop :=
  declaredQualifiedByPrescribedProcedure

def requiredRecruitmentRegulationContents (rules : RecruitmentRegulation) : Prop :=
  rules.publicityAndContents ∧ rules.applicationProcedure ∧ rules.selectionCommitteesAndMandate ∧
    rules.committeeCompositionAndAppointments ∧ rules.selectionCriteria ∧ rules.informationAndConsultations

/-- Section 54: qualified persons are entered in the executive council department's register. -/
def mustRecordQualifiedPerson (declaredQualified : Prop) : Prop := declaredQualified

/-- Section 55: regulatory duration displaces the ordinary 18-month qualification. -/
def qualificationValidityMonths (regulatoryMonths : Option Nat) : Nat :=
  regulatoryMonths.getD 18

/-- Section 56: payment and expense reimbursement are subject to separate government conditions. -/
def committeeRemunerationAllowed (governmentCaseConditionsAndExtent : Prop) : Prop :=
  governmentCaseConditionsAndExtent

def committeeExpensesReimbursable
    (incurredInExerciseOfFunctions governmentConditionsAndExtent : Prop) : Prop :=
  incurredInExerciseOfFunctions ∧ governmentConditionsAndExtent

/-- Sections 57 and 58: fixed shorter term requires an instrument and a classified justification. -/
def permittedTermLength (months : Nat)
    (fixedInInstrument requestedForSeriousReasons requiredByRecordedSpecialCircumstances : Prop) :
    Prop :=
  months = 60 ∨
    (0 < months ∧ months < 60 ∧ fixedInInstrument ∧
      (requestedForSeriousReasons ∨ requiredByRecordedSpecialCircumstances))

def appointmentTermAllowed := permittedTermLength

/-- Section 58: two independent three-month notice exceptions. -/
def renewalBlocked
    (authorizedContraryNotice memberRequestAndNoticeToMinister : Prop)
    (monthsBeforeGovernmentNotice monthsBeforeMemberNotice : Nat) : Prop :=
  (authorizedContraryNotice ∧ 3 ≤ monthsBeforeGovernmentNotice) ∨
    (memberRequestAndNoticeToMinister ∧ 3 ≤ monthsBeforeMemberNotice)

def renewalTermAllowed
    (section59Procedure noEffectiveContraryNotice : Prop) (months : Nat)
    (fixedInRenewal requestedForSeriousReasons requiredByRecordedSpecialCircumstances : Prop) :
    Prop :=
  section59Procedure ∧ noEffectiveContraryNotice ∧
    permittedTermLength months fixedInRenewal requestedForSeriousReasons
      requiredByRecordedSpecialCircumstances

end QuebecLaw.AdministrativeLabourTribunal.DecisionsAndMembership
