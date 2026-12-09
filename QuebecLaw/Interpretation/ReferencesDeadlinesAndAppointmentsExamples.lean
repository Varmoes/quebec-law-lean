import QuebecLaw.Interpretation.ReferencesDeadlinesAndAppointments

namespace QuebecLaw.Interpretation

example : ¬ section46_abbreviatedReferenceSufficient False := id

example : section47_designatedForm (fun n => if n = 2 then some "Form B" else none) 2 =
    some "Form B" := rfl

example : section48_variantDoesNotCauseNullity True := trivial

example : ¬ section49_tenseDoesNotDisplaceApplication False := id

example : ¬ section50_presentTenseAloneEstablishesDeclaratoryOrRetroactiveEffect := id

example : section51_effectOfModal .must = .imperative := rfl

example : section51_effectOfModal .may = .permissive := rfl

example : ¬ section52_extensionRequired False True False :=
  fun extension => extension.elim id And.right

example : section52_extensionRequired False True True := Or.inr ⟨trivial, trivial⟩

example : ¬ section52_nextFollowingWorkingDay (fun _ => True) 3 5 :=
  fun next => next.2.2 4 (by decide) (by decide) trivial

example : ¬ section53_masculineIncludesBothSexes True := fun inclusion => inclusion trivial

example : ¬ section54_singularExtendsToSeveral True False := fun extension => extension.2

example : section55_advanceAppointmentRequirements True True 10 40 40 :=
  ⟨trivial, trivial, by decide, by decide, rfl⟩

example : ¬ section55_proclamationOrOrderAppointmentRestriction True 11 10 :=
  fun restriction => (by decide : ¬ 11 ≤ 10) (restriction trivial)

example : ¬ section55_1_priorCaseMayBeConcluded True True False :=
  fun qualifies => qualifies.2.2

end QuebecLaw.Interpretation
