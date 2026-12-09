import QuebecLaw.Obligations.HypothecDeliveryAndClaims

namespace QuebecLaw.Obligations

example : article2702DeliveryConstitutesHypothec (.continuedPhysicalHoldingOfItemAlreadyHeld false) =
    false := rfl
example : article2703PublishedByHolding false = false := rfl
example : article2704HoldingDeemedContinuous (.thirdPersonPreventedHolding false) = true := rfl
example : article2704HoldingDeemedContinuous (.temporaryHandoverToGrantorOrThirdPerson .repair) =
    true := rfl
example : article2705ThirdPersonHoldingPublishes true true false = false := rfl
example : article2706MayRevendicate true true = false := rfl
example : article2707MayPublishLaterByRegistration true false = false := rfl
example : article2708OpposableFromPerformance .claim true (some 10) = true := rfl
example : article2708OpposableFromPerformance .claim true (some 11) = false := rfl
example : article2708OpposableFromPerformance .claim true none = false := rfl
example : article2709Remitted .endorsementAndDelivery false true = false := rfl
example : article2709Remitted .deliveryAlone false true = true := rfl
example : article2710ClaimDebtorOpposabilityMet .withDelivery false = false := rfl
example : article2710ClaimDebtorOpposabilityMet .withoutDelivery true = true := rfl

end QuebecLaw.Obligations
