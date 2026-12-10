import QuebecLaw.HealthSystemGovernance.Provisions835To1112

namespace QuebecLaw.HealthSystemGovernance.Provisions835To1112

example : directorSolidarity True True True False := by
  simp [directorSolidarity]

example : ¬ directorSolidarity True True True True := by
  simp [directorSolidarity]

example : recoveryCertificateGate True True False False True := by
  simp [recoveryCertificateGate]

example : ¬ recoveryCertificateGate True False False True True := by
  simp [recoveryCertificateGate]

example : ¬ ordinaryFine817 True False true 2500 := by
  simp [ordinaryFine817]

example : ordinaryFine817 True True false 7500 := by
  simp [ordinaryFine817]

example : continuingOffenceCount True 4 4 := by
  unfold continuingOffenceCount
  decide

example : ¬ additionalFineAllowed True True 100 101 := by
  unfold additionalFineAllowed
  decide

end QuebecLaw.HealthSystemGovernance.Provisions835To1112
