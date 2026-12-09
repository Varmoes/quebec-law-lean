import QuebecLaw.Property.PossessionAndOwnerlessProperty

namespace QuebecLaw.Property

example : article926PossessionEffectsAvailable true false = false := rfl
example : article926PossessionEffectsAvailable true true = true := rfl
example : article926PredecessorDefectCarriesOverToSuccessor = false := rfl
example : article927MayInvokeEffects (.successorOfThiefReceiverOrDefrauder false) =
    some false := rfl
example : article928ContestingBurdenMet true true false = false := rfl
example : article929PossessoryAction true .dispossession = some .restorePossession := rfl
example : article929PossessoryAction false .disturbance = none := rfl
example : article930AcquiresRealRightExercised true = true := rfl
example : article931FruitsTreatment false 40 10 = .remitNetFruitsAndRevenueSinceStartOfBadFaith 30 :=
  rfl
example : article932PossessorInGoodFaith true true = false := rfl
example : article933MayBeReimbursedOrIndemnified true false = false := rfl
example : article934MovableDeemedAbandoned true false = false := rfl
example : article935Recipient true false true true = .collectingMunicipality := rfl
example : article935Recipient false true false false = .noRecipientEstablishedUnderArticle935 := rfl
example : article936MayAcquireByNaturalAccessionOrPrescription true false true = false := rfl
example : article937MinisterOfRevenueAdministersAndDisposes true = true := rfl
example : article938Allocation false false = .halfFinderHalfLandOwner := rfl
example : article939Treatment true =
    .remainsOwnersCannotBeOccupiedButDetainerMayPrescribeThingOrSubrogatedPrice := rfl
example : article940FinderDuty true = .returnToFoundOwner := rfl

end QuebecLaw.Property
