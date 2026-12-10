import QuebecLaw.JamesBayBeneficiaries.Provisions001To034

namespace QuebecLaw.JamesBayBeneficiaries.Provisions001To034

example : ¬ BeneficiaryRightsSuspendedByAbsence True True True 10 := by
  simp [BeneficiaryRightsSuspendedByAbsence]

example : ¬ BeneficiaryListMultiplicityPermitted 2 := by
  simp [BeneficiaryListMultiplicityPermitted]

example : ¬ OtherLandClaimsEnrollmentBarApplies True True False := by
  simp [OtherLandClaimsEnrollmentBarApplies]

end QuebecLaw.JamesBayBeneficiaries.Provisions001To034
