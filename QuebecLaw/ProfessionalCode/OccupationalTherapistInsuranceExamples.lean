import QuebecLaw.ProfessionalCode.OccupationalTherapistInsurance

namespace QuebecLaw.ProfessionalCode.OccupationalTherapistInsurance

example : ¬ mustJoin True True := by simp [mustJoin]

example : ¬ minimumPolicyTerms 1000000 3000000 True True True True True True True 89 := by
  simp [minimumPolicyTerms]

end QuebecLaw.ProfessionalCode.OccupationalTherapistInsurance
