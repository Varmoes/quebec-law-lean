import QuebecLaw.Prescription.ExtinctivePrescription

namespace QuebecLaw.Prescription

example : ExtinctivePrescriptionEffect.extinguishRightForNonUse ≠ .peremptoryExceptionToAction :=
  by decide
example : article2922DefaultPeriodYears none = 10 := rfl
example : article2922DefaultPeriodYears (some 2) = 2 := rfl
example : article2923PeriodYears .retainOrObtainPossession = 1 := rfl
example : article2924JudgmentTreatment true =
    .imprescriptibleRightWithThreeYearExecutionPeriodAfterResponsiblePersonsDeath := rfl
example : article2925PeriodYears true false = some 3 := rfl
example : article2925PeriodYears true true = none := rfl
example : article2926RunsFromFirstManifestation true = true := rfl
example : article2926_1Prescription true .statutorilyDefinedConversionTherapy =
    .imprescriptible := rfl
example : article2926_1Prescription true .other = .tenYearsFromVictimsAwarenessOfAttribution := rfl
example : article2926_1ForfeiturePeriodYears true .authorsDeath true false = some 3 := rfl
example : article2926_1ForfeiturePeriodYears true .authorsDeath true true = none := rfl
example : article2926_1ForfeiturePeriodYears true .victimsDeath true true = some 3 := rfl
example : article2927NullityPrescriptionAnchor true = .violenceOrFearCeases := rfl
example : article2928CompensatoryAllowancePeriodYears = 1 := rfl
example : article2929DefamationPeriodYears = 1 := rfl
example : article2930RequirementCannotDefeatBookDeadline true .priorNotice = true := rfl
example : article2931PrescriptionRunsForPayment true false = false := rfl
example : article2932ReductionPrescriptionStarts .law true = true := rfl
example : article2933PrescriptionAvailable .releaseFromAttachedPrestation = false := rfl
example : article2933PrescriptionAvailable .arrears = true := rfl

end QuebecLaw.Prescription
