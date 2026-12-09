namespace QuebecLaw.Obligations

inductive Article1737QuantityDiscrepancy where
  | sellerCannotDeliverSpecifiedQuantity (seriousInjuryToBuyer : Bool)
  | excessDelivered
  | none
  deriving Repr, DecidableEq

inductive Article1737Consequence where
  | buyerMayObtainPriceReduction
  | buyerMayObtainResolution
  | buyerMustPayForOrReturnExcess
  deriving Repr, DecidableEq

/-- The short-delivery case assumes the quantity or dimensions were binding. -/
def article1737Consequences (discrepancy : Article1737QuantityDiscrepancy) :
    List Article1737Consequence :=
  match discrepancy with
  | .sellerCannotDeliverSpecifiedQuantity true =>
    [.buyerMayObtainPriceReduction, .buyerMayObtainResolution]
  | .sellerCannotDeliverSpecifiedQuantity false => [.buyerMayObtainPriceReduction]
  | .excessDelivered => [.buyerMustPayForOrReturnExcess]
  | .none => []

structure Article1738OwnershipClaimNotice where
  givenToSellerInWriting : Bool
  identifiesNatureOfThirdPartyRightOrClaim : Bool
  givenWithinReasonableTimeOfDiscovery : Bool
  deriving Repr

def Article1738OwnershipClaimNotice.complies (notice : Article1738OwnershipClaimNotice) : Bool :=
  notice.givenToSellerInWriting && notice.identifiesNatureOfThirdPartyRightOrClaim &&
    notice.givenWithinReasonableTimeOfDiscovery

/-- Both arts. 1738 and 1739 bar this objection if the seller knew or could not have been unaware. -/
def sellerMayRelyOnLateWarrantyNotice (sellerKnewOrCouldNotHaveBeenUnaware
    noticeIsLate : Bool) : Bool :=
  !sellerKnewOrCouldNotHaveBeenUnaware && noticeIsLate

inductive Article1739DefectNoticeAnchor where
  | discoveryOfDefect
  | whenBuyerCouldSuspectSeriousnessAndExtent
  deriving Repr, DecidableEq

def article1739DefectNoticeAnchor (appearedGradually : Bool) : Article1739DefectNoticeAnchor :=
  if appearedGradually then .whenBuyerCouldSuspectSeriousnessAndExtent else .discoveryOfDefect

/-- Reasonableness is assessed from the reference event required by art. 1739. -/
def article1739DefectNoticeComplies (givenToSellerInWriting
    givenWithinReasonableTimeFromApplicableAnchor : Bool) : Bool :=
  givenToSellerInWriting && givenWithinReasonableTimeFromApplicableAnchor

structure Article1740MovableSaleFacts where
  buyerFailedToPay : Bool
  buyerFailedToAcceptDelivery : Bool
  defaultByOperationOfLaw : Bool
  obligationsNotPerformedWithinDefaultDemandPeriod : Bool
  deriving Repr

def Article1740MovableSaleFacts.sellerMayConsiderResolved (facts : Article1740MovableSaleFacts) :
    Bool :=
  facts.buyerFailedToPay && facts.buyerFailedToAcceptDelivery &&
    (facts.defaultByOperationOfLaw || facts.obligationsNotPerformedWithinDefaultDemandPeriod)

def article1740SellerMayStopDelivery (propertyInTransit
    substantialBuyerNonperformanceAppearsLikely : Bool) : Bool :=
  propertyInTransit && substantialBuyerNonperformanceAppearsLikely

structure Article1741RevendicationFacts where
  movableSaleWithoutTerm : Bool
  elapsedDaysFromDelivery : Nat
  buyerInDefaultForNonpayment : Bool
  propertyEntireAndInSameCondition : Bool
  passedToThirdPersonWhoPaidPrice : Bool
  surrenderedToHypothecaryCreditor : Bool
  deriving Repr

/-- A third person's seizure alone does not bar this remedy. -/
def Article1741RevendicationFacts.sellerMayResolveAndRevendicate
    (facts : Article1741RevendicationFacts) : Bool :=
  facts.movableSaleWithoutTerm && decide (facts.elapsedDaysFromDelivery ≤ 30) &&
    facts.buyerInDefaultForNonpayment && facts.propertyEntireAndInSameCondition &&
    !facts.passedToThirdPersonWhoPaidPrice && !facts.surrenderedToHypothecaryCreditor

theorem Article1741RevendicationFacts.noRemedyAfterThirtyDays
    (facts : Article1741RevendicationFacts) (late : 30 < facts.elapsedDaysFromDelivery) :
    facts.sellerMayResolveAndRevendicate = false := by
  simp [sellerMayResolveAndRevendicate, Nat.not_le_of_lt late]

/-- The classified deadline runs from the sale of the immovable. -/
def article1742SellerMayApplyForResolution (buyerFailedAnObligation
    contractSpecificallyStipulatesRight exerciseWithinFiveYearsOfSale : Bool) : Bool :=
  buyerFailedAnObligation && contractSpecificallyStipulatesRight && exerciseWithinFiveYearsOfSale

