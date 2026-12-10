import QuebecLaw.HistoricalQuebecFlag.Provisions001To003

namespace QuebecLaw.HistoricalQuebecFlag.Provisions001To003

example : formerlyOfficialQuebecFlag ⟨True, 19480121⟩ True True True := by
  simp [formerlyOfficialQuebecFlag, withinFormerScope]

example : ¬ formerlyOfficialQuebecFlag ⟨True, 19480120⟩ True True True := by
  simp [formerlyOfficialQuebecFlag, withinFormerScope]

example : formerFlagDisplayRequired ⟨True, 19991104⟩ False True := by
  simp [formerFlagDisplayRequired, withinFormerScope]

example : ¬ formerFlagDisplayRequired ⟨True, 19991105⟩ True False := by
  simp [formerFlagDisplayRequired, withinFormerScope]

example : ¬ formerFlagDisplayRequired ⟨False, 19991104⟩ True True := by
  simp [formerFlagDisplayRequired, withinFormerScope]

end QuebecLaw.HistoricalQuebecFlag.Provisions001To003
