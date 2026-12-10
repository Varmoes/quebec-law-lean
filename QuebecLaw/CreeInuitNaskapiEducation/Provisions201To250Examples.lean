import QuebecLaw.CreeInuitNaskapiEducation.Provisions201To250

namespace QuebecLaw.CreeInuitNaskapiEducation.Provisions201To250

example : annualElectionTiming 30 := by
  unfold annualElectionTiming
  decide

example : ¬ annualElectionTiming 31 := by
  unfold annualElectionTiming
  decide

example : ¬ directorGeneralVote 5 8 := by
  unfold directorGeneralVote
  decide

example : directorGeneralVote 6 9 := by
  unfold directorGeneralVote
  decide

example : ¬ remoteParticipation True True False := by
  simp [remoteParticipation]

example : ¬ fallbackNonrenewalNotice True True True True False 45 := by
  simp [fallbackNonrenewalNotice]

example : ¬ inApplicableEdition False (annualElectionTiming 29) := by
  simp [inApplicableEdition]

end QuebecLaw.CreeInuitNaskapiEducation.Provisions201To250
