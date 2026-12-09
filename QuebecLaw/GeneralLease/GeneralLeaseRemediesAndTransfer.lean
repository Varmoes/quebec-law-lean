namespace QuebecLaw.GeneralLease

structure LesseeWorkAccounting where
  accountedForWorkAndExpenses : Bool
  suppliedExpenseVouchers : Bool
  propertyIsMovable : Bool
  handedOverReplacedParts : Bool
  deriving Repr

def LesseeWorkAccounting.compliesWithArticle1869 (facts : LesseeWorkAccounting) : Bool :=
  facts.accountedForWorkAndExpenses && facts.suppliedExpenseVouchers &&
    (!facts.propertyIsMovable || facts.handedOverReplacedParts)

/--
The amount otherwise reimbursable when the recognized expense is within any
applicable authorization. An overrun requires a separate assessment.
-/
def article1869ReimbursementWithinAuthorization (recognizedExpensesInCents rentWithheldInCents :
    Nat) (authorizedMaximumInCents : Option Nat) : Option Nat :=
  match authorizedMaximumInCents with
  | none => some (recognizedExpensesInCents - rentWithheldInCents)
  | some maximum =>
    if recognizedExpensesInCents ≤ maximum then
      some (recognizedExpensesInCents - rentWithheldInCents)
    else none

structure GeneralLeaseTransferNotice where
  statesIntention : Bool
  identifiesProposedTransfereeByName : Bool
  statesProposedTransfereeAddress : Bool
  deriving Repr

def GeneralLeaseTransferNotice.compliesWithArticle1870 (facts : GeneralLeaseTransferNotice) :
    Bool :=
  facts.statesIntention && facts.identifiesProposedTransfereeByName &&
    facts.statesProposedTransfereeAddress

/-- General notice and consent requirements; special lease rules may add conditions or remedies. -/
def article1870GeneralRequirementsMet (notice : GeneralLeaseTransferNotice)
    (lessorConsentEstablished : Bool) : Bool :=
  notice.compliesWithArticle1870 && lessorConsentEstablished

inductive GeneralLeaseTransferReply where
  | consents
  | gaveSeriousReasonWithinFifteenDays
  | gaveNonSeriousReasonWithinFifteenDays
  | noReasonsWithinFifteenDays
  | waitingWhileResponseWindowOpen
  deriving Repr, DecidableEq

inductive Article1871Effect where
  | expressConsent
  | seriousRefusal
  | refusalLacksSeriousReason
  | deemedConsent
  | awaitingResponse
  deriving Repr, DecidableEq

/-- The fifteen-day period runs from receipt of valid notice. -/
def article1871GeneralEffect (reply : GeneralLeaseTransferReply) : Article1871Effect :=
  match reply with
  | .consents => .expressConsent
  | .gaveSeriousReasonWithinFifteenDays => .seriousRefusal
  | .gaveNonSeriousReasonWithinFifteenDays => .refusalLacksSeriousReason
  | .noReasonsWithinFifteenDays => .deemedConsent
  | .waitingWhileResponseWindowOpen => .awaitingResponse

theorem article1871_deemedConsent_iff (reply : GeneralLeaseTransferReply) :
    article1871GeneralEffect reply = .deemedConsent ↔
      reply = .noReasonsWithinFifteenDays := by
  cases reply <;> decide

/--
For a consenting lessor, the general rule limits a demand to reimbursement
of reasonable expenses incurred by reason of the transfer.
-/
def article1872DemandWithinLimit (demandedInCents reasonableTransferExpensesInCents : Nat) :
    Bool :=
  decide (demandedInCents ≤ reasonableTransferExpensesInCents)

/-- The result upon assignment of a lease, rather than sublease. -/
def article1873FormerLesseeDischarged (dwellingLease partiesAgreedOtherwise : Bool) : Bool :=
  dwellingLease || !partiesAgreedOtherwise

theorem article1873_discharge_iff (dwelling contraryAgreement : Bool) :
    article1873FormerLesseeDischarged dwelling contraryAgreement = true ↔
      dwelling = true ∨ contraryAgreement = false := by
  simp [article1873FormerLesseeDischarged]

/-- Applicable when the lessor brings an action against the lessee. -/
def article1874SublesseeLiabilityWithinLimit (claimedInCents enforceableSubleaseRentOwedInCents :
    Nat) : Bool :=
  decide (claimedInCents ≤ enforceableSubleaseRentOwedInCents)

/-- A payment made in advance is excluded unless it falls into a statutory exception. -/
def article1874MaySetUpPayment (paidInAdvance underLeaseStipulation stipulationDisclosedToLessor
    followsLocalUsage : Bool) : Bool :=
  !paidInAdvance || (underLeaseStipulation && stipulationDisclosedToLessor) || followsLocalUsage

/-- Serious injury must result from sublessee nonperformance and affect a protected person. -/
def article1875LessorMayApplyForSubleaseResiliation
    (sublesseeFailedToPerform causedSeriousInjuryToLessorOrOtherLesseeOrOccupant : Bool) :
    Bool :=
  sublesseeFailedToPerform && causedSeriousInjuryToLessorOrOtherLesseeOrOccupant

/-- The sublessee can exercise the lessee's rights and remedies to obtain performance. -/
def article1876SublesseeMaySeekPerformance (lessorFailedToPerform : Bool) : Bool :=
  lessorFailedToPerform

end QuebecLaw.GeneralLease
