import QuebecLaw.Successions.InventoryEffectsAndLiquidationPayment

namespace QuebecLaw.Successions

example : article796NoticeOfRegistrationAndConsultationPlaceRequired (.creditor false) = false :=
  rfl
example : article796CopyOfInventoryRequired (.creditor true) true = true := rfl
example : article797InventoryActionAvailable .successor .requestNewInventory = true := rfl
example : article798ExistingInventoryRequirementsMet true true false true = false := rfl
example : article799ExemptionPermitted false = false := rfl
example : article799HeirLiableBeyondValueTaken true true = true := rfl
example : article800HeirLiableBeyondValueTaken true true true = false := rfl
example : article800HeirLiableBeyondValueTaken true false true = true := rfl
example : article801Liability (.beforeInventory true) = .noSpecialLiabilityEstablished := rfl
example : article801Liability (.beforeInventory false) = .liableBeyondValueTaken := rfl
example : article801Liability (.afterInventoryBeforeEndOfLiquidation 80) =
    .personallyLiableUpToMingledValue 80 := rfl
example : article802LiquidatorActsAsSimpleAdministrator true = true := rfl
example : article803WillSearchRequired true = true := rfl
example : article803MustArrangeVerificationAndExecution false = false := rfl
example : article804AlienationPermitted true (.otherProperty false true) = true := rfl
example : article804AlienationPermitted true (.otherProperty false false) = false := rfl
example : article804AlienationPermitted false
    .perishableRapidlyDepreciatingOrCostlyToPreserveMovable = false := rfl
example : article805NoticeToMinisterRequired true = true := rfl
example : article805AdHocAppointment true false = some .ministerOfRevenueByOffice := rfl
example : article805AdHocAppointment true true = some .personDesignatedByHeirsOrCourt := rfl
example : article806AnnualAccountDue true true false = false := rfl
example : article807AdvancePermitted true false .supportCreditor = false := rfl
example : article807ShareRemainingAfterAdvance 100 25 = 75 := rfl
example : article808MustPay true true (.knownCreditorOrParticularLegatee false) = false := rfl
example : article808MustPay true true (.outstandingTermDebt true) = true := rfl
example : article809AssessmentSource .survivingSpousesCompensatoryAllowance false =
    .courtDetermination := rfl
example : article810WaitingPeriodBarApplies false false true .urgentDebt = false := rfl
example : article810WaitingPeriodBarApplies false false true .otherDebtOrParticularLegacy =
    true := rfl
example : article810WaitingPeriodBarApplies false true false .otherDebtOrParticularLegacy =
    false := rfl
example : article811InsufficiencyPaymentBarApplies true true true true true false = true := rfl
example : article811InsufficiencyPaymentBarApplies true true true true false false = false := rfl
example : article812ClassPayment 20 30 60 = some ⟨600, 60⟩ := rfl
example : article812ClassPayment 80 30 60 = some ⟨1800, 60⟩ := rfl
example : article812PaymentByClass 100 50 30 15 = ⟨50, 30, 15, 5⟩ := rfl
example : article812PaymentByClass 70 50 30 15 = ⟨50, 20, 0, 0⟩ := rfl
example : article813MayAlienateOrReduceParticularLegacy true = true := rfl
example : article813DefaultReductionStage .nonPreferredAndNotCertainDeterminate = 1 := rfl
example : article813DefaultReductionStage .preferredUnderWill = 3 := rfl
example : article813AgreedOrderAndProportionsApply true = true := rfl
example : article813ProportionalReduction 30 25 50 = some ⟨750, 50⟩ := rfl
example : article813LegateeAlternativeAvailable .returnEquivalentValue true = true := rfl

end QuebecLaw.Successions
