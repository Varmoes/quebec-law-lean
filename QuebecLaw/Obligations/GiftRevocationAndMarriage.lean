import QuebecLaw.Obligations.SpecialSalesExchangeAndDation

namespace QuebecLaw.Obligations

inductive Article1831GiftStipulation where
  | charge
  | stipulationForThirdPerson
  deriving Repr, DecidableEq

def article1831PermittedStipulations : List Article1831GiftStipulation :=
  [.charge, .stipulationForThirdPerson]

/-- A deceased beneficiary's share accrues to survivors when the charge specifies no shares. -/
def article1832Accretion (chargeForSeveralBeneficiaries beneficiaryDied
    survivingCoBeneficiariesExist respectiveSharesDetermined : Bool) : Bool :=
  chargeForSeveralBeneficiaries && beneficiaryDied && survivingCoBeneficiariesExist &&
    !respectiveSharesDetermined

def article1833DoneePersonallyLiable (chargeEncumbersGiftProperty : Bool) : Bool :=
  chargeEncumbersGiftProperty

/--
This checks grounds for a court to vary or revoke a charge. The court still
considers the gift's value, the donor's intention and the circumstances.
-/
def article1834GroundToVaryOrRevokeCharge (burdenResultedFromCircumstancesUnforeseeableAtAcceptance
    chargeBecameImpossible chargeBecameTooBurdensome : Bool) : Bool :=
  burdenResultedFromCircumstancesUnforeseeableAtAcceptance &&
    (chargeBecameImpossible || chargeBecameTooBurdensome)

inductive Article1835ChargeBenefit where
  | donee
  | designatedOtherBeneficiary
  deriving Repr, DecidableEq

def article1835Benefit (thirdPersonChargeRevokedOrLapsed otherBeneficiaryDesignated : Bool) :
    Option Article1835ChargeBenefit :=
  if thirdPersonChargeRevokedOrLapsed then
    some (if otherBeneficiaryDesignated then .designatedOtherBeneficiary else .donee)
  else none

/-- The classified conduct accounts for the gift, the parties' faculties and circumstances. -/
def article1836IngratitudeGround (kind : GiftKind)
    (doneesConductTowardDonorSeriouslyReprehensible : Bool) : Bool :=
  decide (kind = .interVivos) && doneesConductTowardDonorSeriouslyReprehensible

inductive Article1837Claimant where
  | donor (filedWithinYearOfApplicableGroundOrKnowledge : Bool)
  | donorsHeirs (donorDiedDuringOriginalFilingPeriod filedWithinYearOfDeath : Bool)
  deriving Repr, DecidableEq

/-- This checks lifetime and classified filing periods, rather than computing calendar dates. -/
def article1837MayBring (claimant : Article1837Claimant) (doneeAliveWhenActionBrought : Bool) :
    Bool :=
  doneeAliveWhenActionBrought && match claimant with
    | .donor timely => timely
    | .donorsHeirs deathDuringOriginalPeriod timely => deathDuringOriginalPeriod && timely

inductive Article1838RevocationEffect where
  | restoreWhatWasReceivedUnderRestitutionRules
  | extinguishContractualChargesProspectively
  deriving Repr, DecidableEq

def article1838RevocationEffects (giftRevoked : Bool) : List Article1838RevocationEffect :=
  if giftRevoked then
    [.restoreWhatWasReceivedUnderRestitutionRules, .extinguishContractualChargesProspectively]
  else []

/-- A marriage or civil union contract must take effect for either form of gift to be valid. -/
def article1839MeetsEffectiveContractRequirement (_kind : GiftKind)
    (marriageOrCivilUnionContractTakesEffect : Bool) : Bool :=
  marriageOrCivilUnionContractTakesEffect

inductive Article1840ChildBirthStatus where
  | notYetBorn
  | bornAliveAndViable
  | notBornAliveAndViable
  deriving Repr, DecidableEq

inductive Article1840PersonRelation where
  | futureSpouse
  | spouse
  | respectiveOrCommonChild (birthStatus : Article1840ChildBirthStatus)
  | other
  deriving Repr, DecidableEq

inductive Article1840Eligibility where
  | eligible
  | contingentOnLiveAndViableBirth
  | ineligible
  deriving Repr, DecidableEq

/-- The donor's relation is immaterial to the inter vivos rule. -/
def Article1840PersonRelation.interVivosDoneeEligibility (relation : Article1840PersonRelation) :
    Article1840Eligibility :=
  match relation with
  | .futureSpouse | .spouse | .respectiveOrCommonChild .bornAliveAndViable => .eligible
  | .respectiveOrCommonChild .notYetBorn => .contingentOnLiveAndViableBirth
  | .respectiveOrCommonChild .notBornAliveAndViable | .other => .ineligible

/-- The mortis causa rule restricts both parties to the statutory beneficiary class. -/
def article1840MortisCausaRelationshipEligibility (donor donee : Article1840PersonRelation) :
    Article1840Eligibility :=
  match donor.interVivosDoneeEligibility, donee.interVivosDoneeEligibility with
  | .ineligible, _ | _, .ineligible => .ineligible
  | .eligible, .eligible => .eligible
  | _, _ => .contingentOnLiveAndViableBirth

end QuebecLaw.Obligations
