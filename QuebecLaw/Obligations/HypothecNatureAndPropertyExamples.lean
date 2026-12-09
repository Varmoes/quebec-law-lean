import QuebecLaw.Obligations.HypothecNatureAndProperty

namespace QuebecLaw.Obligations

example : article2660HasHypothecNature true true = true := rfl
example : article2660HasHypothecNature true false = false := rfl
example : article2660HypothecaryPowers.contains .preferenceOnSaleProceedsAccordingToRank =
    true := by decide
example : article2661AccessoryConditionMet false = false := rfl
example : Article2662ChargedExtent.anyPartOfChargedItem.entireHypothecSubsists = true := rfl
example : article2663OpposabilityPublicationConditionMet false = false := rfl
example : article2664HypothecationRequirementsMet (some .legal) true true = true := rfl
example : article2664HypothecationRequirementsMet (some .conventional) true false = false := rfl
example : article2664HypothecationRequirementsMet none true true = false := rfl

example : Article2665PropertyCharacter.movable.hypothecCharacter true = .movableWithDeliveryPledge :=
  rfl
example : Article2665PropertyCharacter.universalityOfMovables.hypothecCharacter false =
    .movableWithoutDelivery := rfl
example : Article2665PropertyCharacter.universalityOfImmovables.hypothecCharacter false =
    .immovable := rfl
example : Article2666ChargedPropertyScope.withinStatutoryDescription
    (.specificCorporealOrIncorporealProperty 0) = false := by decide
example : Article2666ChargedPropertyScope.allPropertyInUniversality.withinStatutoryDescription =
    true := rfl

example : article2667SecuredAmount 1000 40
    [⟨100, .legitimateRecoveryCost⟩, ⟨75, .legitimateChargedPropertyConservationCost⟩,
     ⟨200, .professionalServiceFee⟩] = 1215 := by decide
example : (Article2668PropertyFacts.mk true false false false false).hypothecationBarred =
    true := rfl
example : (Article2668PropertyFacts.mk false true true true true).hypothecationBarred =
    true := rfl
example : (Article2668PropertyFacts.mk false true true true false).hypothecationBarred =
    false := rfl
example : article2669BareOwnershipHypothecExtendsToFullOwnership = false := rfl

example : article2670HypothecBeginsToCharge false = false := rfl
example : article2670HypothecBeginsToCharge true = true := rfl
example : article2671HypothecExtendsByAccession true = true := rfl
example : Article2672AttachmentFacts.retainsMovableCharacterForEnforcement
    ⟨true, true, true, false⟩ = true := rfl
example : Article2672AttachmentFacts.retainsMovableCharacterForEnforcement
    ⟨true, true, true, true⟩ = false := rfl

example : Article2673NewMovableOrigin.transformationOfChargedProperty.hypothecChargesResult =
    true := by decide
example : Article2673NewMovableOrigin.mixtureOrCombinationIncludingChargedMovables.hypothecBindsNewOwner
    true = true := by decide
example : Article2673NewMovableOrigin.other.hypothecBindsNewOwner true = false := by decide

end QuebecLaw.Obligations
