namespace QuebecLaw.Obligations

inductive Article2209ThirdPersonParticipation where
  | associationConcerningPartnersShare
  | admissionAsPartnershipMember
  deriving Repr, DecidableEq

def Article2209ThirdPersonParticipation.permitted
    (participation : Article2209ThirdPersonParticipation) (otherPartnersConsented : Bool) :
    Bool :=
  match participation with
  | .associationConcerningPartnersShare => true
  | .admissionAsPartnershipMember => otherPartnersConsented

structure Article2209ExclusionFacts where
  outsiderAcquiredPartnerShareForValue : Bool
  elapsedDaysSinceAcquisitionBecameKnown : Nat
  actionWithinOneYearOfAcquisition : Bool
  reimbursesPriceAndExpensesPaid : Bool
  deriving Repr

/-- The two periods are assessed separately for the partner seeking exclusion. -/
def Article2209ExclusionFacts.partnerMayExcludeAcquirer (facts : Article2209ExclusionFacts) :
    Bool :=
  facts.outsiderAcquiredPartnerShareForValue &&
    decide (facts.elapsedDaysSinceAcquisitionBecameKnown ≤ 60) &&
    facts.actionWithinOneYearOfAcquisition && facts.reimbursesPriceAndExpensesPaid

theorem Article2209ExclusionFacts.partnerMayExcludeAcquirer_iff
    (facts : Article2209ExclusionFacts) :
    facts.partnerMayExcludeAcquirer = true ↔
      facts.outsiderAcquiredPartnerShareForValue = true ∧
        facts.elapsedDaysSinceAcquisitionBecameKnown ≤ 60 ∧
        facts.actionWithinOneYearOfAcquisition = true ∧
        facts.reimbursesPriceAndExpensesPaid = true := by
  simp [partnerMayExcludeAcquirer, and_assoc]

def article2209RequiredReimbursement (acquisitionPrice paidExpenses : Nat) : Nat :=
  acquisitionPrice + paidExpenses

inductive Article2210ShareValuer where
  | agreedValue
  | expertDesignatedByParties
  | expertDesignatedByCourt
  deriving Repr, DecidableEq

/-- Applies to transfers to a partner or partnership and to redemptions by the partnership. -/
def article2210ShareValuationRoute (partiesAgreedOnValue partiesDesignatedExpert : Bool) :
    Article2210ShareValuer :=
  if partiesAgreedOnValue then .agreedValue
  else if partiesDesignatedExpert then .expertDesignatedByParties
  else .expertDesignatedByCourt

inductive Article2211ShareType where
  | assets
  | profits
  deriving Repr, DecidableEq

def Article2211ShareType.mayBeHypothecated (share : Article2211ShareType)
    (otherPartnersConsented contractProvidesForHypothec : Bool) : Bool :=
  match share with
  | .assets => otherPartnersConsented || contractProvidesForHypothec
  | .profits => true

/-- Partners may agree on their respective management powers under art. 2212. -/
def article2212MayAgreeOnRespectiveManagementPowers : Bool := true

inductive Article2213ManagerCandidate where
  | onePartner
  | severalPartners
  | thirdPerson
  deriving Repr, DecidableEq

def Article2213ManagerCandidate.mayBeAppointed (_candidate : Article2213ManagerCandidate) :
    Bool :=
  true

/-- Objection by other partners does not itself bar an act within a manager's powers. -/
def article2213ManagerMayAct (withinManagementPowers actedFraudulently : Bool) : Bool :=
  withinManagementPowers && !actedFraudulently

inductive Article2213RevocationRule where
  | seriousReasonRequired
  | ordinaryMandateRules
  | outsideOngoingPartnershipRule
  deriving Repr, DecidableEq

def article2213RevocationRule (partnershipContinuing powersConferredAfterPartnershipContract : Bool) :
    Article2213RevocationRule :=
  if powersConferredAfterPartnershipContract then .ordinaryMandateRules
  else if partnershipContinuing then .seriousReasonRequired
  else .outsideOngoingPartnershipRule

inductive Article2214MultipleManagerRule where
  | eachMayActSeparately
  | jointActionRequired
  | outsideUndividedManagementRule
  deriving Repr, DecidableEq

/-- The joint-action clause still applies if other managers cannot join. -/
def article2214MultipleManagerRule (managementDivided agreementRequiresJointAction : Bool) :
    Article2214MultipleManagerRule :=
  if managementDivided then .outsideUndividedManagementRule
  else if agreementRequiresJointAction then .jointActionRequired
  else .eachMayActSeparately

def article2215PartnersPresumedToHaveManagementPowers (managementModeStipulated : Bool) :
    Bool :=
  !managementModeStipulated

inductive Article2215CommonActEffect where
  | bindsOtherPartnersUnderDefaultRule
  | priorObjectionRequiresAssessment
  | outsideDefaultCommonActRule
  deriving Repr, DecidableEq

def article2215CommonActEffect (managementModeStipulated actConcernsCommonActivities
    objectionBeforeAct : Bool) : Article2215CommonActEffect :=
  if !managementModeStipulated && actConcernsCommonActivities then
    if objectionBeforeAct then .priorObjectionRequiresAssessment else .bindsOtherPartnersUnderDefaultRule
  else .outsideDefaultCommonActRule

def article2215MayRequirePreservationExpense (necessaryToPreserveCommonProperty : Bool) :
    Bool :=
  necessaryToPreserveCommonProperty

/-- Advantage to the partnership is immaterial to the need for consent. -/
def article2215MayChangeConditionOfCommonProperty (otherPartnersConsented : Bool) :
    Bool :=
  otherPartnersConsented

inductive Article2216DecisionKind where
  | ordinary
  | amendsPartnershipContract
  deriving Repr, DecidableEq

inductive Article2216VotingRule where
  | majorityOfPartnersVotesWithoutWeightingByValue
  | unanimity
  deriving Repr, DecidableEq

/-- Assumes no applicable contrary voting stipulation. The participation right is mandatory. -/
def article2216DefaultVotingRule (kind : Article2216DecisionKind) : Article2216VotingRule :=
  match kind with
  | .ordinary => .majorityOfPartnersVotesWithoutWeightingByValue
  | .amendsPartnershipContract => .unanimity

def article2216PartnerMayParticipateDespiteContraryClause : Bool := true

/-- This restriction does not decide the rights of a third person in good faith. -/
def article2217BarsPartnerFromDisposingCommonProperty (partnerHasManagementPowers : Bool) :
    Bool :=
  !partnerHasManagementPowers

/-- Each partner keeps the right to information and to consult the books and records. -/
def article2218PartnerKeepsInformationAndInspectionRight : Bool := true

def article2218ExerciseComplies (undulyHindersOperations preventsOtherPartnersExercise : Bool) :
    Bool :=
  !undulyHindersOperations && !preventsOtherPartnersExercise

end QuebecLaw.Obligations
