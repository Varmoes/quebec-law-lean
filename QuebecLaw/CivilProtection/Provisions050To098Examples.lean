import QuebecLaw.CivilProtection.Provisions050To098

namespace QuebecLaw.CivilProtection.Provisions050To098

example : ¬ nationalEmergencyDeclarationAvailable 10 True True True False :=
  fun h => h.1

example : nationalEmergencyDeclarationAvailable 10 True True True True :=
  ⟨True.intro, True.intro, True.intro, True.intro, by decide⟩

example : nationalEmergencyRenewalAvailable 30 True True True True True :=
  ⟨True.intro, True.intro, True.intro, True.intro, Or.inr ⟨True.intro, by decide⟩⟩

example : ¬ nationalEmergencyRenewalAvailable 11 True True True False True := by
  intro h
  rcases h.2.2.2.2 with normal | extended
  · exact (by decide : ¬ 11 ≤ 10) normal
  · exact extended.1

example : ¬ preventionOrLossMakesApplicantIneligible True False True True True :=
  fun h => h.2.1 True.intro

example : preventionOrLossMakesApplicantIneligible False True False True True :=
  ⟨True.intro, False.elim, Or.inl True.intro⟩

example : ¬ recipientMustRepay True True False True :=
  fun h => h.2.2 ⟨True.intro, False.elim⟩

example : programDecisionReviewApplicationGate True True False True False True True :=
  ⟨True.intro, True.intro, True.intro, False.elim, True.intro, Or.inr True.intro⟩

example : ¬ employeeEmergencyAbsenceSanctionProhibited True True True False True :=
  fun h => h.2.2.2.2

end QuebecLaw.CivilProtection.Provisions050To098
