import QuebecLaw.Obligations.CivilLiabilityLimitsAndManagement

namespace QuebecLaw.Obligations

/-- A conventional subrogation granted by the creditor or debtor must be express and written. -/
def article1653ConventionalFormMet (express written : Bool) : Bool :=
  express && written

/-- Creditor subrogation is granted on receipt of payment, irrespective of debtor consent. -/
def article1654CreditorMaySubrogateAtPayment (grantedOnReceiptOfPayment : Bool) : Bool :=
  grantedOnReceiptOfPayment

inductive Article1655InstrumentForm where
  | notarialActEnMinute
  | privateWritingBeforeTwoSigningWitnesses
  | other
  deriving Repr, DecidableEq

structure Article1655DebtorSubrogationFacts where
  granteeIsDebtorsLender : Bool
  loanInstrumentForm : Article1655InstrumentForm
  acquittanceForm : Article1655InstrumentForm
  loanInstrumentStatesLoanPaysDebt : Bool
  acquittanceStatesDebtPaidOutOfLoan : Bool
  deriving Repr

/-- Creditor consent is immaterial. The general express-and-written rule is separately checked. -/
def Article1655DebtorSubrogationFacts.meetsSpecificRequirements
    (facts : Article1655DebtorSubrogationFacts) : Bool :=
  facts.granteeIsDebtorsLender && decide (facts.loanInstrumentForm ≠ .other) &&
    decide (facts.acquittanceForm ≠ .other) && facts.loanInstrumentStatesLoanPaysDebt &&
    facts.acquittanceStatesDebtPaidOutOfLoan

inductive Article1656LegalSubrogationGround where
  | creditorPaysPreferredPriorClaimOrHypothec
  | acquirerPaysClaimHypothecatedOnAcquiredProperty
  | paysDebtBoundWithOrForOthersAndHasInterestInPayment
  | heirPaysSuccessionDebtNotOwedUsingOwnFunds
  | otherCaseProvidedByLaw
  deriving Repr, DecidableEq

/-- Takes a qualifying ground established on the facts or another legal provision. -/
def article1656SubrogationArisesByLaw (ground : Option Article1656LegalSubrogationGround) : Bool :=
  ground.isSome

inductive Article1657Person where
  | principalDebtor
  | warrantor
  | other
  deriving Repr, DecidableEq

def Article1657Person.subrogationHasEffectAgainst (person : Article1657Person) : Bool :=
  decide (person ≠ .other)

def Article1657Person.mayRaiseAgainstSubrogee
    (person : Article1657Person) (defenseAvailableAgainstOriginalCreditor : Bool) : Bool :=
  person.subrogationHasEffectAgainst && defenseAvailableAgainstOriginalCreditor

inductive Article1658Priority where
  | originalCreditorForUnpaidBalance
  | subrogatedParty
  | noPartialPaymentPriorityQuestion
  deriving Repr, DecidableEq

def article1658Priority (originalCreditorOnlyPartlyPaid
    originalCreditorGuaranteedPaymentToSubrogee : Bool) : Article1658Priority :=
  if originalCreditorOnlyPartlyPaid then
    if originalCreditorGuaranteedPaymentToSubrogee then .subrogatedParty
    else .originalCreditorForUnpaidBalance
  else .noPartialPaymentPriorityQuestion

/-- For parties subrogated to one creditor's rights; a contrary agreement is assessed separately. -/
def article1659ProportionalShare (subrogeesPayment otherSubrogeesPayments : Nat)
    (contraryAgreement : Bool) : Option LiabilityFraction :=
  let total := subrogeesPayment + otherSubrogeesPayments
  if contraryAgreement || decide (total = 0) then none
  else some ⟨subrogeesPayment, total⟩

inductive Article1660NovationTransaction where
  | debtorContractsNewDebtSubstitutedForExtinguishedFormerDebt
  | newDebtorSubstitutedAndCreditorDischargesFormerDebtor
  | newContractSubstitutesCreditorAndDischargesDebtorTowardFormerCreditor
  deriving Repr, DecidableEq

/-- A qualifying substitution under art. 1660 and evident intention under art. 1661. -/
def article1660And1661EstablishNovation (qualifyingTransaction : Option Article1660NovationTransaction)
    (intentionToNovateIsEvident : Bool) : Bool :=
  qualifyingTransaction.isSome && intentionToNovateIsEvident

/-- The former debtor's consent is not necessary in the substitution-of-debtor branch. -/
def Article1660NovationTransaction.requiresFormerDebtorConsent
    (transaction : Article1660NovationTransaction) : Option Bool :=
  match transaction with
  | .newDebtorSubstitutedAndCreditorDischargesFormerDebtor => some false
  | _ => none

/-- Express reservation is necessary to preserve hypothecs on the substituted claim. -/
def article1662MeetsExpressReservationRequirement (creditorExpresslyReserved : Bool) : Bool :=
  creditorExpresslyReserved

inductive Article1663DefenseOrigin where
  | newDebtorsDefenseAgainstFormerDebtor
  | formerDebtorsDefenseAgainstCreditor (canInvokeNullityOfActBindingFormerDebtorToCreditor : Bool)
  deriving Repr, DecidableEq

/-- Applies to creditor claims against the new debtor after a substitution of debtor. -/
def Article1663DefenseOrigin.maySetUpAgainstCreditor (origin : Article1663DefenseOrigin) :
    Bool :=
  match origin with
  | .newDebtorsDefenseAgainstFormerDebtor => false
  | .formerDebtorsDefenseAgainstCreditor canInvokeNullity => canInvokeNullity

inductive Article1663HypothecProperty where
  | formerDebtorsProperty (formerDebtorConsented : Bool)
  | newDebtorsPropertyAcquiredFromFormerDebtor (newDebtorConsented : Bool)
  | otherPropertyOfNewDebtor
  deriving Repr, DecidableEq

/-- Tests art. 1663's property and consent limitation, in addition to the art. 1662 rule. -/
def Article1663HypothecProperty.satisfiesPropertyRule (property : Article1663HypothecProperty) :
    Bool :=
  match property with
  | .formerDebtorsProperty consented | .newDebtorsPropertyAcquiredFromFormerDebtor consented =>
    consented
  | .otherPropertyOfNewDebtor => false

/-- A novation with one solidary debtor permits reservation only on that debtor's property. -/
def article1664SatisfiesPropertyRule (propertyBelongsToCoDebtorContractingNewDebt : Bool) :
    Bool :=
  propertyBelongsToCoDebtorContractingNewDebt

end QuebecLaw.Obligations
