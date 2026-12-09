namespace QuebecLaw.Obligations

structure Article1821GiftFacts where
  interVivos : Bool
  requiresPaymentOfDebtsOrChargesNotExistingAtGift : Bool
  natureOfThoseDebtsOrChargesSpecifiedInContract : Bool
  amountOfThoseDebtsOrChargesDeterminedInContract : Bool
  deriving Repr

def Article1821GiftFacts.nullUnderArticle1821 (facts : Article1821GiftFacts) : Bool :=
  facts.interVivos && facts.requiresPaymentOfDebtsOrChargesNotExistingAtGift &&
    !(facts.natureOfThoseDebtsOrChargesSpecifiedInContract &&
      facts.amountOfThoseDebtsOrChargesDeterminedInContract)

theorem Article1821GiftFacts.nullUnderArticle1821_iff (facts : Article1821GiftFacts) :
    facts.nullUnderArticle1821 = true ↔ facts.interVivos = true ∧
      facts.requiresPaymentOfDebtsOrChargesNotExistingAtGift = true ∧
      (facts.natureOfThoseDebtsOrChargesSpecifiedInContract = false ∨
        facts.amountOfThoseDebtsOrChargesDeterminedInContract = false) := by
  simp [nullUnderArticle1821, and_assoc]

/-- A marriage or civil union contract does not make the stipulation valid. -/
def article1822GiftNull (interVivos stipulatedRevocableAtDonorSoleDiscretion : Bool) :
    Bool :=
  interVivos && stipulatedRevocableAtDonorSoleDiscretion

def article1823GiftAbsolutelyNull (interVivos madeByParticularTitle : Bool) : Bool :=
  interVivos && !madeByParticularTitle

inductive Article1824GiftProperty where
  | movable
  | immovable
  deriving Repr, DecidableEq

structure Article1824GiftFormFacts where
  property : Article1824GiftProperty
  partiesConsented : Bool
  deliveryAccompaniedConsent : Bool
  immediatePossessionAccompaniedConsent : Bool
  madeByNotarialActEnMinute : Bool
  published : Bool
  deriving Repr

inductive Article1824NotarialEffect where
  | manualGiftException
  | notarialRequirementMet
  | absolutelyNullForLackOfNotarialAct
  deriving Repr, DecidableEq

inductive Article1824PublicationEffect where
  | manualGiftException
  | published
  | publicationOutstanding
  deriving Repr, DecidableEq

structure Article1824GiftFormEffect where
  notarial : Article1824NotarialEffect
  publication : Article1824PublicationEffect
  deriving Repr, DecidableEq

/--
The manual gift exception requires a movable and consent accompanied by
both delivery and immediate possession. The publication duty is reported
separately from absolute nullity for lack of notarial form.
-/
def Article1824GiftFormFacts.assess (facts : Article1824GiftFormFacts) :
    Article1824GiftFormEffect :=
  if facts.property == .movable && facts.partiesConsented && facts.deliveryAccompaniedConsent &&
      facts.immediatePossessionAccompaniedConsent then
    ⟨.manualGiftException, .manualGiftException⟩
  else
    ⟨if facts.madeByNotarialActEnMinute then .notarialRequirementMet
      else .absolutelyNullForLackOfNotarialAct,
      if facts.published then .published else .publicationOutstanding⟩

/-- The donor may convey possession or allow it to be taken, with hindrances removed. -/
def article1825Delivery (donorPutDoneeInPossession donorAllowedDoneeToTakePossession
    allHindrancesRemoved : Bool) : Bool :=
  (donorPutDoneeInPossession || donorAllowedDoneeToTakePossession) && allHindrancesRemoved

/-- Article 1826 limits the transfer duty to rights held by the donor. -/
def article1826WithinRightsCeiling (rightHeldByDonorInGivenProperty : Bool) : Bool :=
  rightHeldByDonorInGivenProperty

inductive Article1827PaymentPurpose where
  | freesPropertyOfThirdPersonRight
  | executesCharge
  | other
  deriving Repr, DecidableEq

def article1827PaymentRecoveryInCents (purpose : Article1827PaymentPurpose)
    (paymentMadeByDoneeInCents benefitFromGiftInCents : Nat) : Nat :=
  match purpose with
  | .freesPropertyOfThirdPersonRight | .executesCharge =>
    paymentMadeByDoneeInCents - benefitFromGiftInCents
  | .other => 0

structure Article1827EvictionFacts where
  totalOrPartialEvictionCausedByDefectInTransferredRight : Bool
  donorKnewOfDefect : Bool
  donorDisclosedDefectAtGift : Bool
  deriving Repr

def Article1827EvictionFacts.expenseRecoveryInCents (facts : Article1827EvictionFacts)
    (expensesPaidInConnectionWithGiftInCents benefitFromGiftInCents : Nat) : Nat :=
  if facts.totalOrPartialEvictionCausedByDefectInTransferredRight && facts.donorKnewOfDefect &&
      !facts.donorDisclosedDefectAtGift then
    expensesPaidInConnectionWithGiftInCents - benefitFromGiftInCents
  else 0

/-- A latent defect, by itself, does not give rise to donor liability under article 1828. -/
def article1828LatentDefectAloneMakesDonorLiable : Bool := false

def article1828DonorBoundToRepairInjury (defectCausedInjuryToDoneesPhysicalIntegrity
    donorKnewOfDefect donorDisclosedDefectAtGift : Bool) : Bool :=
  defectCausedInjuryToDoneesPhysicalIntegrity && donorKnewOfDefect && !donorDisclosedDefectAtGift

theorem article1828_dutyToRepairInjury_iff (injured knew disclosed : Bool) :
    article1828DonorBoundToRepairInjury injured knew disclosed = true ↔
      injured = true ∧ knew = true ∧ disclosed = false := by
  simp [article1828DonorBoundToRepairInjury, and_assoc]

inductive Article1829Expense where
  | contract
  | removalOfProperty
  deriving Repr, DecidableEq

inductive Article1829Payer where
  | donor
  | donee
  deriving Repr, DecidableEq

def Article1829Expense.paidBy (expense : Article1829Expense) : Article1829Payer :=
  match expense with
  | .contract => .donor
  | .removalOfProperty => .donee

inductive Article1830DebtRule where
  | doneeLiableUnderDefaultRule
  | outsideDefaultLiability
  | governedByContraryContractOrLaw
  deriving Repr, DecidableEq

def article1830DebtRule (donorDebtConnectedToUniversalityOfAssetsAndLiabilitiesReceived
    contractOrLawProvidesOtherwise : Bool) : Article1830DebtRule :=
  if contractOrLawProvidesOtherwise then .governedByContraryContractOrLaw
  else if donorDebtConnectedToUniversalityOfAssetsAndLiabilitiesReceived then
    .doneeLiableUnderDefaultRule
  else
    .outsideDefaultLiability

end QuebecLaw.Obligations
