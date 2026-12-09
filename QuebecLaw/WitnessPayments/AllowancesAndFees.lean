namespace QuebecLaw.WitnessPayments.AllowancesAndFees

/-- Section 1. Selected prerequisites to an order for a prosecution witness.
The two archived editions use different names for the district officer. -/
def prosecutionAllowanceOrderAvailable (prosecutionSubpoenaOrRecognizance
    appearedToGiveEvidence coveredCourtAndFederalOffence sectionTwoConditionsMet : Prop) :
    Prop :=
  prosecutionSubpoenaOrRecognizance ∧ appearedToGiveEvidence ∧ coveredCourtAndFederalOffence ∧
    sectionTwoConditionsMet

def paymentOfOrderConforms (eligibleOrderProduced immediatePayment paymentEnteredInAccounts :
    Prop) : Prop :=
  eligibleOrderProduced → immediatePayment ∧ paymentEnteredInAccounts

/-- Section 2. A district rate and actual travelling expenses are paid
on the designated clerk's certificate. Values are Canadian cents. -/
def certifiedAmountPayable (allowanceCents actualTravelCents : Nat)
    (qualifiedClerkCertificate : Bool) : Option Nat :=
  if qualifiedClerkCertificate then some (allowanceCents + actualTravelCents) else none

/-- Section 3. A fee exception depends on the historical offence
classification, the authorized order and sworn grounds. -/
def defenceIssuanceFeesCovered (formerlyFelony judgeOrProsecutingOfficerOrdered
    swornFinancialNeed swornNecessityOfWitnesses : Prop) : Prop :=
  formerlyFelony ∧ judgeOrProsecutingOfficerOrdered ∧ swornFinancialNeed ∧ swornNecessityOfWitnesses

def defenceServiceFeesPayableFromPublicFunds : Bool := false

/-- The Repeal Schedule identifies chapter P-4 as in force on March 1, 1991. -/
def historicalRepealApplies (belongsToSpecifiedP4Version revisedChapterP2_1InForce : Prop) :
    Prop :=
  belongsToSpecifiedP4Version ∧ revisedChapterP2_1InForce

end QuebecLaw.WitnessPayments.AllowancesAndFees
