import QuebecLaw.ConsumerProtection.RegulationAndTransition

namespace QuebecLaw.ConsumerProtection.RegulationAndTransition

example : tribunalContestationAvailable .presidentOrder True 30 := by
  unfold tribunalContestationAvailable
  decide

example : ¬ tribunalContestationAvailable .presidentOrder True 31 := by
  unfold tribunalContestationAvailable
  decide

example : ¬ notBarredByPenaltyDecisionRestriction .monetaryAdministrativePenalty .other := by
  unfold notBarredByPenaltyDecisionRestriction
  decide

example : contestedNoticeInterestPeriod true 10 40 = some 30 := rfl
example : contestedNoticeInterestPeriod true 40 10 = none := rfl
example : section350ParagraphAvailable "d.11.1" false = true := by native_decide
example : section350ParagraphAvailable "c.1" false = false := by native_decide
example : section350ParagraphAvailable "g.9" false = false := by native_decide
example : section350ParagraphAvailable "g.12" true = true := by native_decide
example : section350ParagraphAvailable "m" true = false := by native_decide

example : ¬ draftRegulationAdoptionRequirementsMet True 29 := by
  unfold draftRegulationAdoptionRequirementsMet
  decide

example : regulationCommencement 20 (some 25) = 25 := rfl
example : regulationCommencement 20 none = 20 := rfl
example : responsibleMinister "318.5" = .finance := rfl
example : responsibleMinister "318.6" = .finance := rfl

end QuebecLaw.ConsumerProtection.RegulationAndTransition
