import QuebecLaw.PrivateSectorPrivacy.FinalProvisions

namespace QuebecLaw.PrivateSectorPrivacy.FinalProvisions

example : privacyActTakesPrecedence True True False := ⟨trivial, trivial, id⟩

example : protectionOrAccessPreserved (.practice true) True := ⟨rfl, trivial⟩

example : ¬ protectionOrAccessPreserved (.practice false) True := by
  simp [protectionOrAccessPreserved, sourceProtectedAgainstLimitation]

example : commissionMayCoordinate True True := ⟨trivial, trivial⟩

example : treatedAsInternalUnderSection97 .riskManagement False True True :=
  ⟨trivial, trivial⟩

example : ¬ statementOfObjectTimely 19950101 := by
  unfold statementOfObjectTimely
  decide

example : ¬ originalEnactmentRepealedAtConsolidation 115 True True := by
  simp [originalEnactmentRepealedAtConsolidation]

end QuebecLaw.PrivateSectorPrivacy.FinalProvisions
