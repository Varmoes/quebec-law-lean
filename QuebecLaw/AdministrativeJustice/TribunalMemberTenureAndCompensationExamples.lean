import QuebecLaw.AdministrativeJustice.TribunalMemberTenureAndCompensation

namespace QuebecLaw.AdministrativeJustice.TribunalMemberTenureAndCompensation

example : aptitudeValidityMonths none = 18 := rfl
example : aptitudeValidityMonths (some 30) = 30 := rfl
example : ¬ terminationPermitted .unlisted True := id
example : ¬ disciplinaryDismissalPermitted True False := fun dismissed => dismissed.2
example : nonDisciplinaryRemovalPermitted True False := Or.inl trivial
example : ¬ mayConcludeCaseAsSupernumerary True True True False True :=
  fun permitted => permitted.2.2.2.1
example : regulationEffectiveDayAfterPublication none = 15 := rfl
example : regulationEffectiveDayAfterPublication (some 10) = 15 := rfl
example : regulationEffectiveDayAfterPublication (some 20) = 20 := rfl
example : ¬ fixedOrdinaryRemunerationReductionPermitted True False :=
  fun permitted => permitted.2
example : leadershipDesignationPermitted .vicePresident True True False True :=
  ⟨trivial, trivial, Or.inr trivial⟩

end QuebecLaw.AdministrativeJustice.TribunalMemberTenureAndCompensation
