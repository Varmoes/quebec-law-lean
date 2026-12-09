import QuebecLaw.ProfessionalCode.RespiratoryTherapistInsurance

namespace QuebecLaw.ProfessionalCode.RespiratoryTherapistInsurance

example : mustJoin True False False True False := by simp [mustJoin]

example : ¬ minimumPolicyTerms 1000000 1000000 True True True True 119 := by
  simp [minimumPolicyTerms]

end QuebecLaw.ProfessionalCode.RespiratoryTherapistInsurance
