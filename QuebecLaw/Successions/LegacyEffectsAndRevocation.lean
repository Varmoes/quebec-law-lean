namespace QuebecLaw.Successions

inductive WitnessLegacyRecipient where
  | testamentaryLiquidatorOrAdministrator (remuneration : Nat)
  | other

/-- Article 760. Returns the amount without effect under the witness rule.
    Witness status includes a supernumerary witness. -/
def witnessLegacyAmountWithoutEffect
    (recipient : WitnessLegacyRecipient) (actsAsWitness : Bool) (legacyAmount : Nat) : Nat :=
  if !actsAsWitness then 0
  else match recipient with
    | .testamentaryLiquidatorOrAdministrator remuneration => legacyAmount - remuneration
    | .other => legacyAmount

def otherWillProvisionsUnaffectedByWitnessLegacy : Bool := true

inductive CareSettingLegacyRecipient where
  | coveredCareOrLodgingRole
  | memberOfFosterFamily
  | other

/-- Article 761. The timing of care, services or residence is relative to the making of
    the legacy. The spouse or close-relative exception applies to the care-setting branch. -/
def legacyWithoutEffectUnderCareSettingRule
    (recipient : CareSettingLegacyRecipient)
    (receivingCareOrServicesThere residingWithFosterFamily spouseOrCloseRelative : Bool) :
    Bool :=
  match recipient with
  | .coveredCareOrLodgingRole => receivingCareOrServicesThere && !spouseOrCloseRelative
  | .memberOfFosterFamily => residingWithFosterFamily
  | .other => false

/-- Article 762. -/
def legacyOfAnothersPropertyWithoutEffect
    (propertyBelongsToAnother testatorIntendedHeirToProcureForParticularLegatee : Bool) :
    Bool :=
  propertyBelongsToAnother && !testatorIntendedHeirToProcureForParticularLegatee

/-- Article 763. Either form may apply to a will or a legacy. -/
inductive TestamentaryRevocationMode where
  | express
  | tacit

inductive SpousalLegacyTerminatingEvent where
  | divorce
  | civilUnionDissolution
  | marriageOrCivilUnionDeclaredNull (bothSpousesAlive : Bool)
  | other

/-- Article 764. The intention to preserve the benefit must be testamentary. -/
def premadeSpousalLegacyRevoked
    (event : SpousalLegacyTerminatingEvent) (legacyToSpouseMadeBeforeEvent
      testamentaryIntentToBenefitSpouseDespiteEvent : Bool) : Bool :=
  legacyToSpouseMadeBeforeEvent && !testamentaryIntentToBenefitSpouseDespiteEvent &&
    match event with
    | .divorce | .civilUnionDissolution => true
    | .marriageOrCivilUnionDeclaredNull bothAlive => bothAlive
    | .other => false

def spousalLiquidatorDesignationRevokedWithLegacy
    (spousalLegacyRevoked spousalDesignationExists : Bool) : Bool :=
  spousalLegacyRevoked && spousalDesignationExists

/-- Article 765. The revocation need not specifically identify the revoked instrument. -/
def subsequentWillExpresslyRevokes
    (subsequentWill explicitlyDeclaresChangeOfIntention : Bool) : Bool :=
  subsequentWill && explicitlyDeclaresChangeOfIntention

inductive RevokingWillForm where
  | notarial
  | holograph
  | witnessed
  deriving DecidableEq

/-- Article 766. The forms need not match. -/
def earlierAndLaterWillMustHaveSameFormForRevocation : Bool := false

inductive PhysicalWillInterference where
  | destruction
  | tearing
  | erasure
  | other

def RevokingWillForm.supportsPhysicalRevocation : RevokingWillForm → Bool
  | .notarial => false
  | _ => true

/-- Article 767. The deliberate conduct may be that of the testator or on their instructions. -/
def physicalInterferenceRevokesWill (form : RevokingWillForm)
    (conduct : PhysicalWillInterference) (deliberateByTestatorOrOnInstructionsProved : Bool) :
    Bool :=
  form.supportsPhysicalRevocation && deliberateByTestatorOrOnInstructionsProved &&
    match conduct with
    | .other => false
    | _ => true

def erasureRevokesLegacy (form : RevokingWillForm)
    (legacyProvisionErased deliberateByTestatorOrOnInstructionsProved : Bool) : Bool :=
  form.supportsPhysicalRevocation && legacyProvisionErased &&
    deliberateByTestatorOrOnInstructionsProved

def knownDestructionOrLossRevokesWill
    (destructionOrLossKnownToTestator testatorCouldReplaceWill : Bool) : Bool :=
  destructionOrLossKnownToTestator && testatorCouldReplaceWill

/-- Article 768. Applies to the inconsistent extent, even if the new provision lapses. -/
def subsequentProvisionTacitlyRevokesInconsistentPart
    (subsequentTestamentaryProvision inconsistentPart : Bool) : Bool :=
  subsequentTestamentaryProvision && inconsistentPart

inductive BequeathedPropertyAlienation where
  | ordinary
  | underResolutiveCondition
  | exchange
  | forced (annulled : Bool)

/-- Article 769. Applies only to the alienated property or portion. -/
def alienatedBequestRevoked
    (alienation : BequeathedPropertyAlienation)
    (testatorProvidedOtherwise propertyReturned contraryIntentionProved : Bool) : Bool :=
  !testatorProvidedOtherwise && !(propertyReturned && contraryIntentionProved) &&
    match alienation with
    | .forced annulled => !annulled
    | _ => true

/-- Article 770. -/
def originalTestamentaryProvisionRevives
    (_revocationMode : TestamentaryRevocationMode)
    (earlierRevocationRevoked contraryIntentionManifested apparentFromCircumstances : Bool) :
    Bool :=
  earlierRevocationRevoked && (contraryIntentionManifested || apparentFromCircumstances)

structure LegacyChargeCourtReview where
  affectedHeirOrParticularLegatee : Bool
  circumstancesUnforeseeableAtAcceptance : Bool
  executionImpossibleOrTooBurdensome : Bool
  interestedPersonsHeard : Bool
  legacyValueConsidered : Bool
  testatorsIntentionConsidered : Bool
  circumstancesConsidered : Bool

/-- Article 771. Eligibility for discretionary revocation or modification of the charge. -/
def LegacyChargeCourtReview.courtMayRevokeOrModify (facts : LegacyChargeCourtReview) : Bool :=
  facts.affectedHeirOrParticularLegatee && facts.circumstancesUnforeseeableAtAcceptance &&
    facts.executionImpossibleOrTooBurdensome && facts.interestedPersonsHeard &&
    facts.legacyValueConsidered && facts.testatorsIntentionConsidered && facts.circumstancesConsidered

end QuebecLaw.Successions
