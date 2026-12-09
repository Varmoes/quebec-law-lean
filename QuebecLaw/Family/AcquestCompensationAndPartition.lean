namespace QuebecLaw.Family

inductive AcquestPartitionMass where
  | privateProperty
  | acquests
  deriving Repr, DecidableEq

def article475MassesForAcceptedPartition (partitionAccepted : Bool) :
    List AcquestPartitionMass :=
  if partitionAccepted then [.privateProperty, .acquests] else []

structure AcquestCompensationStatement where
  privatePropertyOwesAcquests : Nat
  acquestsOwePrivateProperty : Nat
  deriving Repr, DecidableEq

/-- Each supplied amount is the assessed enrichment of the paying mass to the other's detriment. -/
def article475CompensationStatement (partitionAccepted : Bool)
    (privatePropertyEnrichment acquestEnrichment : Nat) : Option AcquestCompensationStatement :=
  if partitionAccepted then some ⟨privatePropertyEnrichment, acquestEnrichment⟩
  else none

inductive AcquestValuationDate where
  | dissolution
  | liquidation
  | alienationDuringRegime
  deriving Repr, DecidableEq

structure CompensationValuationDates where
  propertyCondition : AcquestValuationDate
  propertyValue : AcquestValuationDate
  enrichment : AcquestValuationDate
  deriving Repr, DecidableEq

def article476ValuationDates (acquiredOrImprovedPropertyAlienatedDuringRegime : Bool) :
    CompensationValuationDates :=
  ⟨.dissolution, .liquidation,
    if acquiredOrImprovedPropertyAlienatedDuringRegime then .alienationDuringRegime
    else .dissolution⟩

def article477NoCompensationForDisbursement
    (necessaryOrUsefulForMaintenanceOrPreservation : Bool) : Bool :=
  necessaryOrUsefulForMaintenanceOrPreservation

def article478CompensationAsIfPaidWithAcquests
    (debtIncurredForPrivatePropertyBenefit debtUnpaid : Bool) : Bool :=
  debtIncurredForPrivatePropertyBenefit && debtUnpaid

def article479FinePaymentGivesRiseToCompensation
    (fineImposedByLaw paidWithAcquests : Bool) : Bool :=
  fineImposedByLaw && paidWithAcquests

inductive AcquestCompensationSettlement where
  | returnToAcquestsByTakingLessInValueOrWithPrivateProperty (amount : Nat)
  | removeAssetsFromAcquestsUpToAmount (amount : Nat)
  | noNetTransfer
  deriving Repr, DecidableEq

def AcquestCompensationStatement.article480Settlement
    (statement : AcquestCompensationStatement) : AcquestCompensationSettlement :=
  if statement.acquestsOwePrivateProperty < statement.privatePropertyOwesAcquests then
    .returnToAcquestsByTakingLessInValueOrWithPrivateProperty
      (statement.privatePropertyOwesAcquests - statement.acquestsOwePrivateProperty)
  else if statement.privatePropertyOwesAcquests < statement.acquestsOwePrivateProperty then
    .removeAssetsFromAcquestsUpToAmount
      (statement.acquestsOwePrivateProperty - statement.privatePropertyOwesAcquests)
  else .noNetTransfer

/-- An exact numerator and denominator for either spouse's share, before rounding.
The input is the net value after settlement of compensation. -/
def article481EachSpousesShare (netAcquestValueAfterSettlement : Nat) : Nat × Nat :=
  (netAcquestValueAfterSettlement, 2)

inductive AcquestPortionPaymentMethod where
  | money
  | givingInPayment
  deriving Repr, DecidableEq

def article481PaymentMethods : List AcquestPortionPaymentMethod :=
  [.money, .givingInPayment]

/-- The holder's death or absence must have caused dissolution, and any equalizing
sum is payable as a lump sum or by instalments. -/
def article482SurvivingOrPresentSpouseMayRequireProperty
    (dissolutionResultsFromHolderDeathOrAbsence familyResidenceHouseholdMovableOrOtherFamilyProperty
      propertyIsAcquestOrPartOfFamilyPatrimony satisfiesAnyEqualizingPaymentCondition : Bool) :
    Bool :=
  dissolutionResultsFromHolderDeathOrAbsence &&
    familyResidenceHouseholdMovableOrOtherFamilyProperty &&
    propertyIsAcquestOrPartOfFamilyPatrimony && satisfiesAnyEqualizingPaymentCondition

def article482CourtFixesSecurityAndPayment
    (equalizingSumRequired noAgreementOnPayment : Bool) : Bool :=
  equalizingSumRequired && noAgreementOnPayment

inductive AcquestValuationDecision where
  | valuationAgreed
  | expertsDesignatedByParties
  | expertsDesignatedByCourt
  deriving Repr, DecidableEq

def article483ValuationDecision (partiesAgreeOnValue theyDesignateExperts : Bool) :
    AcquestValuationDecision :=
  if partiesAgreeOnValue then .valuationAgreed
  else if theyDesignateExperts then .expertsDesignatedByParties
  else .expertsDesignatedByCourt

inductive PreExistingCreditorAcquestRecourse where
  | againstWholeDebtorsPatrimony
  | againstDebtorSpouseOnly
  | mayAlsoPursueOtherSpouseUpToAcquestsReceived (limit : Nat)
  deriving Repr, DecidableEq

/-- Applies to a pre-existing creditor. The discussion input refers to prior
discussion of the debtor's property. -/
def article484CreditorRecourse (partitionMade claimAccountedFor debtorPropertyDiscussed : Bool)
    (acquestPortionReceivedFromDebtor : Nat) : PreExistingCreditorAcquestRecourse :=
  if !partitionMade then .againstWholeDebtorsPatrimony
  else if !claimAccountedFor && debtorPropertyDiscussed then
    .mayAlsoPursueOtherSpouseUpToAcquestsReceived acquestPortionReceivedFromDebtor
  else .againstDebtorSpouseOnly

/-- The amount is what the claiming spouse would have received had the claim been paid before partition. -/
def article484InterspousalRemedyAmount (recourseAgainstOtherSpouseApplies : Bool)
    (assessedAmount : Nat) : Option Nat :=
  if recourseAgainstOtherSpouseApplies then some assessedAmount else none

end QuebecLaw.Family
