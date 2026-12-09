import QuebecLaw.Family.SeparationDivorceAndCivilUnion

namespace QuebecLaw.Family

example : ¬ article509_immediateSurvivorshipRights False := id

example : ¬ article510_separationGiftTreatment True True True False .deferInterVivosPayment :=
  fun ground => ground.2.2.2

example : article511_supportMayBeOrdered .subsequently := trivial

example : ¬ article512_circumstancesConsidered True (fun _ => True) (fun _ => False) :=
  fun considered => considered trivial .ageAndHealth trivial

example : article513_childBenefitsAndParentalPositionsPreserved True True := ⟨trivial, trivial⟩

example : article514_childDecisionRequirements .whenGranting True True True False False :=
  ⟨trivial, trivial, trivial, id⟩

example : ¬ article515_separationOfPropertyContinues True := fun continued => continued trivial

example : article516_marriageDissolves False True := Or.inr trivial

example : ¬ article517_quebecProcedureApplies True False := fun applies => applies.2

example : article518_effectiveDateBetweenSpouses 7 (some 5) = 5 := rfl

example : article519_spouseToSpouseGiftLapses True True True True :=
  ⟨trivial, trivial, trivial, trivial⟩

example : ¬ article520_otherGiftCourtOrderGround True True False .deferInterVivosPayment :=
  fun ground => ground.2.2

example : article521_sameChildEffects (fun _ : Unit => True) (fun _ => True) := fun _ => Iff.rfl

example : ¬ article521_1_formationRequirements ⟨17, True, True⟩ ⟨18, True, True⟩ False :=
  fun formation => (by decide : ¬ 18 ≤ 17) formation.1

example : article521_2_religiousMinisterCannotBeCompelled True True := ⟨trivial, trivial⟩

example : article521_3_adaptedMarriageSolemnizationRules True True := ⟨trivial, trivial⟩

example : article521_4_mayOppose True False True := ⟨trivial, Or.inr trivial⟩

example : article521_5_proofRequirements True True True False False :=
  Or.inl ⟨trivial, fun _ => trivial⟩

example : ¬ article521_5_proofRequirements True True False False True :=
  fun proof => proof.elim (fun status => status.2 trivial) And.left

example : ¬ article521_6_derogationPermitted := id

example : article521_7_familyConnectionCreated True := trivial

example : article521_8_defaultPartnershipOfAcquests False := id

example : ¬ article521_9_courtDecisionRequirements False True := fun requirements => requirements.1

end QuebecLaw.Family
