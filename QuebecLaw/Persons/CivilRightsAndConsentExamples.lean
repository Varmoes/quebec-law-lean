import QuebecLaw.Persons.CivilRightsAndConsent

namespace QuebecLaw.Persons

example : article1_humanPersonalityAndEnjoyment True True True :=
  fun _ => ⟨trivial, trivial⟩

example : ¬ article2_patrimonyOperationWithinStatutoryExtent (fun _ => False) .division := id

example : article3_holdsNamedPersonalityRights (fun _ => True) := fun _ => trivial

example : article4_representationProvided True := trivial

example : article5_exerciseUsesCivilNames ⟨"Roy", "Lou", "Roy", "Lou"⟩ "Roy" "Lou" :=
  ⟨rfl, rfl, rfl, rfl⟩

example : ¬ article6_exerciseCompliesWithGoodFaith False := id

example : article7_exerciseProhibited True False False := Or.inl trivial

example : ¬ article7_exerciseProhibited False True False :=
  fun prohibition => prohibition.elim id And.right

example : ¬ article8_renunciationWithinPublicOrder False := id

example : ¬ article9_derogationAllowed .publicOrderRule := id

example : article10_interferenceConsentRequirementSatisfied True False False False :=
  Or.inl trivial

example : ¬ article10_interferenceConsentRequirementSatisfied False True True False :=
  fun authorization => authorization.elim id (fun consent => consent.2.2)

example : article11_defaultWithdrawalPermitted False .verbal 10 := id

example : article11_substituteMayDecide True False True none :=
  ⟨trivial, rfl, Or.inr trivial⟩

example (decision : CareDecision) : ¬ article11_substituteMayDecide True True True (some decision) :=
  fun eligibility => by cases eligibility.2.1

example : article12_substituteDecisionRequirements .refusal ⟨True, True, False, False, False⟩ :=
  ⟨trivial, trivial, trivial⟩

example : ¬ article12_substituteDecisionRequirements .consent ⟨True, True, True, True, False⟩ :=
  fun requirements => requirements.2.2.2.2

end QuebecLaw.Persons
