import QuebecLaw.Family.AdoptionEffectsAndRecognition

namespace QuebecLaw.Family

example : ¬ article574_foreignAdoptionRecognitionRequirements True False False False True True False :=
  fun requirements => requirements.2.2.2

example : article574_1_customaryAdoptionRecognitionForm True True True :=
  fun _ => ⟨trivial, trivial⟩

example : article575_deceasedAdopterDoesNotBarGrant True := trivial

example : ¬ article576_nameAssignmentGround True True 3 .constructedSurname :=
  fun ground => (by decide : ¬ 3 ≤ 2) ground.2.2

example : ¬ article577_filiationSucceeds True True False :=
  fun succeeds => succeeds.2 trivial

example : ¬ article577_1_originRightsAndDutiesCease True
    .customaryAdoptionCertificateNotifiedToRegistrar :=
  fun cease => cease trivial

example : article578_collateralUnionCourtException True True .parentalUnion := ⟨trivial, trivial⟩

example : article578_1_rolesWhenOneParentBiologicallyRelated .female = (.mother, .father) := rfl

example : article579_courtContactDeterminationGround 12 True True False True True False :=
  ⟨Or.inl ⟨by decide, by decide, trivial, trivial⟩, trivial, trivial,
    fun impossible => (by decide : ¬ 14 ≤ 12) impossible⟩

example : ¬ article579_courtContactDeterminationGround 14 True True True True True False :=
  fun ground => ground.2.2.2 (Nat.le_refl _)

example : article580_effectiveFromPlacementOrder 3 = 3 := rfl

example : article581_effectsAndDate false (.customaryAdoptionElsewhereInCanada 6) =
    some (.customaryAdoptionCertificate, 6) := rfl

example : ¬ article582_courtMayPermitFileExamination .research True True False True :=
  fun permission => permission.2.2.1

end QuebecLaw.Family
