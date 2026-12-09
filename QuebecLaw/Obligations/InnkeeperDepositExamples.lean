import QuebecLaw.Obligations.InnkeeperDeposit

namespace QuebecLaw.Obligations

example : Article2298GuestProperty.effectsOrBaggageBroughtByGuest.ordinaryLiabilityCap 100 =
    1000 := rfl
example : Article2298GuestProperty.acceptedForDeposit.ordinaryLiabilityCap 100 = 5000 := rfl

example : (Article2299GuestValuables.mk true false false false).innkeeperMustAccept = true := rfl
example : (Article2299GuestValuables.mk false false false false).innkeeperMustAccept = false := rfl
example : (Article2299GuestValuables.mk true true false false).innkeeperMustAccept = false := rfl
example : (Article2299GuestValuables.mk true false true false).innkeeperMustAccept = false := rfl
example : (Article2299GuestValuables.mk true false false true).innkeeperMustAccept = false := rfl
example : article2299SafekeepingMeasures true = ⟨true, true⟩ := rfl
example : article2299SafekeepingMeasures false = ⟨false, false⟩ := rfl
example : article2300InRoomSafeAloneDeemsDepositAccepted = false := rfl

example : innkeeperLiabilityLimit .effectsOrBaggageBroughtByGuest 100 ⟨false, false, false⟩ =
    .capped 1000 := rfl
example : innkeeperLiabilityLimit .acceptedForDeposit 100 ⟨false, false, false⟩ =
    .capped 5000 := rfl
example : innkeeperLiabilityLimit .acceptedForDeposit 100 ⟨true, false, false⟩ =
    .uncappedUnderThisSection := rfl
example : innkeeperLiabilityLimit .effectsOrBaggageBroughtByGuest 100 ⟨false, true, false⟩ =
    .uncappedUnderThisSection := rfl
example : innkeeperLiabilityLimit .effectsOrBaggageBroughtByGuest 100 ⟨false, false, true⟩ =
    .uncappedUnderThisSection := rfl

example : (Article2302RetentionFacts.mk true true false false).mayRetain = true := rfl
example : (Article2302RetentionFacts.mk true false false false).mayRetain = false := rfl
example : (Article2302RetentionFacts.mk true true true false).mayRetain = false := rfl
example : (Article2302RetentionFacts.mk true true false true).mayRetain = false := rfl

example : article2303MayDispose true true true = true := rfl
example : article2303MayDispose true true false = false := rfl
example : article2303MayDispose true false true = false := rfl

example : (Article2304PostingFacts.mk true true true true).complies = true := rfl
example : (Article2304PostingFacts.mk false true true true).complies = false := rfl
example : (Article2304PostingFacts.mk true true true false).complies = false := rfl

end QuebecLaw.Obligations
