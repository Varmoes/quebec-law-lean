import QuebecLaw.CourtsOfJustice.RemunerationCommitteeAndJudicialCouncil

namespace QuebecLaw.CourtsOfJustice.RemunerationCommitteeAndJudicialCouncil

example : periodicCompensationStudyStartYear 2026 = 2027 := rfl
example : fallbackDesignationParagraphs .municipalJudges = [2, 4, 5] := rfl

example : ¬ remunerationCommitteeCandidateEligible False True False False := by
  simp [remunerationCommitteeCandidateEligible]

example : remunerationAppointmentCycleYear 2026 := by
  unfold remunerationAppointmentCycleYear
  decide

example : ¬ remunerationResolutionComplies True True 31 := by
  simp [remunerationResolutionComplies]

example : judicialCouncilSeatCount .advocate = 2 := rfl

example : ¬ judicialCouncilQuorum False 16 := by
  simp [judicialCouncilQuorum]

example : judicialCouncilSecretaryAppointmentComplies True True 10 5 := by
  simp [judicialCouncilSecretaryAppointmentComplies]

end QuebecLaw.CourtsOfJustice.RemunerationCommitteeAndJudicialCouncil