structure Article1743ResolutoryDemandFacts where
  demandMadeToBuyer : Bool
  demandMadeToAnySubsequentAcquirers : Bool
  demandRegisteredInLandRegister : Bool
  demandsCureWithinSixtyDaysFromRegistration : Bool
  deriving Repr

/-- The subsequent-acquirer field is satisfied if there is no such acquirer. -/
def Article1743ResolutoryDemandFacts.complies (demand : Article1743ResolutoryDemandFacts) :
    Bool :=
  demand.demandMadeToBuyer && demand.demandMadeToAnySubsequentAcquirers &&
    demand.demandRegisteredInLandRegister && demand.demandsCureWithinSixtyDaysFromRegistration

/-- Requirements for applying the clause and the adapted taking-in-payment procedure are assessed separately. -/
def article1743MayRetakeUnderResolutoryClause (demand : Article1743ResolutoryDemandFacts)
    (sixtyDayDemandPeriodElapsed defaultRemediedWithinDemandPeriod
      adaptedTakingInPaymentRequirementsMet : Bool) : Bool :=
  demand.complies && sixtyDayDemandPeriodElapsed && !defaultRemediedWithinDemandPeriod &&
    adaptedTakingInPaymentRequirementsMet

def article1743RetakenPropertyFreeOfCharge (retakenByResolutoryClause
    chargeCreatedByBuyerAfterRegistrationOfSellersRights : Bool) : Bool :=
  retakenByResolutoryClause && chargeCreatedByBuyerAfterRegistrationOfSellersRights

/-- Art. 1744's presumption applies to a sale on trial. -/
def article1744PresumesSuspensiveCondition (saleOnTrial : Bool) : Bool :=
  saleOnTrial

/-- Applies once the classified thirty-day period after delivery has elapsed. -/
def article1744DefaultTrialConditionFulfilled (trialPeriodStipulated
    thirtyDaysAfterDeliveryElapsed buyerCommunicatedRefusalWithinThirtyDays : Bool) : Bool :=
  !trialPeriodStipulated && thirtyDaysAfterDeliveryElapsed &&
    !buyerCommunicatedRefusalWithinThirtyDays

/-- The definition under art. 1745: a sale with a term and retention until full payment. -/
def article1745IsInstalmentSale (saleWithTerm reservesOwnershipUntilFullPayment : Bool) : Bool :=
  saleWithTerm && reservesOwnershipUntilFullPayment

inductive Article1745ReservationPublication where
  | unpublished
  | published (withinSevenDaysOfSale : Bool)
  deriving Repr, DecidableEq

inductive Article1745ReservationEffect where
  | outsideSpecialPublicationRule
  | notOpposableToThirdPersons
  | opposableFromSaleDate
  | publishedWithoutSaleDateRetroactivity
  deriving Repr, DecidableEq

/-- Applies to classified road vehicles, prescribed movables, and movables for an enterprise. -/
def article1745ReservationEffect (propertySubjectToPublicationRule : Bool)
    (publication : Article1745ReservationPublication) : Article1745ReservationEffect :=
  if propertySubjectToPublicationRule then
    match publication with
    | .unpublished => .notOpposableToThirdPersons
    | .published true => .opposableFromSaleDate
    | .published false => .publishedWithoutSaleDateRetroactivity
  else .outsideSpecialPublicationRule

def article1745UnpublishedTransferBar (propertySubjectToPublicationRule
    reservationTransferPublished : Bool) : Bool :=
  propertySubjectToPublicationRule && !reservationTransferPublished

/-- Whether art. 1746 itself transfers risk of loss to the buyer in an instalment sale. -/
def article1746DefaultRiskPassesToBuyer (consumerContract partiesStipulatedOtherwise : Bool) :
    Bool :=
  !consumerContract && !partiesStipulatedOtherwise

def article1747BalanceBecomesDue (propertySoldUnderJudicialAuthority
    buyerAssignedRightToThirdPerson sellerConsentedToAssignment : Bool) : Bool :=
  propertySoldUnderJudicialAuthority ||
    (buyerAssignedRightToThirdPerson && !sellerConsentedToAssignment)

inductive Article1748SellerOption where
  | demandOverdueInstalments
  | takeBackProperty
  | demandEntireBalance
  deriving Repr, DecidableEq

/-- The available options after nonpayment; their exercise is subject to separate conditions. -/
def article1748AvailableOptions (buyerFailedToPayAccordingToContract
    contractProvidesForfeitureOfBenefitOfTerm : Bool) : List Article1748SellerOption :=
  if buyerFailedToPayAccordingToContract then
    [.demandOverdueInstalments, .takeBackProperty] ++
      (if contractProvidesForfeitureOfBenefitOfTerm then [.demandEntireBalance] else [])
  else []

end QuebecLaw.Obligations
