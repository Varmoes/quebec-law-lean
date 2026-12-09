import QuebecLaw.Persons.AbsenceAndDeathJudgment

namespace QuebecLaw.Persons

example : article84_isAbsentee True True False False := ⟨trivial, trivial, id, id⟩

example : ¬ article85_presumedAlive True False True :=
  fun presumption => presumption.2.2 trivial

example : article86_tutorMayBeAppointed True False True .neglects :=
  ⟨trivial, Or.inr trivial, trivial⟩

example : ¬ article86_tutorMayBeAppointed True True True .acting :=
  fun appointment => appointment.2.2

example : article87_mayApplyForAbsenteeTutorship False False True := Or.inr (Or.inr trivial)

example : ¬ article87_minorTutorshipRuleApplies True 217 :=
  fun applies => applies.2 rfl

example : article88_courtFixesAllocation False True True True .absenteeSupportObligation :=
  fun _ => ⟨trivial, trivial⟩

example : article89_mayApplyForPatrimonialLiquidation True .parentalUnionSpouse :=
  ⟨trivial, trivial⟩

example : ¬ article89_mayApplyForPatrimonialLiquidation False .tutor :=
  fun eligibility => eligibility.1

example : article90_tutorshipTerminates False True False False := Or.inr (Or.inl trivial)

example : article91_superiorForceTutorshipAvailable True True True :=
  ⟨trivial, trivial, trivial⟩

example : article92_deathJudgmentMayBePronounced True False False True True True :=
  ⟨trivial, Or.inr ⟨Or.inr trivial, trivial, trivial⟩⟩

example : ¬ article92_deathJudgmentMayBePronounced True False True False True False :=
  fun judgment => judgment.2.elim id (fun early => early.2.2)

example : article93_judgmentParticularsSatisfied True True (fun _ => False) (fun _ => False) :=
  ⟨trivial, trivial, fun _ known => known⟩

example : article94_deathDateAllowed 7 6 (· = 6) :=
  Or.inr ⟨by decide, rfl⟩

example : article94_deathPlaceRequirement False "Québec" "Québec" := fun _ => rfl

example : article95_deathJudgmentHasSameEffects (fun _ : Unit => True) (fun _ => True) :=
  fun _ => Iff.rfl

example : article96_correctedDates 7 5 = ⟨5, 5⟩ := rfl

example : article96_correctedDates 7 8 = ⟨7, 8⟩ := rfl

end QuebecLaw.Persons
