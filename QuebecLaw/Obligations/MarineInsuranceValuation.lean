namespace QuebecLaw.Obligations

inductive MarineInterestExample where
  | insurerForInsuredRisk
  | insuredForInsuranceChargesOrInsurerSolvency
  | masterOrCrewMemberForWages
  | freightAdvancer (repayableOnLoss : Bool)
  | buyerOfGoods
  | hypothecaryDebtor
  | hypothecaryCreditor
  deriving Repr, DecidableEq

/-- The listed examples do not exhaust insurable interests. -/
def article2515ListedInterestRecognized : MarineInterestExample → Bool
  | .freightAdvancer repayableOnLoss => !repayableOnLoss
  | _ => true

def article2515HypothecaryDebtorInterest (fullPropertyValue : Nat) : Nat :=
  fullPropertyValue

def article2515HypothecaryCreditorInterestLimit (claimAmount : Nat) : Nat :=
  claimAmount

def article2516MayInsureOnOwnAccount (hasInterestInProperty : Bool) : Bool :=
  hasInterestInProperty

def article2516MayInsureForThirdPerson
    (applicantHasInterest thirdPersonHasInterest : Bool) : Bool :=
  applicantHasInterest && thirdPersonHasInterest

/-- A third person's undertaking to indemnify does not reduce the owner's insurable interest. -/
def article2517OwnerInterest (fullInsurablePropertyValue : Nat) : Nat :=
  fullInsurablePropertyValue

def article2518InsurableValue (amountAtRiskWhenContractFormed insuranceCharges : Nat) : Nat :=
  amountAtRiskWhenContractFormed + insuranceCharges

inductive MarineInsurableSubjectValue where
  | ship (shipValue wageAdvances qualifyingDisbursementsAndExpenses : Nat)
  | freight (grossAmountAtRisk : Nat)
  | goods (costPrice shippingAndIncidentalExpenses : Nat)
  deriving Repr, DecidableEq

/-- Subject-specific amount before insurance charges under article 2518. -/
def article2519ValueAtRisk : MarineInsurableSubjectValue → Nat
  | .ship shipValue wageAdvances disbursementsAndExpenses =>
      shipValue + wageAdvances + disbursementsAndExpenses
  | .freight grossAmountAtRisk => grossAmountAtRisk
  | .goods costPrice shippingAndIncidentalExpenses => costPrice + shippingAndIncidentalExpenses

structure MarineSubscriberContract (Insurer : Type) (Insured : Type) where
  insurer : Insurer
  insured : Insured
  deriving Repr, DecidableEq

/-- The input lists each participating insurer's subscription to the policy. -/
def article2520SubscriberContracts (subscribers : List Insurer) (insured : Insured) :
    List (MarineSubscriberContract Insurer Insured) :=
  subscribers.map fun insurer => ⟨insurer, insured⟩

inductive MarineInsuranceTerm where
  | voyage
  | time
  | voyageAndTimeInOnePolicy
  deriving Repr, DecidableEq

inductive MarineInsuranceValuationForm where
  | valued
  | unvalued
  | floating
  deriving Repr, DecidableEq

inductive MarineVoyagePosition where
  | atDeparture
  | inCoveredVoyage
  | outsideCoveredVoyage
  deriving Repr, DecidableEq

def article2522VoyageCoverage (departureCoverageSpecified : Bool) : MarineVoyagePosition → Bool
  | .atDeparture => departureCoverageSpecified
  | .inCoveredVoyage => true
  | .outsideCoveredVoyage => false

def article2522TimeCoverage (withinStipulatedPeriod : Bool) : Bool :=
  withinStipulatedPeriod

inductive MarineLossValuationPurpose where
  | actualTotalLossValue
  | partialLossValue
  | determineWhetherConstructiveTotalLossOccurred
  deriving Repr, DecidableEq

/-- For a valuation agreed by the insurer and insured. -/
def article2523AgreedValueConclusive (fraud : Bool) (purpose : MarineLossValuationPurpose) :
    Bool :=
  !fraud && purpose != .determineWhetherConstructiveTotalLossOccurred

def article2524TreatAsUnvalued (valueNotSpecifiedOtherwise
    declarationUntimelyRelativeToLossOrArrival policyDisplacesLateDeclarationRule : Bool) :
    Bool :=
  valueNotSpecifiedOtherwise ||
    (declarationUntimelyRelativeToLossOrArrival && !policyDisplacesLateDeclarationRule)

def article2524UnvaluedAmountWithinCoverage (ascertainedInsurableValue coverageLimit : Nat) :
    Nat :=
  min ascertainedInsurableValue coverageLimit

def article2525MeetsFloatingDefinition
    (insuranceDescribedGenerally necessaryParticularsLeftToLaterDeclaration : Bool) : Bool :=
  insuranceDescribedGenerally && necessaryParticularsLeftToLaterDeclaration

structure MarineGoodsDeclarationFacts where
  endorsementOrCustomaryMethod : Bool
  forGoodsToBeDispatchedOrShipped : Bool
  policyProvidesOtherwise : Bool
  followsDispatchOrShipmentOrder : Bool
  statesGoodsValue : Bool
  includesAllCoveredConsignments : Bool
  deriving Repr

def MarineGoodsDeclarationFacts.article2526MeetsModeledRequirements
    (facts : MarineGoodsDeclarationFacts) : Bool :=
  facts.endorsementOrCustomaryMethod &&
    (!facts.forGoodsToBeDispatchedOrShipped || facts.policyProvidesOtherwise ||
      (facts.followsDispatchOrShipmentOrder && facts.statesGoodsValue &&
        facts.includesAllCoveredConsignments))

/-- The rule also applies to rectification after loss or arrival. -/
def article2526MayRectify (omissionOrErroneousDeclaration madeInGoodFaith : Bool) : Bool :=
  omissionOrErroneousDeclaration && madeInGoodFaith

end QuebecLaw.Obligations
