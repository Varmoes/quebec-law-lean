import QuebecLaw.Obligations.HypothecExerciseAndNotice

namespace QuebecLaw.Obligations

example : article2748ExerciseThresholdMet true true true = true := rfl
example : article2748ExerciseThresholdMet true false true = false := rfl
example : article2748RemedyClasses true true true =
    [.possessionForAdministration, .takingInPayment, .saleUnderJudicialAuthority, .saleByCreditor] :=
  rfl
example : article2748RemedyClasses false true true = [] := rfl
example : article2749SurrenderPeriodSatisfied false = false := rfl
example : article2750HasExercisePriority true = true := rfl
example : article2750EarlierCreditorMayOweCosts true true true = true := rfl
example : article2750EarlierCreditorMayOweCosts true false true = false := rfl
example : article2751MayFollowChargedProperty true = true := rfl
example : article2752SubsequentUsufructRequirementMet false true = true := rfl
example : article2752SubsequentUsufructRequirementMet false false = false := rfl
example : Article2753ExerciseOrder.simultaneous.allowed = true := rfl
example : Article2753ExerciseOrder.successive.allowed = true := rfl

example : article2754ProportionalShare true 80 40 [60] = some ⟨3200, 100⟩ := by decide
example : article2754ProportionalShare true 110 40 [60] = none := by decide
example : article2754ProportionalShare true 10 40 [] = none := by decide
example : article2754ProportionalShare false 80 40 [60] = none := by decide
example : article2755FloatingHypothecRegistrationSatisfied false = false := rfl

example : (Article2757FilingFacts.mk true true true true true).complies = true := rfl
example : (Article2757FilingFacts.mk true true true true false).complies = false := rfl
example : (Article2758NoticeContents.mk true true true true true true).complies = true := rfl
example : (Article2758NoticeContents.mk true true true true true false).complies = false := rfl
example : article2758SurrenderPeriodDays .movable false = 20 := rfl
example : article2758SurrenderPeriodDays .immovable false = 60 := rfl
example : article2758SurrenderPeriodDays .movable true = 10 := rfl
example : article2758SurrenderPeriodDays .immovable true = 10 := rfl
example : article2758SurrenderPeriodDays .movableHypothecAccessoryToConsumerContract true =
    30 := rfl

example : article2759MayDisposeWithoutOrdinarySteps true true true false = true := rfl
example : article2759MayDisposeWithoutOrdinarySteps true true false true = true := rfl
example : article2759MayDisposeWithoutOrdinarySteps true true false false = false := rfl
example : article2759MayDisposeWithoutOrdinarySteps true false true true = false := rfl
example : article2759AllocateDisposalProceeds 100 20 40 30 = ⟨20, 40, 30, 10⟩ := by decide
example : article2759AllocateDisposalProceeds 30 20 40 30 = ⟨20, 10, 0, 0⟩ := by decide

example : article2760AlienationBarredAgainstCreditor true false false = true := rfl
example : article2760AlienationBarredAgainstCreditor true true false = false := rfl
example : article2760AlienationBarredAgainstCreditor true false true = false := rfl
example : article2761MayDefeatExercise .takingPossession true true false true = true :=
  by decide
example : article2761MayDefeatExercise .beforeTakingInPaymentOrSale true false true true =
    true := by decide
example : article2761MayDefeatExercise .beforeTakingInPaymentOrSale true false true false =
    false := by decide
example : article2761MayDefeatExercise .propertyAlreadyTakenInPaymentOrSold true true true true =
    false := by decide

example : Article2762NoticeIndemnityCategory.interestOwing.recoverable = true := rfl
example : Article2762NoticeIndemnityCategory.eligibleIncurredCost.recoverable = true := rfl
example : Article2762NoticeIndemnityCategory.creditorsExcludedProfessionalFeeForRecoveryOrPreservation.recoverable =
    false := rfl

end QuebecLaw.Obligations
