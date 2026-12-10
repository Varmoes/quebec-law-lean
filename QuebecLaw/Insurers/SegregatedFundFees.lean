namespace QuebecLaw.Insurers.SegregatedFundFees

/-- The June 1, 2023 commencement date in YYYYMMDD form. -/
def commencementDate : Nat := 20230601

def inForceOn (date : Nat) : Prop := commencementDate ≤ date

structure ContractFacts where
  individualLifeInsuranceAnnuityOrAnnuityUndertaking : Prop
  liabilitiesTrackMarketValueOfSegregatedFundsHeld : Prop
  holderInvestmentsAndRightsRepresentedByAllocatedUnits : Prop

def qualifyingContract (contract : ContractFacts) : Prop :=
  contract.individualLifeInsuranceAnnuityOrAnnuityUndertaking ∧
    contract.liabilitiesTrackMarketValueOfSegregatedFundsHeld ∧
    contract.holderInvestmentsAndRightsRepresentedByAllocatedUnits

inductive Actor where
  | insurer | firm | independentPartnership | independentRepresentative

def coveredActor (actor : Actor) (authorizedUnderInsurersAct enteredQualifyingContract
    registeredInInsuranceOfPersons offersQualifyingContractOrServices : Prop) : Prop :=
  match actor with
  | .insurer => authorizedUnderInsurersAct ∧ enteredQualifyingContract
  | .firm | .independentPartnership | .independentRepresentative =>
      registeredInInsuranceOfPersons ∧ offersQualifyingContractOrServices

inductive RequestKind where
  | withdrawal | transferToAnotherSegregatedFund | changeContractFeeOption | other

inductive FeeKind where
  | management | operatingExpense | trading | minimumBalance
  | insurance | advisoryService | withdrawalOrTransfer | otherCompensation

structure FeeFacts where
  providedForInContract : Prop
  insuranceFeeSeparateFromFirstCategory : Prop
  holderPaysEligibleIntermediaryAndInsurerPaysOutOfInvestments : Prop
  notReducedBasedOnTimeSinceInvestment : Prop

def feeExcepted (fee : FeeKind) (facts : FeeFacts) : Prop :=
  facts.providedForInContract ∧
    match fee with
    | .management | .operatingExpense | .trading | .minimumBalance => True
    | .insurance => facts.insuranceFeeSeparateFromFirstCategory
    | .advisoryService => facts.holderPaysEligibleIntermediaryAndInsurerPaysOutOfInvestments
    | .withdrawalOrTransfer => facts.notReducedBasedOnTimeSinceInvestment
    | .otherCompensation => False

def coveredRequest : RequestKind → Prop
  | .withdrawal | .transferToAnotherSegregatedFund | .changeContractFeeOption => True
  | .other => False

def chargeProhibited (date : Nat) (withinRegulatedActorAndContractScope chargesHolder : Prop)
    (request : RequestKind) (fee : FeeKind) (facts : FeeFacts) : Prop :=
  inForceOn date ∧ withinRegulatedActorAndContractScope ∧ chargesHolder ∧
    coveredRequest request ∧ ¬ feeExcepted fee facts

def administrativePenaltyAvailable (actor : Actor) (authorizedInsurer requiresFeeInBreach :
    Prop) : Prop :=
  match actor with
  | .insurer => authorizedInsurer ∧ requiresFeeInBreach
  | .firm | .independentPartnership | .independentRepresentative => False

def administrativePenaltyDollars (naturalPerson : Bool) : Nat :=
  if naturalPerson then 1000 else 5000

end QuebecLaw.Insurers.SegregatedFundFees
