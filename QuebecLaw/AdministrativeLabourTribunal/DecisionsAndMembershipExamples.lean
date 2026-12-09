import QuebecLaw.AdministrativeLabourTribunal.DecisionsAndMembership

namespace QuebecLaw.AdministrativeLabourTribunal.DecisionsAndMembership

example : witnessIndemnityPayer true false true true = none := rfl
example : witnessIndemnityPayer true false false true = some .tribunal := rfl
example : panelMajority 3 2 := by unfold panelMajority; decide
example : ¬ panelMajority 2 1 := by unfold panelMajority; decide
example : compliantDefaultDecisionTiming True 3 9 := ⟨by decide, fun _ => by decide⟩
example : ¬ compliantDefaultDecisionTiming True 3 10 :=
  fun compliance => (by decide : ¬ 10 ≤ 9) (compliance.2 trivial)
example : ¬ mayReviewOrRevoke True .invalidatingDefect True :=
  fun review => review.2 rfl trivial
example : reviewResponseDeadline false = .daysFromReceipt 30 := rfl
example : reviewResponseDeadline true = .presidentSpecified := rfl
example : ¬ specialContemptRuleApplies True True True True False False :=
  fun rule => rule.1 trivial
example : qualificationValidityMonths none = 18 := rfl
example : qualificationValidityMonths (some 12) = 12 := rfl
example : renewalBlocked True False 3 0 := Or.inl ⟨trivial, by decide⟩
example : permittedTermLength 48 True True False :=
  Or.inr ⟨by decide, by decide, trivial, Or.inl trivial⟩

end QuebecLaw.AdministrativeLabourTribunal.DecisionsAndMembership
