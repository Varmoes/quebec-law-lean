namespace QuebecLaw.Obligations

inductive EnterpriseOrServiceUndertaking where
  | physicalWork
  | intellectualWork
  | service
  deriving Repr, DecidableEq

/-- The undertaking and the client's promise to pay are already classified. -/
def article2098IsEnterpriseOrServiceContract (undertakingToClient : Option EnterpriseOrServiceUndertaking)
    (clientPromisedToPayPrice : Bool) : Bool :=
  undertakingToClient.isSome && clientPromisedToPayPrice

def article2099IndependentPerformance (freeToChooseMeans subordinatedToClientAsToPerformance : Bool) :
    Bool :=
  freeToChooseMeans && !subordinatedToClientAsToPerformance

structure Article2100PerformanceDuties where
  actedInClientsBestInterests : Bool
  actedPrudently : Bool
  actedDiligently : Bool
  followedApplicableUsageAndGoodPractice : Bool
  ensuredConformityWhereRequired : Bool
  deriving Repr

def Article2100PerformanceDuties.complies (facts : Article2100PerformanceDuties) : Bool :=
  facts.actedInClientsBestInterests && facts.actedPrudently && facts.actedDiligently &&
    facts.followedApplicableUsageAndGoodPractice && facts.ensuredConformityWhereRequired

/-- The force-majeure excuse for a classified obligation of result. -/
def article2100ObligationOfResultExcused (obligationOfResult superiorForceProven : Bool) :
    Bool :=
  obligationOfResult && superiorForceProven

def article2101MayUseAssistant (contractMadeForPersonalQualities
    assistanceIncompatibleWithContractNature : Bool) : Bool :=
  !contractMadeForPersonalQualities && !assistanceIncompatibleWithContractNature

/-- Assistance leaves direction of performance and responsibility with the provider. -/
def article2101AssistanceTransfersDirectionOrResponsibility : Bool := false

structure Article2102PrecontractInformation where
  givenBeforeContractConclusion : Bool
  gaveUsefulInformationOnTaskAsCircumstancesPermit : Bool
  gaveUsefulInformationOnPropertyAsCircumstancesPermit : Bool
  gaveUsefulInformationOnTimeAsCircumstancesPermit : Bool
  deriving Repr

def Article2102PrecontractInformation.complies (facts : Article2102PrecontractInformation) :
    Bool :=
  facts.givenBeforeContractConclusion && facts.gaveUsefulInformationOnTaskAsCircumstancesPermit &&
    facts.gaveUsefulInformationOnPropertyAsCircumstancesPermit &&
    facts.gaveUsefulInformationOnTimeAsCircumstancesPermit

def article2103ProviderSuppliesNecessaryProperty (stipulatedProviderSuppliesOnlyWork : Bool) :
    Bool :=
  !stipulatedProviderSuppliesOnlyWork

structure Article2103SuppliedPropertyDuties where
  goodQualityRequired : Bool
  sellerWarrantiesApply : Bool
  deriving Repr, DecidableEq

def article2103SuppliedPropertyDuties (providerSuppliedProperty : Bool) :
    Article2103SuppliedPropertyDuties :=
  ⟨providerSuppliedProperty, providerSuppliedProperty⟩

/-- The specific classification rule for a proposed enterprise or service contract. -/
def article2103ClassifiesAsSale (workOrServiceMerelyAccessoryToPropertyValue : Bool) :
    Bool :=
  workOrServiceMerelyAccessoryToPropertyValue

/-- For client-supplied property, the provider must use care and account for use. -/
def article2104UseOfClientPropertyComplies (usedWithCare accountedForUse : Bool) : Bool :=
  usedWithCare && accountedForUse

inductive Article2104ClientPropertyIssue where
  | manifestlyUnfit
  | apparentDefectKnownOrShouldHaveBeenKnown
  | latentDefectShouldHaveBeenKnown
  | other
  deriving Repr, DecidableEq

/-- The apparent-defect branch is limited to the shared case of assessed awareness. -/
def Article2104ClientPropertyIssue.requiresImmediateWarning
    (issue : Article2104ClientPropertyIssue) : Bool :=
  match issue with
  | .manifestlyUnfit | .apparentDefectKnownOrShouldHaveBeenKnown
  | .latentDefectShouldHaveBeenKnown => true
  | .other => false

def article2104LiableForOmittedWarning (issue : Article2104ClientPropertyIssue)
    (immediatelyWarned injuryResultedFromPropertyUse : Bool) : Bool :=
  issue.requiresImmediateWarning && !immediatelyWarned && injuryResultedFromPropertyUse

inductive EnterprisePropertySupplier where
  | provider
  | client
  deriving Repr, DecidableEq

def article2105SupplierBearsLoss (supplier : EnterprisePropertySupplier)
    (necessaryPropertyPerishedBySuperiorForce : Bool) : Option EnterprisePropertySupplier :=
  if necessaryPropertyPerishedBySuperiorForce then some supplier else none

/-- The applicable basis of the price is supplied by the caller. -/
inductive Article2106PriceSource (Price : Type) where
  | contract (price : Price)
  | usage (price : Price)
  | law (price : Price)
  | assessedValueOfWorkOrService (price : Price)
  deriving Repr

def Article2106PriceSource.amount {Price : Type} (source : Article2106PriceSource Price) :
    Price :=
  match source with
  | .contract price | .usage price | .law price | .assessedValueOfWorkOrService price => price

def article2107MustJustifyIncrease (priceEstimatedAtConclusion : Bool)
    (requestedIncrease : Nat) : Bool :=
  priceEstimatedAtConclusion && decide (0 < requestedIncrease)

/-- Amounts use a common monetary unit; the eligible portion is assessed as justified and unforeseeable. -/
def article2107EstimatedPriceIncreasePayable (priceEstimatedAtConclusion : Bool)
    (requestedIncrease justifiedUnforeseeablePortion : Nat) : Option Nat :=
  if priceEstimatedAtConclusion then some (min requestedIncrease justifiedUnforeseeablePortion)
  else none

theorem article2107_increaseCappedByJustifiedPortion (requested eligible payable : Nat)
    (paid : article2107EstimatedPriceIncreasePayable true requested eligible = some payable) :
    payable ≤ eligible := by
  simp [article2107EstimatedPriceIncreasePayable] at paid
  rw [← paid]
  exact Nat.min_le_right _ _

def article2108AccountingRequired (priceBasedOnValue clientRequestedAccounting : Bool) :
    Bool :=
  priceBasedOnValue && clientRequestedAccounting

structure Article2108AccountingContents where
  accountsForWorkProgress : Bool
  accountsForServicesAlreadyRendered : Bool
  accountsForExpensesAlreadyIncurred : Bool
  deriving Repr

def Article2108AccountingContents.complies (facts : Article2108AccountingContents) : Bool :=
  facts.accountsForWorkProgress && facts.accountsForServicesAlreadyRendered &&
    facts.accountsForExpensesAlreadyIncurred

end QuebecLaw.Obligations
