namespace QuebecLaw.Obligations

structure SuretyshipContractFacts where
  contractExists : Bool
  suretyBoundToCreditor : Bool
  undertakesPerformanceUponDebtorFailure : Bool
  deriving Repr

/-- The undertaking may be gratuitous or remunerated. -/
def SuretyshipContractFacts.meetsArticle2333Definition (facts : SuretyshipContractFacts) : Bool :=
  facts.contractExists && facts.suretyBoundToCreditor && facts.undertakesPerformanceUponDebtorFailure

inductive SuretyshipSource where
  | agreement
  | law
  | judgment
  | other
  deriving Repr, DecidableEq

def article2334RecognizedSource (source : SuretyshipSource) : Bool :=
  source != .other

def article2335ExpressRequirementMet (expressSuretyship : Bool) : Bool :=
  expressSuretyship

inductive SuretyshipGuaranteedParty where
  | principalDebtor
  | suretyOfPrincipalDebtor
  | other
  deriving Repr, DecidableEq

/-- An order or knowledge of the guaranteed party is unnecessary under article 2336. -/
def article2336EligibleGuaranteedParty (party : SuretyshipGuaranteedParty) : Bool :=
  party != .other

def article2337DebtorMustReplaceSurety
    (debtorMustFurnishSurety creditorRequestedThisSpecificPerson
      hasAndMaintainsSufficientQuebecProperty domiciledInCanada : Bool) : Bool :=
  debtorMustFurnishSurety && !creditorRequestedThisSpecificPerson &&
    !(hasAndMaintainsSufficientQuebecProperty && domiciledInCanada)

def article2338AlternateSecurityPermitted (mustFurnishLegalOrJudicialSurety sufficient : Bool) :
    Bool :=
  mustFurnishLegalOrJudicialSurety && sufficient

def article2339CourtDecidesSufficiency (sufficiencyDisputed : Bool) : Bool :=
  sufficiencyDisputed

inductive SuretyshipPrincipalObligation where
  | valid
  | dischargeableForIncapacity (suretyKnowsOfIncapacity : Bool)
  | purelyNatural
  | otherInvalid
  deriving Repr, DecidableEq

def article2340ObligationCanBeGuaranteed : SuretyshipPrincipalObligation → Bool
  | .valid | .purelyNatural => true
  | .dischargeableForIncapacity known => known
  | .otherInvalid => false

/-- Numeric cap only. Onerous conditions require a separate assessment. -/
def article2341AmountAfterReduction (principalOwed guaranteedAmount : Nat) : Nat :=
  min principalOwed guaranteedAmount

/-- Classifies grounds for reduction. Actual adjustment of terms remains separate. -/
def article2341Reducible (principalOwed guaranteedAmount : Nat)
    (conditionsMoreOnerous : Bool) : Bool :=
  decide (principalOwed < guaranteedAmount) || conditionsMoreOnerous

def article2342PartialGuaranteeAllowed (guaranteedPartWithinPrincipal
    conditionsNoMoreOnerous : Bool) : Bool :=
  guaranteedPartWithinPrincipal && conditionsNoMoreOnerous

def article2343ContractualLimitsMet (claimWithinLimitsContracted : Bool) : Bool :=
  claimWithinLimitsContracted

inductive SuretyshipAccessory where
  | accessoryOfPrincipal
  | costsOfFirstDemand
  | otherCosts (afterNoticeOfDemandToSurety : Bool)
  | other
  deriving Repr, DecidableEq

/-- Classifies statutory accessories. Contractual scope and enforceability are assessed separately. -/
def article2344AccessoryCovered : SuretyshipAccessory → Bool
  | .accessoryOfPrincipal | .costsOfFirstDemand => true
  | .otherCosts afterNotice => afterNotice
  | .other => false

end QuebecLaw.Obligations
