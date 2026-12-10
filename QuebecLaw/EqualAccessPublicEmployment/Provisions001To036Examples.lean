import QuebecLaw.EqualAccessPublicEmployment.Provisions001To036

namespace QuebecLaw.EqualAccessPublicEmployment.Provisions001To036

private def applicable : Context := ⟨fun _ => True⟩
private def unverified : Context := ⟨fun _ => False⟩

example : coveredPublicBody applicable True True 100 101 True := by
  simp [coveredPublicBody, applicable]

example : ¬ coveredPublicBody applicable True True 101 99 True := by
  simp [coveredPublicBody, applicable]

example : ¬ coveredPublicBody unverified True True 101 101 True := by
  simp [coveredPublicBody, unverified]

example : compareOccupationalRepresentation applicable 3 20 10 50 := by
  simp [compareOccupationalRepresentation, applicable]

example : ¬ compareOccupationalRepresentation applicable 4 20 10 50 := by
  simp [compareOccupationalRepresentation, applicable]

example : ¬ programLimits applicable False True False False False := by
  simp [programLimits, applicable]

example : ¬ commissionDelegatedFunctions applicable False True True False := by
  simp [commissionDelegatedFunctions, applicable]

example : commissionDelegatedFunctions applicable True False True False := by
  simp [commissionDelegatedFunctions, applicable]

example : largestPredecessorProgram applicable True True 120 [99, 115] := by
  simp [largestPredecessorProgram, applicable, List.mem_cons]

example : ¬ largestPredecessorProgram applicable True True 100 [99, 115] := by
  simp [largestPredecessorProgram, applicable, List.mem_cons]

end QuebecLaw.EqualAccessPublicEmployment.Provisions001To036
