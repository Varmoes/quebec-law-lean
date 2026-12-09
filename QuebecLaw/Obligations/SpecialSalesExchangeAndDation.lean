namespace QuebecLaw.Obligations

inductive Article1797ExchangeRemedy where
  | damages
  | recoverPropertyTransferred
  deriving Repr, DecidableEq

/-- The alternatives are available to the party evicted of property received in exchange. -/
def article1797ExchangeRemedies (evictedOfPropertyReceived : Bool) :
    List Article1797ExchangeRemedy :=
  if evictedOfPropertyReceived then [.damages, .recoverPropertyTransferred] else []

inductive SupplementaryContractRules where
  | sale
  | annuity
  deriving Repr, DecidableEq

/-- Article 1798 refers residual exchange questions to sale rules. -/
def article1798ExchangeSupplementaryRules : List SupplementaryContractRules := [.sale]

structure GivingInPaymentFacts where
  debtorTransfersOwnershipOfProperty : Bool
  creditorAcceptsAsPaymentInPlaceOfWhatIsDue : Bool
  deriving Repr

/-- The original obligation may be a sum of money or property. -/
def GivingInPaymentFacts.satisfiesArticle1799 (facts : GivingInPaymentFacts) : Bool :=
  facts.debtorTransfersOwnershipOfProperty && facts.creditorAcceptsAsPaymentInPlaceOfWhatIsDue

def article1800GivingInPaymentRules : List SupplementaryContractRules := [.sale]

def article1800TransferorOwesSellerWarranties : Bool := true

def GivingInPaymentFacts.perfectedUnderArticle1800 (facts : GivingInPaymentFacts)
    (propertyDelivered : Bool) : Bool :=
  facts.satisfiesArticle1799 && propertyDelivered

theorem GivingInPaymentFacts.noPerfectionWithoutDelivery (facts : GivingInPaymentFacts) :
    facts.perfectedUnderArticle1800 false = false := by
  simp [perfectedUnderArticle1800]

/--
A clause securing the debtor's performance is deemed unwritten if it
reserves irrevocable ownership or a right of disposal to the creditor.
-/
def article1801ClauseDeemedUnwritten (securesDebtorPerformance
    creditorReservesIrrevocableOwnership creditorReservesRightOfDisposal : Bool) : Bool :=
  securesDebtorPerformance &&
    (creditorReservesIrrevocableOwnership || creditorReservesRightOfDisposal)

def article1802IsAlienationForRent (lessorTransfersImmovableOwnership
    lesseeUndertakesToPayGroundRent : Bool) : Bool :=
  lessorTransfersImmovableOwnership && lesseeUndertakesToPayGroundRent

inductive GroundRentPaymentForm where
  | money
  | inKind
  deriving Repr, DecidableEq

inductive GroundRentPaymentSchedule where
  | endOfEachYearFromConstitution
  deriving Repr, DecidableEq

def article1802GroundRentSchedule (_form : GroundRentPaymentForm) :
    GroundRentPaymentSchedule :=
  .endOfEachYearFromConstitution

def article1803MayEndAnnualPayments (offeredCapitalValueOfRent
    renouncedRecoveryOfPaymentsMade : Bool) : Bool :=
  offeredCapitalValueOfRent && renouncedRecoveryOfPaymentsMade

def article1803MaySubstituteInsurerForRentService : Bool := false

def article1804LesseePersonallyLiableForGroundRent : Bool := true

inductive Article1804GroundRentEvent where
  | immovableAbandoned
  | immovableDestroyedBySuperiorForce
  deriving Repr, DecidableEq

def Article1804GroundRentEvent.dischargesLessee (_event : Article1804GroundRentEvent) : Bool :=
  false

/-- Article 1805 refers residual questions to sale and annuity rules. -/
def article1805AlienationForRentSupplementaryRules : List SupplementaryContractRules :=
  [.sale, .annuity]

inductive GiftSubject where
  | ownershipOfProperty
  | dismembermentOfOwnership
  | otherRightHeldByDonor
  deriving Repr, DecidableEq

inductive GiftKind where
  | interVivos
  | mortisCausa
  deriving Repr, DecidableEq

/-- The optional subject identifies a classified transfer to the donee under the contract. -/
def article1806IsGift (subjectTransferred : Option GiftSubject)
    (gratuitousContractualTransfer : Bool) : Bool :=
  subjectTransferred.isSome && gratuitousContractualTransfer

/-- An inter vivos gift requires actual divesting, meaning the donor becomes the donee's debtor. -/
def article1807InterVivosKind (donorActuallyBecomesDebtorOfDonee : Bool) : Option GiftKind :=
  if donorActuallyBecomesDebtorOfDonee then some .interVivos else none

inductive Article1807NonPrecludingFeature where
  | transferOrDeliverySubjectToTerm
  | donorUndertakesToAcquireDeterminateProperty
  | donorUndertakesToDeliverPropertyDeterminateOnlyAsToKind
  deriving Repr, DecidableEq

/-- Each listed feature is compatible with actual divesting and does not itself establish it. -/
def Article1807NonPrecludingFeature.precludesActualDivesting
    (_feature : Article1807NonPrecludingFeature) : Bool :=
  false

def article1808MortisCausaKind (divestingConditionalUponDeathAndOnlyThen : Bool) :
    Option GiftKind :=
  if divestingConditionalUponDeathAndOnlyThen then some .mortisCausa else none

end QuebecLaw.Obligations
