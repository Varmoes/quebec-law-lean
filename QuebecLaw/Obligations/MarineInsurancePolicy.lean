namespace QuebecLaw.Obligations

structure MarinePolicyParticulars where
  insurerNamed : Bool
  insuredOrPersonActingForInsuredNamed : Bool
  propertyAndRiskSpecified : Bool
  sumsInsuredSpecified : Bool
  voyageOrPeriodSpecified : Bool
  subscriptionDateAndPlaceSpecified : Bool
  premiumAmountOrRateSpecified : Bool
  premiumDueDatesSpecified : Bool
  deriving Repr

def MarinePolicyParticulars.article2527RequirementsMet (facts : MarinePolicyParticulars) : Bool :=
  facts.insurerNamed && facts.insuredOrPersonActingForInsuredNamed &&
    facts.propertyAndRiskSpecified && facts.sumsInsuredSpecified && facts.voyageOrPeriodSpecified &&
    facts.subscriptionDateAndPlaceSpecified && facts.premiumAmountOrRateSpecified &&
    facts.premiumDueDatesSpecified

inductive MarinePolicyAssignmentForm where
  | endorsement
  | otherCustomaryManner
  | other
  deriving Repr, DecidableEq

/-- The permitted forms apply both before and after a loss. -/
def MarinePolicyAssignmentForm.article2528Permitted : MarinePolicyAssignmentForm → Bool
  | .endorsement | .otherCustomaryManner => true
  | .other => false

/-- The agreement may be express or implied. -/
def article2529LaterAssignmentBarred
    (insuredAlienatedOrLostInterest assignmentAgreedBeforeOrAtLossOfInterest : Bool) : Bool :=
  insuredAlienatedOrLostInterest && !assignmentAgreedBeforeOrAtLossOfInterest

inductive MarineInsuredPropertyTransmission where
  | byOperationOfLaw
  | bySuccessionToHeir
  | otherAlienation
  deriving Repr, DecidableEq

def MarineInsuredPropertyTransmission.article2530AssignsInsurance :
    MarineInsuredPropertyTransmission → Bool
  | .byOperationOfLaw | .bySuccessionToHeir => true
  | .otherAlienation => false

def article2531AssigneeMayProceedDirectly (validPolicyAssignment : Bool) : Bool :=
  validPolicyAssignment

def article2531InsurerMayRaiseDefence
    (validPolicyAssignment contractualDefenceAvailableAgainstInsured : Bool) : Bool :=
  validPolicyAssignment && contractualDefenceAvailableAgainstInsured

def article2532ContractAdmissible (contractEmbodiedInPolicy : Bool) : Bool :=
  contractEmbodiedInPolicy

/-- Includes slips and covering notes used to establish the actual terms or
when the application was accepted. -/
def article2532MemorandumAdmissible (policyIssued customaryContractMemorandum : Bool) : Bool :=
  policyIssued && customaryContractMemorandum

/-- Knowledge of a loss does not prevent ratification on these facts. -/
def article2533ThirdPersonMayRatify (effectedOnThirdPersonsBehalf effectedInGoodFaith : Bool) :
    Bool :=
  effectedOnThirdPersonsBehalf && effectedInGoodFaith

def article2534IssuanceNotRequiredForNonpayment (premiumPaid premiumValidlyTendered : Bool) :
    Bool :=
  !(premiumPaid || premiumValidlyTendered)

inductive MarinePremiumArrangement where
  | initialPremiumToBeArranged
  | additionalPremiumToBeArranged (specifiedEventOccurred : Bool)
  | other
  deriving Repr, DecidableEq

def article2535ReasonablePremiumPayable (arrangement : MarinePremiumArrangement)
    (agreementOnPremiumReached : Bool) : Bool :=
  !agreementOnPremiumReached &&
    match arrangement with
    | .initialPremiumToBeArranged => true
    | .additionalPremiumToBeArranged eventOccurred => eventOccurred
    | .other => false

inductive MarinePremiumDebtor where
  | broker
  | insured
  deriving Repr, DecidableEq

def article2536PremiumDebtor (brokerEffectedPolicyOnInsuredsBehalf : Bool) : MarinePremiumDebtor :=
  if brokerEffectedPolicyOnInsuredsBehalf then .broker else .insured

/-- A payable amount, including indemnity or a premium return, is owed
regardless of whether the insurer collected the premium from the broker. -/
def article2537InsurerOwesAmountToInsured (amountPayable : Bool) : Bool :=
  amountPayable

end QuebecLaw.Obligations
