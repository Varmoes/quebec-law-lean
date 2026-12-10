import QuebecLaw.HighwaySafety.ReciprocityAndAdministrativePowers

namespace QuebecLaw.HighwaySafety.ReciprocityAndAdministrativePowers

example : ¬ designationProofRequired 29 True True False := by simp [designationProofRequired]

example : designationProofRequired 30 True True False := by simp [designationProofRequired]

example : designationProofRequired 29 True True True := by simp [designationProofRequired]

example : photoPrivacyRequirement True True False False := by simp [photoPrivacyRequirement]

example : ¬ photoPrivacyRequirement True True True False := by simp [photoPrivacyRequirement]

example : ¬ demeritPointsException True False := by simp [demeritPointsException]

end QuebecLaw.HighwaySafety.ReciprocityAndAdministrativePowers
