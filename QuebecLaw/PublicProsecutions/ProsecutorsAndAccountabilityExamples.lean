import QuebecLaw.PublicProsecutions.ProsecutorsAndAccountability

namespace QuebecLaw.PublicProsecutions.ProsecutorsAndAccountability

example : ¬ speciallyAppointedAttorneyStatus True True True False := by
  simp [speciallyAppointedAttorneyStatus]

example : ¬ prosecutorPoliticalActivityProhibited True .attendPublicPoliticalMeeting := by
  simp [prosecutorPoliticalActivityProhibited]

example : prosecutorPoliticalActivityProhibited True .candidacyMunicipal := by
  simp [prosecutorPoliticalActivityProhibited]

example : chiefAttorneyContestTimely 30 True True .demotion := by
  simp [chiefAttorneyContestTimely]

example : ¬ chiefAttorneyContestTimely 31 True True .interimReliefOfDuties := by
  simp [chiefAttorneyContestTimely]

example : ¬ appropriationExclusionApplies True 32 := by simp [appropriationExclusionApplies]

end QuebecLaw.PublicProsecutions.ProsecutorsAndAccountability
