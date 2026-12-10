namespace QuebecLaw.ConsumerProtection.ServiceCancellationAndRelatedSales

/-- Section 202 allows cancellation before the merchant begins performance. -/
def cancellationBeforePerformance (principalObligationBegun : Bool) : Bool :=
  !principalObligationBegun

/-- Compare in the same time units to avoid truncating a fractional tenth. -/
def cancellationAfterPerformanceBegins (elapsed applicableDuration : Nat) : Bool :=
  10 * elapsed ≤ applicableDuration

def postPerformanceChargeWithinCap (charge totalContractPrice : Nat) : Bool :=
  10 * charge ≤ totalContractPrice

inductive CancellationMethod
  | prescribedForm | otherWrittenNotice | returnGoods

def serviceCancellationEffective (method : CancellationMethod) (noticeSentToMerchant : Bool) :
    Bool :=
  match method with
  | .prescribedForm | .otherWrittenNotice => noticeSentToMerchant
  | .returnGoods => false

def refundWithinTenDayWindow (amountOwed : Nat) (daysAfterCancellation : Nat) : Bool :=
  amountOwed > 0 && daysAfterCancellation ≤ 10

def tiedContractProhibited (principalContractMakingOrPerformance
    conditionalOnAnotherContractWithMerchant : Bool) : Bool :=
  principalContractMakingOrPerformance && conditionalOnAnotherContractWithMerchant

inductive ApplicableServiceRules
  | generalSequentialServices | physicalFitnessStudio

def relatedContractRules (linkedToPrincipal enteredWithSameMerchant otherwiseOutsideDivision :
    Bool) (rules : ApplicableServiceRules) : Option (Nat × Nat) :=
  if linkedToPrincipal && enteredWithSameMerchant && otherwiseOutsideDivision then
    some (match rules with
      | .generalSequentialServices => (190, 196)
      | .physicalFitnessStudio => (197, 205))
  else none

structure RelatedSaleDisclosure where
  partyNamesAndAddresses : Bool
  placeAndDate : Bool
  objectAndDistinguishingMarks : Bool
  itemCashPrices : Bool
  statutoryDuties : Bool
  totalAmount : Bool
  prescribedAdditionalInformation : Bool
  prescribedFormAttachedToDuplicate : Bool

def relatedSaleContractComplies (writtenContractDelivered : Bool) (details : RelatedSaleDisclosure) :
    Bool :=
  writtenContractDelivered && details.partyNamesAndAddresses && details.placeAndDate &&
    details.objectAndDistinguishingMarks && details.itemCashPrices && details.statutoryDuties &&
    details.totalAmount && details.prescribedAdditionalInformation &&
    details.prescribedFormAttachedToDuplicate

/-- Section 209. Dates share an externally computed day index. -/
def ordinaryRelatedSaleCancellationAvailable (delivery performanceBegins cancellation : Nat) :
    Bool :=
  let trigger := max delivery performanceBegins
  trigger ≤ cancellation && cancellation ≤ trigger + 10

def relatedSaleCancellationEffective (_method : CancellationMethod)
    (goodsReturnedOrNoticeSentToMerchant : Bool) : Bool :=
  goodsReturnedOrNoticeSentToMerchant

def reciprocalRestitutionTimely (daysAfterCancellation : Nat) (bothRestored : Bool) : Bool :=
  daysAfterCancellation ≤ 10 && bothRestored

def merchantBearsRestitutionCost : Bool := true

def merchantBearsRiskUntilOrdinaryDeadline (delivery performanceBegins loss : Nat) : Bool :=
  loss ≤ max delivery performanceBegins + 10

def relatedSaleCancellationAfterPrincipalCancellation (principalCancelled goodsReturned : Bool)
    (daysAfterPrincipalCancellation possessionDuration principalTerm : Nat)
    (possessionUnderTwoMonths : Bool) : Bool :=
  principalCancelled && goodsReturned && daysAfterPrincipalCancellation ≤ 10 &&
    possessionUnderTwoMonths && 3 * possessionDuration < principalTerm

def cancellationBarredForCondition (cannotReturnInReceivedCondition
    attributableToConsumerActOrFault : Bool) : Bool :=
  cannotReturnInReceivedCondition && attributableToConsumerActOrFault

end QuebecLaw.ConsumerProtection.ServiceCancellationAndRelatedSales
