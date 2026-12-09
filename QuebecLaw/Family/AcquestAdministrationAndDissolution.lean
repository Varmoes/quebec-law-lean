namespace QuebecLaw.Family

/-- Article 461 identifies the two estates over which each spouse normally has
administration, enjoyment and free disposal. Article 462 limits disposal. -/
inductive AcquestEstate where
  | privateProperty
  | acquests
  deriving DecidableEq

inductive AcquestPropertyPower where
  | administer
  | enjoy
  | dispose

def acquestPropertyPowerArt461 (ownedByActingSpouse : Prop)
    (_estate : AcquestEstate) (_power : AcquestPropertyPower) : Prop :=
  ownedByActingSpouse

structure GratuitousAcquestDisposal where
  estate : AcquestEstate
  interVivos : Prop
  gratuitous : Prop
  smallValue : Prop
  customaryPresent : Prop
  otherSpouseConsents : Prop
  consentCannotBeObtained : Prop
  refusalUnjustifiedInFamilyInterest : Prop
  courtAuthorized : Prop

/-- This gate states the additional restriction imposed by article 462. -/
def gratuitousDisposalPassesArt462 (facts : GratuitousAcquestDisposal) : Prop :=
  (facts.estate = .acquests ∧ facts.interVivos ∧ facts.gratuitous) →
    facts.smallValue ∨ facts.customaryPresent ∨ facts.otherSpouseConsents ∨
      (facts.courtAuthorized ∧
        (facts.consentCannotBeObtained ∨ facts.refusalUnjustifiedInFamilyInterest))

inductive AcquestDesignationInstrument where
  | insuranceOfPersons
  | retirementPension
  | otherAnnuity

inductive AcquestDesignationRole where
  | beneficiary
  | subrogatedHolder

/-- Article 463 preserves these designations against the disposal restriction
subject to the applicable family-patrimony rules. -/
def designationPreservedArt463 (_instrument : AcquestDesignationInstrument)
    (_role : AcquestDesignationRole) (familyPatrimonyRulesPermit : Prop) : Prop :=
  familyPatrimonyRulesPermit

def noPremiumCompensationArt463
    (sumsOrPremiumsPaidFromAcquests inFavourOfSpouseOrChildOfEither : Prop) : Prop :=
  sumsOrPremiumsPaidFromAcquests ∧ inFavourOfSpouseOrChildOfEither

def ownDebtBindsEstateArt464 (ownDebtIncurredBeforeOrDuringMarriage : Prop)
    (_estate : AcquestEstate) : Prop :=
  ownDebtIncurredBeforeOrDuringMarriage

def otherSpouseDebtExcludedArt464
    (regimeContinues debtIncurredByOtherSpouse exceptionUnder397Or398 : Prop) : Prop :=
  regimeContinues ∧ debtIncurredByOtherSpouse ∧ ¬ exceptionUnder397Or398

inductive AcquestDissolutionGround where
  | death
  | agreedChangeDuringMarriage
  | divorceJudgment
  | separationFromBedAndBoardJudgment
  | separationAsToPropertyJudgment
  | statutoryAbsence
  | nullityWithEffects
  deriving DecidableEq

/-- The event and application dates are caller-provided calendar day indices. -/
def dissolutionEffectsDateArt465 (ground : AcquestDissolutionGround)
    (eventDay applicationDay : Nat) (betweenSpouses : Bool) : Nat :=
  match ground with
  | .divorceJudgment | .separationFromBedAndBoardJudgment
  | .separationAsToPropertyJudgment | .nullityWithEffects =>
    if betweenSpouses then applicationDay else eventDay
  | .death | .agreedChangeDuringMarriage | .statutoryAbsence => eventDay

def cessationDateCanApplyArt466
    (regimeDissolved requestedBySpouseOrSuccessor courtOrdered betweenSpouses : Prop) : Prop :=
  regimeDissolved ∧ requestedBySpouseOrSuccessor ∧ courtOrdered ∧ betweenSpouses

def retainsPrivatePropertyArt467 (regimeDissolved : Prop) : Prop :=
  regimeDissolved

inductive AcquestPartitionElection where
  | accept
  | renounce

