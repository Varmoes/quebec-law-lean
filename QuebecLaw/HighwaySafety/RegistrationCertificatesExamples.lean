import QuebecLaw.HighwaySafety.RegistrationCertificates

namespace QuebecLaw.HighwaySafety.RegistrationCertificates

example : leasedTrailerExemption 12 900 True True True True := by simp [leasedTrailerExemption]
example : ¬ leasedTrailerExemption 12 901 True True True True := by simp [leasedTrailerExemption]
example : annualValueDuty 7 5500000 true = (1500000, 100) := by decide
example : annualValueDuty 8 5500000 true = (0, 100) := by decide
example : platePlacementCompliant True True False True := by simp [platePlacementCompliant]
example : ¬ platePlacementCompliant True True True False := by simp [platePlacementCompliant]
example : reactivationBarTriggered False False True := by simp [reactivationBarTriggered]

end QuebecLaw.HighwaySafety.RegistrationCertificates
