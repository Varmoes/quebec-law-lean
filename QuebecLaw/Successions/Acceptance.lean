namespace QuebecLaw.Successions

/-- Evaluate separately for each heir, using their option period for the deceased successor’s estate. -/
def article635HeirMayExerciseTransmittedOption
    (successorDiedBeforeOpting heirWithinOwnOptionPeriod : Bool) : Bool :=
  successorDiedBeforeOpting && heirWithinOwnOptionPeriod

/-- The coheirs are heirs of the deceased successor whose option was transmitted. -/
def article635RenouncedShareAccruesToCoheirs
    (transmittedOption heirRenounced coheirsExist : Bool) : Bool :=
  transmittedOption && heirRenounced && coheirsExist

/-- Checks grounds and timing for seeking annulment of the option already exercised. -/
def article636OptionAnnulmentRequirementsMet
    (recognizedContractNullityGround withinApplicablePeriod : Bool) : Bool :=
  recognizedContractNullityGround && withinApplicablePeriod

inductive SuccessionAcceptanceBasis where
  | expressAssumptionOfHeirship
  | actNecessarilyImplyingAcceptance
  | byOperationOfLaw
  | other
  deriving Repr, DecidableEq

def article637AcceptanceEstablished (basis : SuccessionAcceptanceBasis) : Bool :=
  basis != .other

inductive ProtectedSuccessorRenunciation where
  | unemancipatedMinorAdultUnderTutorshipOrAbsentee
      (representativeActed councilAuthorized : Bool)
  | emancipatedMinor (minorActed assistedByTutor : Bool)
  | adultUnderProtectionMandate (mandataryActed : Bool)
  deriving Repr, DecidableEq

def article638DeemedAccepted (renunciation : ProtectedSuccessorRenunciation)
    (renunciationWithinOptionPeriod : Bool) : Bool :=
  let properlyMade := match renunciation with
    | .unemancipatedMinorAdultUnderTutorshipOrAbsentee represented authorized =>
        represented && authorized
    | .emancipatedMinor acted assisted => acted && assisted
    | .adultUnderProtectionMandate acted => acted
  !(renunciationWithinOptionPeriod && properlyMade)

def article638ProtectedSuccessorDebtCeiling (propertyValueReceived : Nat) : Nat :=
  propertyValueReceived

def article639AcceptanceFollows
    (exemptedLiquidatorFromInventory mixedSuccessionAndPersonalPropertyAfterDeath : Bool) :
    Bool :=
  exemptedLiquidatorFromInventory || mixedSuccessionAndPersonalPropertyAfterDeath

def article640AcceptancePresumed (knewLiquidatorRefusedOrNeglectedInventory
    successorMadeInventoryOrSoughtOrderOrReplacementInTime
    sixtyDaysAfterSixMonthDeliberationPeriodElapsed : Bool) : Bool :=
  knewLiquidatorRefusedOrNeglectedInventory &&
    !successorMadeInventoryOrSoughtOrderOrReplacementInTime &&
    sixtyDaysAfterSixMonthDeliberationPeriodElapsed

/-- A directed renunciation names one or more coheirs. Onerous renunciation is an independent ground. -/
def article641AcceptanceFollows (transferredSuccessionRights directedRenunciationInFavourOfCoheirs
    renunciationByOnerousTitle : Bool) : Bool :=
  transferredSuccessionRights || directedRenunciationInFavourOfCoheirs || renunciationByOnerousTitle

inductive SuccessionPreservationAct where
  | purelyConservatory
  | supervisionOrProvisionalAdministration
  | necessaryInExceptionalCircumstancesInSuccessionInterest
  | other
  deriving Repr, DecidableEq

def article642ActAloneDoesNotEntailAcceptance (act : SuccessionPreservationAct) : Bool :=
  act != .other

def article643DistributionAloneDoesNotEntailAcceptance
    (statutoryPersonalItems unanimousSuccessorAgreement : Bool) : Bool :=
  statutoryPersonalItems && unanimousSuccessorAgreement

def article643BurialSiteTransferAloneDoesNotEntailAcceptance
    (acceptedTransmissionOfSiteForBodyOrAshes : Bool) : Bool :=
  acceptedTransmissionOfSiteForBodyOrAshes

def article643_1RemittanceAloneDoesNotEntailAcceptance
    (remittanceQualifiesUnderStatute exceedsSurvivingCoHoldersShare : Bool) : Bool :=
  remittanceQualifiesUnderStatute && exceedsSurvivingCoHoldersShare

inductive SuccessionAssetDisposition where
  | agreedSaleOfPerishableProperty
  | giftToCharityOrDistributionToSuccessors (perishableAndNoTimelyBuyer : Bool)
  | alienationOfExpensiveToPreserveOrRapidlyDepreciatingProperty
  | other
  deriving Repr, DecidableEq

/-- Qualifying acts are performed as administrator of the property of others. -/
def article644DispositionWithoutImpliedAcceptance (beforeLiquidatorDesignated : Bool)
    (action : SuccessionAssetDisposition) : Bool :=
  beforeLiquidatorDesignated &&
    match action with
    | .agreedSaleOfPerishableProperty | .alienationOfExpensiveToPreserveOrRapidlyDepreciatingProperty =>
      true
    | .giftToCharityOrDistributionToSuccessors noBuyer => noBuyer
    | .other => false

def article645AcceptanceConfirmsTransmissionAtDeath (acceptanceEstablished : Bool) : Bool :=
  acceptanceEstablished

end QuebecLaw.Successions