def electionAvailableArt467 (regimeDissolved : Prop)
    (_election : AcquestPartitionElection) : Prop :=
  regimeDissolved

inductive AcquestAcceptanceForm where
  | express
  | tacit

/-- Both forms can effect acceptance. Establishing the facts of either form is
separate from the interference restriction. -/
def acceptanceFormRecognizedArt468 (_form : AcquestAcceptanceForm) : Prop :=
  True

def interferenceBlocksReceiptArt468
    (managedOtherSpouseAcquestsAfterDissolution onlySimpleAdministration
      otherSpouseAcceptedPartitionOfInterferingSpouseAcquests : Prop) : Prop :=
  managedOtherSpouseAcquestsAfterDissolution ∧ ¬ onlySimpleAdministration ∧
    ¬ otherSpouseAcceptedPartitionOfInterferingSpouseAcquests

inductive AcquestRenunciationForm where
  | notarialActEnMinute
  | recordedJudicialDeclaration

/-- The deadline is the legally computed one-year deadline from dissolution,
and the entry date refers to the register of personal and movable real rights. -/
def renunciationRecordedInTimeArt469 (_form : AcquestRenunciationForm)
    (registerEntryDay : Option Nat) (deadline : Nat) : Prop :=
  ∃ day, registerEntryDay = some day ∧ day ≤ deadline

def deemedAcceptanceArt469 (today deadline : Nat) (registerEntryDay : Option Nat) : Prop :=
  deadline < today ∧ ¬ ∃ day, registerEntryDay = some day ∧ day ≤ deadline

def renouncedShareRemainsWithOtherSpouseArt470 (effectiveRenunciation : Prop) : Prop :=
  effectiveRenunciation

def creditorMayApplyArt470 (effectiveRenunciation prejudicesCreditorRights : Prop) : Prop :=
  effectiveRenunciation ∧ prejudicesCreditorRights

def creditorAcceptanceWithinLimitsArt470
    (courtDeclaredRenunciationInopposable acceptedInDebtorsPlace benefitsOnlyCreditors : Prop)
    (acceptedValue amountOfClaims : Nat) : Prop :=
  courtDeclaredRenunciationInopposable ∧ acceptedInDebtorsPlace ∧ benefitsOnlyCreditors ∧
    acceptedValue ≤ amountOfClaims

def shareForfeitedArt471 (misappropriatedAcquests concealedAcquests
    wastedOwnAcquests administeredOwnAcquestsInBadFaith : Prop) : Prop :=
  misappropriatedAcquests ∨ concealedAcquests ∨ wastedOwnAcquests ∨
    administeredOwnAcquestsInBadFaith

def electionIrrevocableArt472 (_election : AcquestPartitionElection) : Prop :=
  True

def renunciationMayBeAnnulledArt472 (lesion otherContractNullityGround : Prop) : Prop :=
  lesion ∨ otherContractNullityGround

def heirsMayElectArt473 (dissolvedByDeath survivingSpouseAcceptedDeceasedAcquests : Prop) :
    Prop :=
  dissolvedByDeath ∧ survivingSpouseAcceptedDeceasedAcquests

def liquidationRuleAppliesToHeirsArt473
    (heirsMayElect preferentialAward : Prop) : Prop :=
  heirsMayElect ∧ ¬ preferentialAward

def soleAcceptingHeirShareWithinLimitArt473
    (shareTaken shareIfAllAccepted : Nat) : Prop :=
  shareTaken ≤ shareIfAllAccepted

def survivorRenunciationOpposableArt473
    (dissolvedByDeath survivorEffectivelyRenounced creditorOfDeceasedSpouse : Prop) : Prop :=
  dissolvedByDeath ∧ survivorEffectivelyRenounced ∧ creditorOfDeceasedSpouse

/-- The deadline is the legally computed one-year deadline from death, and
the decedent's right to renounce must still have existed at death. -/
def heirsRenunciationTimelyArt474 (decedentCouldStillRenounceAtDeath : Prop)
    (deathDay registerEntryDay deadlineFromDeath : Nat) : Prop :=
  decedentCouldStillRenounceAtDeath ∧ deathDay ≤ registerEntryDay ∧
    registerEntryDay ≤ deadlineFromDeath

end QuebecLaw.Family
