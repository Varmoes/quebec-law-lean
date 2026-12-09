namespace QuebecLaw.Obligations

inductive WorkmanshipDiscovery where
  | existingAtAcceptance
  | discoveredWithinYear
  | neitherExistingAtAcceptanceNorDiscoveredWithinYear
  deriving Repr, DecidableEq

inductive WorkmanshipParticipant where
  | qualifyingProfessionalDirectedOrSupervised
  | subcontractorPerformed
  | other
  deriving Repr, DecidableEq

/-- Whether the participant comes within the one-year joint warranty for this workmanship. -/
def article2120WithinJointWarranty
    (participant : WorkmanshipParticipant) (discovery : WorkmanshipDiscovery) : Bool :=
  participant != .other && discovery != .neitherExistingAtAcceptanceNorDiscoveredWithinYear

/-- Applies to architects, engineers and professional technologists. -/
def article2121NonsupervisingProfessionalLiability
    (neitherDirectedNorSupervised lossFromDefectOrErrorInSuppliedPlansOrOpinion : Bool) : Bool :=
  neitherDirectedNorSupervised && lossFromDefectOrErrorInSuppliedPlansOrOpinion

def article2122PartialPaymentPermitted
    (workOngoing agreed qualifyingAdvanceStatementGiven : Bool) : Bool :=
  workOngoing && agreed && qualifyingAdvanceStatementGiven

structure WorkClaimRetentionFacts where
  workerClaims : Nat
  qualifyingOtherClaims : Nat
  otherwisePayablePrice : Nat
  atTimeOfPayment : Bool
  acquittanceCoversAllClaims : Bool
  sufficientSecurityCoversAllClaims : Bool
  deriving Repr

/-- Amounts are assessed after any partial acquittance or security.
Other claims require a legal hypothec, notice and qualifying post-notice performance. -/
def article2123MaximumRetention (facts : WorkClaimRetentionFacts) : Nat :=
  if !facts.atTimeOfPayment || facts.acquittanceCoversAllClaims || facts.sufficientSecurityCoversAllClaims then 0
  else min facts.otherwisePayablePrice (facts.workerClaims + facts.qualifyingOtherClaims)

/-- For this chapter, including sales made after completion. -/
def article2124DeveloperTreatedAsContractor
    (developerSellsWorkBuiltOrCausedToBeBuilt : Bool) : Bool :=
  developerSellsWorkBuiltOrCausedToBeBuilt

inductive EnterpriseClientResiliationStage where
  | beforeWorkOrServices
  | workOrServicesUnderway
  deriving Repr, DecidableEq

def article2125ClientMayResiliate (_stage : EnterpriseClientResiliationStage) : Bool :=
  true

def article2126ProviderMayResiliate (seriousReason inopportuneMoment : Bool) : Bool :=
  seriousReason && !inopportuneMoment

def article2126ProviderOwesReparation
    (seriousReason inopportuneMoment injuryCausedByResiliation : Bool) : Bool :=
  !article2126ProviderMayResiliate seriousReason inopportuneMoment && injuryCausedByResiliation

def article2126ImmediatePreventionRequired (providerResiliates : Bool) : Bool :=
  providerResiliates

def article2127ClientDeathTerminates (deathMakesPerformanceImpossibleOrUseless : Bool) : Bool :=
  deathMakesPerformanceImpossibleOrUseless

def article2128ClientMayResiliate
    (providerDiedOrIncapacitated chosenForPersonalQualities successorCanAdequatelyContinue :
      Bool) : Bool :=
  providerDiedOrIncapacitated && (chosenForPersonalQualities || !successorCanAdequatelyContinue)

structure EnterpriseResiliationValuation where
  eligibleActualCosts : Nat
  eligibleWorkValue : Nat
  eligibleSuppliedPropertyValue : Nat
  propertyCanBeDeliveredAndUsed : Bool
  advancesPaid : Nat
  deriving Repr

/-- Input amounts reflect eligible expenses and work through the relevant cutoff, assessed
in proportion to the agreed price without double counting. -/
def EnterpriseResiliationValuation.article2129AmountEarned
    (facts : EnterpriseResiliationValuation) : Nat :=
  facts.eligibleActualCosts + facts.eligibleWorkValue +
    (if facts.propertyCanBeDeliveredAndUsed then facts.eligibleSuppliedPropertyValue else 0)

/-- Balance owed by client, then excess advances repayable by the provider.
Either party’s liability for other injury is assessed separately. -/
def EnterpriseResiliationValuation.article2129Balance
    (facts : EnterpriseResiliationValuation) : Nat × Nat :=
  let earned := facts.article2129AmountEarned
  (earned - facts.advancesPaid, facts.advancesPaid - earned)

end QuebecLaw.Obligations
