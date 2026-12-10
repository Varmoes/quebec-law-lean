import QuebecLaw.DepositProtection.UnsecuredDebtsAndShares

namespace QuebecLaw.DepositProtection.UnsecuredDebtsAndShares

example : ¬ NonSubordinatedMaturity.qualifies ⟨False, 400, none, none⟩ := by
  simp [NonSubordinatedMaturity.qualifies]
example : NonSubordinatedMaturity.qualifies ⟨False, 400, none, some 401⟩ := by
  simp [NonSubordinatedMaturity.qualifies]
example : ¬ DebtClass.qualifiesAtIssue (.subordinated True) := by
  simp [DebtClass.qualifiesAtIssue]
example : isStructuredNote .fr True False False False False := by
  simp [isStructuredNote, GazetteEdition.referenceCriteria]
example : ¬ isStructuredNote .en True False False False False := by
  simp [isStructuredNote, GazetteEdition.referenceCriteria]
example : transitionalReadingApplies 20190612 := by simp [transitionalReadingApplies]
example : ¬ transitionalReadingApplies 20190613 := by simp [transitionalReadingApplies]
example : ¬ originalRegulationCommenced 20190330 := by simp [originalRegulationCommenced]

end QuebecLaw.DepositProtection.UnsecuredDebtsAndShares
