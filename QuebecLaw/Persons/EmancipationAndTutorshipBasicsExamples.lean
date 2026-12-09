import QuebecLaw.Persons.EmancipationAndTutorshipBasics

namespace QuebecLaw.Persons

example : article167_declarationEmancipationTime True True True 16 (· = 3) 3 :=
  ⟨trivial, Nat.le_refl _, trivial, trivial, rfl⟩

example : ¬ article167_declarationEmancipationTime True True True 15 (· = 3) 3 :=
  fun emancipation => (by decide : ¬ 16 ≤ 15) emancipation.2.1

example : article168_courtMayGrantSimpleEmancipation True True False False :=
  ⟨trivial, trivial, id⟩

example : article169_tutorDuties True True := ⟨trivial, trivial⟩

example : article170_simpleEmancipationEffects True False False := ⟨trivial, id, id⟩

example : article171_emancipatedMinorDomicileAndAuthority True False := ⟨trivial, id⟩

example : ¬ article172_giftPermitted True True := fun gift => gift.2 trivial

example : ¬ article173_missingAssistanceRemedyPrerequisite False False :=
  fun prerequisite => prerequisite.2

example : article174_authorizationRequirement .alienateImmovable True True := ⟨trivial, trivial⟩

example : article175_courtMayGrantFullEmancipation True True True True True False False :=
  ⟨trivial, trivial, trivial, trivial, trivial, id⟩

example : article176_fullEmancipationCivilExerciseEffect True := trivial

example : ¬ article176_1_certificateStatesCorrectKind .simple .full := by
  intro kind
  cases kind

example : article177_tutorshipPurposes True True True True := ⟨trivial, trivial, trivial, trivial⟩

example : ¬ article178_designationSourceFitsKind .suppletive .court := id

example : ¬ article179_eligibleForPersonalOffice False True True := fun eligible => eligible.1

example : ¬ article180_dativeTutorshipCompulsionException True False True False :=
  fun exception => exception.2.elim id And.right

example : ¬ article181_tutorHeirResponsibilities False True True False False :=
  fun duties => duties.2.2 ⟨trivial, id⟩

example : article182_tutorshipAttachedToOffice False True := Or.inr trivial

example : article183_parentPropertyAdministrationRemunerationException True True True True :=
  ⟨trivial, trivial, trivial, trivial⟩

example : ¬ article184_dativeTutorRemunerationRequirements False True False True False True := by
  rintro ⟨_, court | parent | liquidator⟩
  · exact court.1
  · exact parent
  · exact liquidator.2

end QuebecLaw.Persons
