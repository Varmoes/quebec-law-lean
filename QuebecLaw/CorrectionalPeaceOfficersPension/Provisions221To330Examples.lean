import QuebecLaw.CorrectionalPeaceOfficersPension.Provisions221To330

namespace QuebecLaw.CorrectionalPeaceOfficersPension.Provisions221To330

example : employeeFundPercent 2012 = 54 := rfl
example : employeeFundPercent 2013 = 46 := rfl
example : employeeFundPercent 2025 = 50 := rfl

example : incomingActuarialPrincipal 120 100 = 100 := rfl
example : outgoingActuarialPrincipal 120 30 100 = 90 := rfl

example : offsetSequence 12 8 9 = (8, 4) := rfl

example : ¬ chairMayVote True True := by simp [chairMayVote]

example : arbitrationFromCommitteeDecision True 90 := by
  simp [arbitrationFromCommitteeDecision]

example : ¬ arbitrationFromCommitteeDecision True 91 := by
  simp [arbitrationFromCommitteeDecision]

example : ¬ inApplicableEdition False (equalCostAfter2024 2025) := by
  simp [inApplicableEdition]

end QuebecLaw.CorrectionalPeaceOfficersPension.Provisions221To330
