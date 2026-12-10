import QuebecLaw.AutomobileInsurance.InsuranceAndLiability

namespace QuebecLaw.AutomobileInsurance.InsuranceAndLiability

example : foreignDisabilityOffset true true 1100 300 = 800 := rfl
example : foreignDisabilityOffset true false 1100 300 = 1100 := rfl
example : heavyVehicleMinimumDollars true = 2000000 := rfl
example : placeOfAccidentEffectiveLimit 50000 100000 = 100000 := rfl
example : ¬ liabilityContractRequired True False True := fun duty => duty.1 trivial
example : ¬ premiumDocumentDisclosureRequired False True True := fun duty => duty.1
example : cancellationDelayDays false true false = 15 := rfl
example : cancellationDelayDays false true true = 30 := rfl
example : ¬ certificateDeadlineMet 22 := by
  unfold certificateDeadlineMet
  decide

example : ¬ temporaryCertificateCompliant True True True 20 :=
  fun compliant => (by decide : 20 ≠ 21) (compliant trivial).2.2

end QuebecLaw.AutomobileInsurance.InsuranceAndLiability
