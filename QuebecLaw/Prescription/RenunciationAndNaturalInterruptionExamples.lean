import QuebecLaw.Prescription.RenunciationAndNaturalInterruption

namespace QuebecLaw.Prescription

example : article2883RenunciationRule .beforePrescriptionBegins = .advanceRenunciationBarred :=
  rfl
example : article2883RenunciationRule .running = .elapsedTimeBenefitMayBeRenounced := rfl
example : article2883RenunciationRule .acquired = .acquiredPrescriptionMayBeRenounced := rfl

example : article2884AgreedPeriodPermitted 10 10 = true := by decide
example : article2884AgreedPeriodPermitted 8 10 = false := by decide

example : Article2885RenunciationForm.express.recognized = true := rfl
example : (Article2885RenunciationForm.tacit false).recognized = false := rfl
example : (Article2885RenunciationForm.tacit true).recognized = true := rfl
example : article2885MustPublishAtLandRegistryOffice .acquired true = true := by decide
example : article2885MustPublishAtLandRegistryOffice .running true = false := by decide
example : article2885MustPublishAtLandRegistryOffice .acquired false = false := by decide

example : article2886AcquiredPrescriptionRenunciationBarred false = true := rfl
example : article2886AcquiredPrescriptionRenunciationBarred true = false := rfl
example : article2887InterestedPersonMayPlead true = true := rfl

example : article2888RestartedPeriod true 10 = some 10 := rfl
example : article2888RestartedPeriod false 10 = none := rfl

example : article2890Interruption .acquisitive true .lt = none := by decide
example : article2890Interruption .acquisitive true .eq = none := by decide
example : article2890Interruption .acquisitive true .gt = some .natural := by decide
example : article2890Interruption .acquisitive false .gt = none := by decide
example : article2890Interruption .extinctive true .gt = none := by decide

example : article2891Interruption .extinctive true true = some .natural := by decide
example : article2891Interruption .extinctive false true = none := by decide
example : article2891Interruption .extinctive true false = none := by decide
example : article2891Interruption .acquisitive true true = none := by decide

end QuebecLaw.Prescription
