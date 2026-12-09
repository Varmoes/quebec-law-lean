import QuebecLaw.Obligations.SpecialSalesExchangeAndDation

namespace QuebecLaw.Obligations

example : article1797ExchangeRemedies false = [] := rfl
example : article1797ExchangeRemedies true = [.damages, .recoverPropertyTransferred] := rfl
example : article1798ExchangeSupplementaryRules = [.sale] := rfl

example : (GivingInPaymentFacts.mk true true).satisfiesArticle1799 = true := rfl
example : (GivingInPaymentFacts.mk true false).satisfiesArticle1799 = false := rfl
example : (GivingInPaymentFacts.mk false true).satisfiesArticle1799 = false := rfl
example : article1800GivingInPaymentRules = [.sale] := rfl
example : article1800TransferorOwesSellerWarranties = true := rfl
example : (GivingInPaymentFacts.mk true true).perfectedUnderArticle1800 false = false := rfl
example : (GivingInPaymentFacts.mk true true).perfectedUnderArticle1800 true = true := rfl

example : article1801ClauseDeemedUnwritten true true false = true := rfl
example : article1801ClauseDeemedUnwritten true false true = true := rfl
example : article1801ClauseDeemedUnwritten false true true = false := rfl

example : article1802IsAlienationForRent true true = true := rfl
example : article1802IsAlienationForRent false true = false := rfl
example : article1802GroundRentSchedule .money = .endOfEachYearFromConstitution := rfl
example : article1802GroundRentSchedule .inKind = .endOfEachYearFromConstitution := rfl
example : article1803MayEndAnnualPayments true false = false := rfl
example : article1803MayEndAnnualPayments true true = true := rfl
example : article1803MaySubstituteInsurerForRentService = false := rfl
example : article1804LesseePersonallyLiableForGroundRent = true := rfl
example : Article1804GroundRentEvent.immovableAbandoned.dischargesLessee = false := rfl
example : Article1804GroundRentEvent.immovableDestroyedBySuperiorForce.dischargesLessee =
    false := rfl
example : article1805AlienationForRentSupplementaryRules = [.sale, .annuity] := rfl

example : article1806IsGift (some .ownershipOfProperty) true = true := rfl
example : article1806IsGift (some .dismembermentOfOwnership) true = true := rfl
example : article1806IsGift (some .otherRightHeldByDonor) true = true := rfl
example : article1806IsGift (some .ownershipOfProperty) false = false := rfl
example : article1806IsGift none true = false := rfl
example : article1807InterVivosKind true = some .interVivos := rfl
example : article1807InterVivosKind false = none := rfl
example : Article1807NonPrecludingFeature.transferOrDeliverySubjectToTerm.precludesActualDivesting =
    false := rfl
example : Article1807NonPrecludingFeature.precludesActualDivesting
    .donorUndertakesToAcquireDeterminateProperty = false := rfl
example : Article1807NonPrecludingFeature.precludesActualDivesting
    .donorUndertakesToDeliverPropertyDeterminateOnlyAsToKind = false := rfl

example : article1808MortisCausaKind false = none := rfl
example : article1808MortisCausaKind true = some .mortisCausa := rfl

end QuebecLaw.Obligations
