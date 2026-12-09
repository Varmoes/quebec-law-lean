import QuebecLaw.ConstructionLabour.CompetencyAndElectionOffences

namespace QuebecLaw.ConstructionLabour

example : ¬ unauthorizedLabourReferral .section107_1Association True True True := by
  simp [unauthorizedLabourReferral]

example : unauthorizedLabourReferral .other False True True := by
  simp [unauthorizedLabourReferral]

example : informationCommunicationFine false = ⟨15000, 300000⟩ := rfl

example : ¬ workCredentialSatisfied .specifiedTrade False True False True := by
  simp [workCredentialSatisfied]

example : competencyOffenceFine .failsToShowCredential .legalPerson = ⟨1500, 9000⟩ := rfl
example : competencyRepeatSuspensionParagraph .hiresOrAssignsWithoutGeneralCredential = false :=
  rfl
example : repeatCompetencySuspension true true false = some ⟨1, 3⟩ := rfl
example : repeatCompetencySuspension true true true = some ⟨3, 6⟩ := rfl

example : ¬ competencySuspensionSentenceComplies True True True False False := by
  simp [competencySuspensionSentenceComplies]

example : associationVotingInterferenceFine .individual = ⟨2500, 12500⟩ := rfl

example : ¬ leadershipDisqualification 100 1926 1926 True True True := by
  simp [leadershipDisqualification]

end QuebecLaw.ConstructionLabour
