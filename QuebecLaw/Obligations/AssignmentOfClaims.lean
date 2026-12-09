import Std.Time

namespace QuebecLaw.Obligations

/-- The recipient is the debtor for article 1641 and the surety for article 1645. -/
inductive AssignmentOpposabilityFormality where
  | recipientAcquiesced
  | recipientReceivedCopyOrPertinentExtract
  | recipientReceivedOtherEvidenceOpposableToAssignor
  | noticePublished (recipientCannotBeFoundInQuebec conformsToCivilProcedure : Bool)
  | noneEstablished
  deriving Repr, DecidableEq

def AssignmentOpposabilityFormality.meetsArticle1641
    (formality : AssignmentOpposabilityFormality) : Bool :=
  match formality with
  | .recipientAcquiesced | .recipientReceivedCopyOrPertinentExtract |
    .recipientReceivedOtherEvidenceOpposableToAssignor => true
  | .noticePublished missing conforms => missing && conforms
  | .noneEstablished => false

/-- Checks registration and the applicable formality for the particular debtor. -/
def article1642UniversalityOpposable (registeredInRegisterOfPersonalAndMovableRealRights : Bool)
    (formalityAsToDebtor : AssignmentOpposabilityFormality) : Bool :=
  registeredInRegisterOfPersonalAndMovableRealRights && formalityAsToDebtor.meetsArticle1641

inductive Article1643Payer where
  | debtor
  | surety
  | other
  deriving Repr, DecidableEq

inductive Article1643Defense where
  | paymentToAssignor (beforeOpposableToDebtor : Bool)
  | otherExtinctionOfObligation (beforeOpposableToDebtor : Bool)
  | paymentToApparentCreditor (payer : Article1643Payer) (inGoodFaith : Bool)
  deriving Repr, DecidableEq

/-- The apparent-creditor branch is independent of the assignment's opposability. -/
def Article1643Defense.availableAgainstAssignee (defense : Article1643Defense) : Bool :=
  match defense with
  | .paymentToAssignor before | .otherExtinctionOfObligation before => before
  | .paymentToApparentCreditor .debtor goodFaith |
    .paymentToApparentCreditor .surety goodFaith => goodFaith
  | .paymentToApparentCreditor .other _ => false

def article1644BarsLegalCosts (qualifyingAssignmentEvidenceHandedOverAtService
    debtorPaidWithinTimeToAnswer debtorAlreadyInDefault : Bool) : Bool :=
  qualifyingAssignmentEvidenceHandedOverAtService && debtorPaidWithinTimeToAnswer &&
    !debtorAlreadyInDefault

theorem article1644_barsLegalCosts_iff (evidence paid defaulted : Bool) :
    article1644BarsLegalCosts evidence paid defaulted = true ↔
      evidence = true ∧ paid = true ∧ defaulted = false := by
  simp [article1644BarsLegalCosts, and_assoc]

/-- Formality as to the surety is assessed independently of formality as to the debtor. -/
def article1645OpposableToSurety
    (formalityAsToSurety : AssignmentOpposabilityFormality) : Bool :=
  formalityAsToSurety.meetsArticle1641

inductive Article1646Claimant where
  | assigneeWithWarrantyOfPayment (opposableToDebtorOn : Std.Time.PlainDate)
  | assigneeWithoutWarrantyOfPayment
  | assignorAsToRemainder
  deriving Repr, DecidableEq

inductive Article1646Ranking where
  | firstHasPriority
  | secondHasPriority
  | proportionalToValueOfClaims
  | samePriorityDateNeedsAssessment
  deriving Repr, DecidableEq

/-- Compares two claimants to the same claim without allocating the proceeds. -/
def article1646Ranking (first second : Article1646Claimant) : Article1646Ranking :=
  match first, second with
  | .assigneeWithWarrantyOfPayment firstDate, .assigneeWithWarrantyOfPayment secondDate =>
    let firstDay := firstDate.toDaysSinceUNIXEpoch.val
    let secondDay := secondDate.toDaysSinceUNIXEpoch.val
    if firstDay < secondDay then .firstHasPriority
    else if secondDay < firstDay then .secondHasPriority
    else .samePriorityDateNeedsAssessment
  | .assigneeWithWarrantyOfPayment _, _ => .firstHasPriority
  | _, .assigneeWithWarrantyOfPayment _ => .secondHasPriority
  | _, _ => .proportionalToValueOfClaims

/-- Article 1647 permits assignment by delivery to another bearer of the instrument. -/
def article1647AssignmentByDelivery (claimAttestedByBearerInstrumentIssuedByDebtor
    deliveredInstrumentToAnotherBearer : Bool) : Bool :=
  claimAttestedByBearerInstrumentIssuedByDebtor && deliveredInstrumentToAnotherBearer

/-- The payment rule is subject to the permitted defenses under article 1648. -/
def article1648GeneralPaymentDuty (debtorIssuedBearerInstrument bearerHandsOverInstrument
    debtorNotifiedOfJudgmentWithholdingPayment : Bool) : Bool :=
  debtorIssuedBearerInstrument && bearerHandsOverInstrument &&
    !debtorNotifiedOfJudgmentWithholdingPayment

inductive Article1648Defense where
  | nullityOrDefectOfInstrument
  | expressStipulationInInstrument
  | personalToBearer
  | other
  deriving Repr, DecidableEq

def Article1648Defense.maySetUpAgainstBearer (defense : Article1648Defense) : Bool :=
  match defense with
  | .nullityOrDefectOfInstrument | .expressStipulationInInstrument | .personalToBearer => true
  | .other => false

/-- Unwanted negotiation does not discharge the issuer against a good-faith bearer. -/
def article1649RemainsBoundDespiteUnwantedNegotiation (debtorIssuedInstrument
    bearerInGoodFaith : Bool) : Bool :=
  debtorIssuedInstrument && bearerInGoodFaith

/-- Checks the restraint under article 1650 for a person unjustly dispossessed. -/
def article1650DispossessedPersonMayPreventPayment (unjustlyDispossessedOfBearerInstrument
    courtOrderNotified : Bool) : Bool :=
  unjustlyDispossessedOfBearerInstrument && courtOrderNotified

/-- Payment in place of the debtor can support subrogation under an applicable basis. -/
def article1651PaymentCanSupportSubrogation (paidInPlaceOfDebtor : Bool) : Bool :=
  paidInPlaceOfDebtor

/-- The asserted right still requires a valid subrogation and must be within the original rights. -/
def article1651WithinRightsCeiling (assertedRightWithinRightsOfSubrogatingCreditor : Bool) :
    Bool :=
  assertedRightWithinRightsOfSubrogatingCreditor

inductive SubrogationBasis where
  | conventional
  | legal
  deriving Repr, DecidableEq

/-- One of the two statutory bases must be established under the applicable rules. -/
def article1652HasRecognizedBasis (basis : Option SubrogationBasis) : Bool :=
  basis.isSome

end QuebecLaw.Obligations
