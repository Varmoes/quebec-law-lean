import QuebecLaw.Prescription.CivilInterruption

namespace QuebecLaw.Prescription

example : article2892EffectsCivilInterruption .judicialApplication true true
    (.afterExpiryOfPrescriptivePeriod 60) = true := by decide
example : article2892EffectsCivilInterruption .crossDemand true true
    (.afterExpiryOfPrescriptivePeriod 61) = false := by decide
example : article2892EffectsCivilInterruption .seizure false true .byExpiryOfPrescriptivePeriod =
    false := rfl
example : article2892EffectsCivilInterruption .opposition true false .byExpiryOfPrescriptivePeriod =
    false := rfl
example : article2892EffectsCivilInterruption .intervention true true .notServed = false := rfl
example : article2892EffectsCivilInterruption (.arbitrationNotice true true) true true
    .byExpiryOfPrescriptivePeriod = true := rfl
example : article2892EffectsCivilInterruption (.arbitrationNotice false true) true true
    .byExpiryOfPrescriptivePeriod = false := rfl

example : article2893InterruptsPrescription true = true := rfl
example : Article2894Disposition.demandDismissed.preventsInterruption = true := rfl
example : Article2894Disposition.proceedingsDiscontinued.preventsInterruption = true := rfl
example : Article2894Disposition.proceedingsPerempted.preventsInterruption = true := rfl
example : Article2894Disposition.other.preventsInterruption = false := rfl

example : article2895AdditionalPeriod true .alreadyExpired .judgmentNotification =
    some ⟨.judgmentNotification, 3⟩ := rfl
example : article2895AdditionalPeriod true .expiresInThreeMonthsOrLater .judgmentNotification =
    none := rfl
example : article2895AdditionalPeriod true .expiresInLessThanThreeMonths .arbitrationAwardEvent =
    some ⟨.arbitrationAwardEvent, 3⟩ := rfl
example : article2895AdditionalPeriod false .alreadyExpired .endOfArbitratorsMandate = none :=
  rfl

example : article2896InterruptionContinues true .neitherFinalJudgmentNorTransaction = true := rfl
example : article2896InterruptionContinues true .finalJudgment = false := rfl
example : article2896InterruptionContinues true .transactionBetweenParties = false := rfl
example : article2896JudicialInterruptionAffects true true true = true := rfl
example : article2896JudicialInterruptionAffects true true false = false := rfl
example : article2897ClassInterruptionBenefitsMember true true false = true := rfl
example : article2897ClassInterruptionBenefitsMember true true true = false := rfl
example : article2898InterruptsPrescription true false = true := rfl
example : article2898InterruptsPrescription false true = true := rfl
example : article2899InterruptionAffectsBoth true = true := rfl
example : article2900InterruptionExtendsToOthers true true = true := rfl
example : article2900InterruptionExtendsToOthers true false = false := rfl
example : article2901BarsExtensionToOthers true true = true := rfl
example : article2901BarsExtensionToOthers true false = false := rfl
example : article2902ExtensionToOtherSolidaryParties true true = .limitedToCoheirsPortion :=
  rfl
example : article2902ExtensionToOtherSolidaryParties true false = .noConclusionUnderArticle2902 :=
  rfl
example : article2903RestartedPeriod true (3 : Nat) = some 3 := rfl
example : article2903RestartedPeriod false (3 : Nat) = none := rfl

end QuebecLaw.Prescription
