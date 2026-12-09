namespace QuebecLaw.Obligations

inductive MarinePremiumReturn where
  | none
  | full
  | proportionate
  deriving Repr, DecidableEq

inductive MarinePremiumConsiderationFailure where
  | noQualifyingFailure
  | total
  | totalFailureOfApportionablePart
  deriving Repr, DecidableEq

def article2538PremiumReturn (failure : MarinePremiumConsiderationFailure)
    (insuredFraudOrIllegality : Bool) : MarinePremiumReturn :=
  if insuredFraudOrIllegality then .none
  else
    match failure with
    | .noQualifyingFailure => .none
    | .total => .full
    | .totalFailureOfApportionablePart => .proportionate

def article2539PremiumReturnDue (policyNull insurerCancelledBeforeRiskCommenced
    insuredFraudOrIllegality indivisibleRiskAlreadyAttached : Bool) : Bool :=
  (policyNull || insurerCancelledBeforeRiskCommenced) && !insuredFraudOrIllegality &&
    !indivisibleRiskAlreadyAttached

inductive MarinePropertyExposure where
  | allExposed
  | partNeverExposed
  | noneExposed
  deriving Repr, DecidableEq

/-- The special case combines lost-or-not-lost coverage with safe arrival before or at formation. -/
def article2540PremiumReturn (exposure : MarinePropertyExposure)
    (lostOrNotLostAndSafelyArrivedAtFormation insurerKnewOfSafeArrivalAtFormation : Bool) :
    MarinePremiumReturn :=
  if lostOrNotLostAndSafelyArrivedAtFormation && !insurerKnewOfSafeArrivalAtFormation then .none
  else
    match exposure with
    | .allExposed => .none
    | .partNeverExposed => .proportionate
    | .noneExposed => .full

def article2541PremiumReturnDue (noInsurableInterestAtAnyTimeDuringRisk isGamingOrWagering
    annullableInterestEndedDuringRisk : Bool) : Bool :=
  noInsurableInterestAtAnyTimeDuringRisk && !isGamingOrWagering && !annullableInterestEndedDuringRisk

def article2542ProportionatePremiumReturnDue
    (overinsuredUnderUnvaluedContract overinsuredThroughMultipleContractsWithoutKnowledge
      staggeredContractsAndThisContractBoreEntireRisk fullSumInsuredPaidOnThisContract :
      Bool) : Bool :=
  (overinsuredUnderUnvaluedContract || overinsuredThroughMultipleContractsWithoutKnowledge) &&
    !staggeredContractsAndThisContractBoreEntireRisk && !fullSumInsuredPaidOnThisContract

/-- Charges are those of effecting the policy. The account balance is the amount due from the person dealt with. -/
def article2543RetentionAmount (premium policyCharges insuranceAccountBalance : Nat)
    (dealtAsActingOnOwnAccount goodReasonToBelieveActingOnlyForAnotherWhenDebtIncurred :
      Bool) : Nat :=
  premium + policyCharges +
    if dealtAsActingOnOwnAccount && !goodReasonToBelieveActingOnlyForAnotherWhenDebtIncurred then
      insuranceAccountBalance
    else 0

def article2544AcknowledgementConclusive
    (brokerEffectedPolicyAcknowledgesReceipt fraud relationshipIsInsurerAndInsured : Bool) :
    Bool :=
  brokerEffectedPolicyAcknowledgesReceipt && !fraud && relationshipIsInsurerAndInsured

end QuebecLaw.Obligations
