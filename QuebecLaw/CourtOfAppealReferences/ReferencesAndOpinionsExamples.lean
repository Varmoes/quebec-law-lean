import QuebecLaw.CourtOfAppealReferences.ReferencesAndOpinions

namespace QuebecLaw.CourtOfAppealReferences.ReferencesAndOpinions

example : ¬ ruleMayBeMade 3 6 True := by simp [ruleMayBeMade]
example : ruleMayBeMade 4 6 True := by simp [ruleMayBeMade]

example : maySetHearingDate False True True False := by simp [maySetHearingDate]

example : ¬ referenceOpinionConforms True True True True False := by
  simp [referenceOpinionConforms]

end QuebecLaw.CourtOfAppealReferences.ReferencesAndOpinions
