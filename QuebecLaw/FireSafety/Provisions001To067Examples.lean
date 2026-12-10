import QuebecLaw.FireSafety.Provisions001To067

namespace QuebecLaw.FireSafety.Provisions001To067

example : appliesToFire True False True False False :=
  ⟨trivial, Or.inr trivial, False.elim⟩

example : ¬ appliesToFire True True False True False :=
  fun h => h.2.2 trivial

example : hazardCopiesTimely True True True True 30 :=
  ⟨trivial, trivial, trivial, trivial, by decide⟩

example : ¬ hazardCopiesTimely True True True True 31 :=
  fun h => (by decide : ¬ 31 ≤ 30) h.2.2.2.2

example : ¬ reportInformationMayBeDisclosed True True True False :=
  fun h => h.2.2 trivial

example : ordinaryPlanStartOffset none = 90 := rfl
example : ordinaryPlanStartOffset (some 80) = 80 := rfl

example : revisionMilestonesMet True 8 10 :=
  ⟨trivial, by decide, by decide⟩

example : ¬ exceptionalExtensionEligible True True True False True :=
  fun h => h.2.2.2.1

example : ¬ arbitrationApplicationAvailable True True True True :=
  fun h => h.2.2.2 trivial

example : ¬ trainingValidationDuty True False True :=
  fun h => h.2.1

example : policeReferralRequired True False False True False :=
  ⟨trivial, Or.inr (Or.inr (Or.inl trivial))⟩

example : individualInterventionImmunity True True True False True False :=
  ⟨trivial, trivial, trivial, Or.inr trivial, False.elim⟩

example : ¬ authorityImmunityGate True True True True True False :=
  fun h => h.2.2.2.2.2

example : ¬ schoolBasicProgramAuthorizationMet True True False True :=
  fun h => (h.2 trivial).1

example : boardCompositionMet True True True True 13 :=
  ⟨trivial, trivial, trivial, trivial, rfl⟩

end QuebecLaw.FireSafety.Provisions001To067
