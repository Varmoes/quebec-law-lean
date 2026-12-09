namespace QuebecLaw.Obligations

/--
The assessment supplies the amount needed for a support annuity over the
contractual duration, by consensus of the seizing creditor, debtor and
annuitant or by the court if they disagree.
-/
def article2378UnseizableCapital (payableToAnnuitantAndSubstitute
    capitalStillAppropriatedToAnnuity : Bool)
    (accumulatedCapital assessedSupportCapital : Nat) : Nat :=
  if payableToAnnuitantAndSubstitute && capitalStillAppropriatedToAnnuity then
    min accumulatedCapital assessedSupportCapital
  else 0

theorem article2378_unseizableCapitalLeAccumulated (payable appropriated : Bool)
    (capital support : Nat) :
    article2378UnseizableCapital payable appropriated capital support ≤ capital := by
  unfold article2378UnseizableCapital
  split
  · exact Nat.min_le_left _ _
  · exact Nat.zero_le _

inductive Article2379DesignationRegime where
  | stipulationForAnother
  | adaptedInsuranceBeneficiaryAndSubrogatedPolicyholderRules
  | notClassifiedUnderThisArticle
  deriving Repr, DecidableEq

def article2379DesignationRegime (offeredByInsurerOrUnderRetirementPlan
    annuitantFurnishedAnnuityCapital : Bool) : Article2379DesignationRegime :=
  if offeredByInsurerOrUnderRetirementPlan then .adaptedInsuranceBeneficiaryAndSubrogatedPolicyholderRules
  else if annuitantFurnishedAnnuityCapital then .notClassifiedUnderThisArticle
  else .stipulationForAnother

inductive Article2380Continuation where
  | stipulatedForSurvivingJointAnnuitants
  | presumedForSurvivingSpouse
  | notEstablishedUnderThisArticle
  deriving Repr, DecidableEq

/-- Inputs refer to a life annuity after one annuitant has died. -/
def article2380Continuation (jointLifeAnnuityWithSurvivalStipulation
    lifeAnnuityForSpousesWithSurvivor : Bool) : Article2380Continuation :=
  if jointLifeAnnuityWithSurvivalStipulation then .stipulatedForSurvivingJointAnnuitants
  else if lifeAnnuityForSpousesWithSurvivor then .presumedForSurvivingSpouse
  else .notEstablishedUnderThisArticle

structure Article2381AnnuityFraction where
  numerator : Nat
  denominator : Nat
  deriving Repr, DecidableEq

/-- A non-advance installment's amount is prorated by days lived in the payment period. -/
def article2381ProratedAmount (installmentAmount daysLivedInPeriod periodDays : Nat) :
    Option Article2381AnnuityFraction :=
  if periodDays = 0 ∨ periodDays < daysLivedInPeriod then none
  else some ⟨installmentAmount * daysLivedInPeriod, periodDays⟩

def article2381MayDemandOrdinaryPayment (provedExistenceOfMeasuringLife : Bool) : Bool :=
  provedExistenceOfMeasuringLife

def article2381AdvancePaymentVested (advancePaymentStipulated scheduledPaymentDayReached :
    Bool) : Bool :=
  advancePaymentStipulated && scheduledPaymentDayReached

structure Article2382PaymentPeriodFacts where
  dueAtEndOfPeriod : Bool
  periodDoesNotExceedOneYear : Bool
  computedFromRequiredStartOfAnnuity : Bool
  deriving Repr

/-- Checks the ordinary end-of-period schedule, distinct from a stipulated advance. -/
def Article2382PaymentPeriodFacts.complies (facts : Article2382PaymentPeriodFacts) : Bool :=
  facts.dueAtEndOfPeriod && facts.periodDoesNotExceedOneYear &&
    facts.computedFromRequiredStartOfAnnuity

/-- Repaying capital and waiving recovery of paid installments cannot end the annuity. -/
def article2383CapitalOfferReleasesDebtor : Bool :=
  false

inductive Article2384SubstitutionRoute where
  | debtorReplacement (authorizedInsurer annuityValuePaidToInsurer : Bool)
  | immovableOwnerSecurityReplacement (authorizedInsurer offeredSubstituteSecurity : Bool)
  deriving Repr

def Article2384SubstitutionRoute.requirementsMet (route : Article2384SubstitutionRoute) : Bool :=
  match route with
  | .debtorReplacement authorized paid => authorized && paid
  | .immovableOwnerSecurityReplacement authorized offered => authorized && offered

inductive Article2384AnnuitantResponse where
  | objectToSubstitutionAsSuch
  | requirePurchaseWithDifferentInsurer
  | contestDeterminedCapitalValue
  | contestResultingAnnuityValue
  deriving Repr, DecidableEq

def Article2384AnnuitantResponse.allowed (response : Article2384AnnuitantResponse) : Bool :=
  response != .objectToSubstitutionAsSuch

structure Article2385SubstitutionEffects where
  debtorOrImmovableOwnerReleased : Bool
  insurerBoundToAnnuitant : Bool
  applicableHypothecExtinguished : Bool
  deriving Repr, DecidableEq

def article2385SubstitutionEffects (validSubstitution requiredCapitalPaid
    hypothecExtinctionApplicable : Bool) : Article2385SubstitutionEffects :=
  let effective := validSubstitution && requiredCapitalPaid
  ⟨effective, effective, effective && hypothecExtinctionApplicable⟩

inductive Article2386NonpaymentRemedy where
  | demandAmountOwing
  | seizeAndSellDebtorProperty
  | seekConsentOrOrderToUseSufficientSaleProceeds
  | requireReplacementByAuthorizedInsurer
  | demandCapitalOnNonpaymentAlone
  deriving Repr, DecidableEq

def Article2386NonpaymentRemedy.availableUnderNonpaymentRule
    (remedy : Article2386NonpaymentRemedy) : Bool :=
  remedy != .demandCapitalOnNonpaymentAlone

def article2386MayDemandCapital (debtorInsolvent debtorBankrupt
    debtorReducedSecurityWithoutAnnuitantConsent : Bool) : Bool :=
  debtorInsolvent || debtorBankrupt || debtorReducedSecurityWithoutAnnuitantConsent

/-- The annuitant cannot insist that a covered judicial sale remain subject to the annuity. -/
def article2387MayRequireSaleSubjectToAnnuity : Bool :=
  false

def article2387MayRequireSurety (hypothecSecuresAnnuityOnPropertyForJudicialSale
    hypothecRanksFirst : Bool) : Bool :=
  hypothecSecuresAnnuityOnPropertyForJudicialSale && hypothecRanksFirst

/-- If required surety is not furnished, payment of capital at distribution is subject to rank. -/
def article2387CapitalDueAccordingToRankAtDistribution (requiredSuretyNotFurnished : Bool) :
    Bool :=
  requiredSuretyNotFurnished

/-- Supply an assessed cost to acquire an equivalent annuity from an authorized insurer. -/
def article2388CapitalValue (equivalentAuthorizedInsurerAnnuityCost : Nat) : Nat :=
  equivalentAuthorizedInsurerAnnuityCost

end QuebecLaw.Obligations
