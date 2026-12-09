namespace QuebecLaw.Obligations

inductive Article1809Renunciation where
  | rightNotYetAcquired
  | unconditionalSuccessionOrLegacyRenunciation
  | other
  deriving Repr, DecidableEq

def Article1809Renunciation.excludedFromGifts (act : Article1809Renunciation) : Bool :=
  match act with
  | .rightNotYetAcquired | .unconditionalSuccessionOrLegacyRenunciation => true
  | .other => false

/-- Gift portion of a remunerative gift or a gift with a charge, in a common unit. -/
def article1810GiftPortion (totalValue remunerationOrChargeValue : Nat) : Nat :=
  totalValue - remunerationOrChargeValue

/-- The gift chapter applies to an indirect or disguised gift, except as to its form. -/
def article1811ChapterAppliesExceptAsToForm (indirectOrDisguisedGift : Bool) : Bool :=
  indirectOrDisguisedGift

/-- A broken promise of gift may give rise to reliance damages rather than transfer of the gift. -/
def article1812RelianceDamages (promisorFailedToFulfil : Bool)
    (benefitsGranted expensesIncurredInConsiderationOfPromise : Nat) : Option Nat :=
  if promisorFailedToFulfil then
    some (benefitsGranted + expensesIncurredInConsiderationOfPromise)
  else none

/--
The limit for a minor or person under tutorship or a protection mandate.
Any permission afforded by the applicable special rules is separately classified.
-/
def article1813ProtectedDonorMayGive (littleValueOrCustomary
    permittedUnderApplicableMandateMarriageOrCivilUnionRules : Bool) : Bool :=
  littleValueOrCustomary || permittedUnderApplicableMandateMarriageOrCivilUnionRules

inductive Article1814Donee where
  | minor
  | conceivedChildNotYetBorn
  | adultUnderTutorship
  | adultUnderProtectionMandate
  deriving Repr, DecidableEq

inductive Article1814AcceptanceActor where
  | doneeActingAlone
  | dulyAuthorizedParent
  | tutor
  | mandatary
  deriving Repr, DecidableEq

inductive Article1814AcceptanceEffect where
  | mayAccept
  | mayAcceptSubjectToLiveAndViableBirth
  | unavailableUnderThisRule
  deriving Repr, DecidableEq

def article1814AcceptanceEffect (donee : Article1814Donee) (actor : Article1814AcceptanceActor)
    (littleValueOrCustomary : Bool) : Article1814AcceptanceEffect :=
  match donee, actor with
  | .conceivedChildNotYetBorn, .dulyAuthorizedParent | .conceivedChildNotYetBorn, .tutor =>
    .mayAcceptSubjectToLiveAndViableBirth
  | .minor, .dulyAuthorizedParent | .minor, .tutor | .adultUnderTutorship, .tutor |
    .adultUnderProtectionMandate, .mandatary => .mayAccept
  | .minor, .doneeActingAlone | .adultUnderTutorship, .doneeActingAlone |
    .adultUnderProtectionMandate, .doneeActingAlone =>
    if littleValueOrCustomary then .mayAccept else .unavailableUnderThisRule
  | _, _ => .unavailableUnderThisRule

/-- The caller supplies the required title or authority to make this gift. -/
def article1816GiftNull (meetsApplicableOwnershipAndAuthorityRequirements
    expresslyUndertookToAcquire : Bool) : Bool :=
  !meetsApplicableOwnershipAndAuthorityRequirements && !expresslyUndertookToAcquire

inductive Article1817DoneeRelation where
  | qualifyingFacilityRole (isSpouseOrCloseRelative : Bool)
  | fosterFamilyMember
  | other
  deriving Repr, DecidableEq

/-- The timing fact refers to care/services or residence in foster care, respectively. -/
def article1817GiftWithoutEffect (relation : Article1817DoneeRelation)
    (duringCareServicesOrFosterResidence : Bool) : Bool :=
  duringCareServicesOrFosterResidence && match relation with
    | .qualifyingFacilityRole spouseOrRelative => !spouseOrRelative
    | .fosterFamilyMember => true
    | .other => false

inductive GiftPropertyTime where
  | present
  | future
  deriving Repr, DecidableEq

/-- Apply separately to each component of a gift that mixes present and future property. -/
def GiftPropertyTime.deemedMortisCausaUnderArticle1818 (property : GiftPropertyTime) : Bool :=
  match property with
  | .present => false
  | .future => true

/-- The statutory exceptions to nullity of a gift mortis causa. -/
def article1819MortisCausaGiftNull (madeByMarriageOrCivilUnionContract
    canBeUpheldAsLegacy : Bool) : Bool :=
  !madeByMarriageOrCivilUnionContract && !canBeUpheldAsLegacy

structure Article1820IllnessGiftFacts where
  giftMadeDuringDeemedMortalIllness : Bool
  circumstancesTendToValidate : Bool
  donorRecovered : Bool
  peaceablePossessionLeftToDoneeForThreeYears : Bool
  deriving Repr

def Article1820IllnessGiftFacts.nullAsMortisCausa (facts : Article1820IllnessGiftFacts) : Bool :=
  facts.giftMadeDuringDeemedMortalIllness && !facts.circumstancesTendToValidate &&
    !(facts.donorRecovered && facts.peaceablePossessionLeftToDoneeForThreeYears)

end QuebecLaw.Obligations
