namespace QuebecLaw.Obligations

inductive Article1557Recipient where
  | creditor
  | authorizedForCreditor
  | thirdPerson (ratifiedByCreditor : Bool) (benefitToCreditor : Nat)
  deriving Repr, DecidableEq

/-- The effective portion of the payment under art. 1557, measured in a common unit. -/
def article1557AmountEffective (recipient : Article1557Recipient) (amountPaid : Nat) : Nat :=
  match recipient with
  | .creditor | .authorizedForCreditor => amountPaid
  | .thirdPerson true _ => amountPaid
  | .thirdPerson false benefit => min amountPaid benefit

theorem article1557_effectiveAmount_le_paid (recipient : Article1557Recipient) (paid : Nat) :
    article1557AmountEffective recipient paid ≤ paid := by
  cases recipient with
  | creditor | authorizedForCreditor => exact Nat.le_refl _
  | thirdPerson ratified benefit =>
    cases ratified
    · exact Nat.min_le_left _ _
    · exact Nat.le_refl _

/-- Article 1558 limits payment to a creditor without capacity by the benefit actually derived. -/
def article1558AmountEffective (amountPaid benefitToCreditor : Nat) : Nat :=
  min amountPaid benefitToCreditor

/-- Later discovery that the apparent creditor lacked title does not defeat this protection. -/
def article1559PaymentToApparentCreditorValid (apparentCreditor goodFaithPayment : Bool) :
    Bool :=
  apparentCreditor && goodFaithPayment

structure Article1560Effects where
  invalidAgainstSeizingCreditor : Bool
  seizingCreditorMayCompelPaymentAgain : Bool
  debtorHasRecourseAgainstPaidCreditorIfCompelledToPayAgain : Bool
  deriving Repr, DecidableEq

/-- The debtor paid their creditor. Compulsion to pay again depends on the seizing creditor's rights. -/
def article1560Effects (paidToDetrimentOfSeizingCreditor seizingRightsAllowRepeatPayment : Bool) :
    Article1560Effects :=
  { invalidAgainstSeizingCreditor := paidToDetrimentOfSeizingCreditor
    seizingCreditorMayCompelPaymentAgain :=
      paidToDetrimentOfSeizingCreditor && seizingRightsAllowRepeatPayment
    debtorHasRecourseAgainstPaidCreditorIfCompelledToPayAgain :=
      paidToDetrimentOfSeizingCreditor && seizingRightsAllowRepeatPayment }

inductive Article1561Tender where
  | fullPerformanceDue
  | differentPerformance
  | partialPerformanceOfUndisputedPart
  | otherPartialPerformance
  deriving Repr, DecidableEq

/-- Even a more valuable substitute cannot be forced on the creditor. -/
def article1561CreditorMustAccept (tender : Article1561Tender)
    (obligationDisputedInPart : Bool) : Bool :=
  match tender with
  | .fullPerformanceDue => true
  | .partialPerformanceOfUndisputedPart => obligationDisputedInPart
  | .differentPerformance | .otherPartialPerformance => false

def article1561RetainsDisputedClaim (tender : Article1561Tender)
    (obligationDisputedInPart : Bool) : Bool :=
  match tender with
  | .partialPerformanceOfUndisputedPart => obligationDisputedInPart
  | _ => false

structure Article1562DeliveryFacts where
  deliveredCertainDeterminateProperty : Bool
  deteriorationDueToDebtorActOmissionOrFault : Bool
  deteriorationOccurredAfterDebtorInDefault : Bool
  deriving Repr

def Article1562DeliveryFacts.releasesDebtor (facts : Article1562DeliveryFacts) : Bool :=
  facts.deliveredCertainDeterminateProperty && !facts.deteriorationDueToDebtorActOmissionOrFault &&
    !facts.deteriorationOccurredAfterDebtorInDefault

theorem Article1562DeliveryFacts.releasesDebtor_iff (facts : Article1562DeliveryFacts) :
    facts.releasesDebtor = true ↔
      facts.deliveredCertainDeterminateProperty = true ∧
        facts.deteriorationDueToDebtorActOmissionOrFault = false ∧
        facts.deteriorationOccurredAfterDebtorInDefault = false := by
  simp [releasesDebtor, and_assoc]

/-- The tendered property is determinate as to kind; the best quality is not required. -/
def article1563SatisfiesQualityRule (offeredWorstQuality : Bool) : Bool :=
  !offeredWorstQuality

inductive Article1564PaymentInstrument where
  | money (legalTenderAtPayment : Bool)
  | postalMoneyOrder
  | chequeToOrderOfCreditor (certifiedByInstitutionCarryingOnBusinessInQuebec : Bool)
  | otherInstrument (sameGuaranteesToCreditor : Bool)
  | creditCard (creditorInPositionToAccept : Bool)
  | transferToCreditorsFinancialInstitutionAccount (creditorInPositionToAccept : Bool)
  deriving Repr, DecidableEq

def Article1564PaymentInstrument.qualifies (instrument : Article1564PaymentInstrument) : Bool :=
  match instrument with
  | .money legalTender => legalTender
  | .postalMoneyOrder => true
  | .chequeToOrderOfCreditor certified => certified
  | .otherInstrument equivalentGuarantees => equivalentGuarantees
  | .creditCard canAccept | .transferToCreditorsFinancialInstitutionAccount canAccept => canAccept

/-- Assumes effective remittance to the creditor or an otherwise qualifying recipient. -/
def article1564MonetaryDebtDischarged (remittedNominalAmountDue : Bool)
    (instrument : Article1564PaymentInstrument) : Bool :=
  remittedNominalAmountDue && instrument.qualifies

def article1565InterestRate {Rate : Type} (agreedRate : Option Rate) (legalRate : Rate) : Rate :=
  agreedRate.getD legalRate

/--
The indicated place covers both express and implied indications. The optional
property location is supplied when a certain and determinate property is due.
-/
def article1566PaymentPlace {Place : Type} (placeIndicatedByParties : Option Place)
    (debtorDomicile : Place) (determinatePropertyLocationWhenObligationArose : Option Place) :
    Place :=
  placeIndicatedByParties.getD (determinatePropertyLocationWhenObligationArose.getD debtorDomicile)

def article1567PaymentExpensesBorneByDebtor : Bool := true

structure Article1568DebtorEntitlements where
  acquittance : Bool
  originalTitleOfObligationReturned : Bool
  deriving Repr, DecidableEq

def article1568DebtorEntitlements (debtorPaidDebt : Bool) : Article1568DebtorEntitlements :=
  ⟨debtorPaidDebt, debtorPaidDebt⟩

end QuebecLaw.Obligations
