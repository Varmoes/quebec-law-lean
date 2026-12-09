import QuebecLaw.ProfessionalCode.DefinitionsAndScope

namespace QuebecLaw.ProfessionalCode.DefinitionsAndScope

example : isProfessionalOrder False True := by simp [isProfessionalOrder]
example : ¬ isMemberOfOrder True False := by simp [isMemberOfOrder]
example : permitsExclusivePractice .reservedTitleOnly = false := by rfl
example : ¬ specialAuthorizationMayBeUsed True True False := by
  simp [specialAuthorizationMayBeUsed]
example : ¬ codeProvisionApplies True True False True False := by
  simp [codeProvisionApplies]

example : ¬ membershipOfCodeRoll True False := by simp [membershipOfCodeRoll]

end QuebecLaw.ProfessionalCode.DefinitionsAndScope
