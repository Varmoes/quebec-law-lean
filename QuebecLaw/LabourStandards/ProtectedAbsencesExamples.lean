import QuebecLaw.LabourStandards.ProtectedAbsences

namespace QuebecLaw.LabourStandards

example : ¬ section79_1_personalAbsenceAllowed .sickness True 1 :=
  fun leave => leave.1 trivial

example : ¬ section79_1_crimeRelatedAbsenceTiming 10 12 20 (some 15) :=
  fun timing => (by decide : ¬ 15 ≤ 12) timing.1

example : ¬ section79_1_1_circumstantialCrimeGround True True False :=
  fun grounds => grounds.2.1 trivial

example : section79_1_2_injuryContextQualifies .assistingPeaceOfficerArresting True := trivial

example : ¬ section79_2_employerMayRequestDocument True True 3 :=
  fun request => request.2 ⟨trivial, Nat.le_refl _⟩

example : ¬ section79_3_planParticipationProtection True False True :=
  fun plan => plan.2 trivial

example : ¬ section79_4_returnRequirements False True False :=
  fun requirements => requirements.2 id

example : ¬ section79_5_returnRightsPreserved True False := fun duty => duty trivial

example : ¬ section79_6_noAdditionalBenefitArisesSolelyFromLeave False True :=
  fun restriction => restriction trivial

example : section79_6_1_relativeUnderSections79_7Through79_8_1 .curatorOrPersonUnderCuratorship :=
  trivial

example : ¬ section79_7_employerMayRequestDocument True True :=
  fun request => request.2 trivial

example : section79_8_seriousIllnessOrAccidentAbsence True True True False true 36 :=
  ⟨trivial, trivial, Or.inl trivial, Nat.le_refl _⟩

example : ¬ section79_8_1_seriousPotentiallyFatalIllnessAbsence True True False True False 5 :=
  fun leave => leave.2.2.2.1

example : section79_9_childCrimeInjuryExtension True True True 104 :=
  ⟨trivial, trivial, trivial, Nat.le_refl _⟩

example : section79_10_endWhenChildFound 30 (some 10) = 21 := rfl

example : section79_10_1_childDeathAbsence True 104 := ⟨trivial, Nat.le_refl _⟩

example : section79_11_coveredDeathAbsence .parent True 104 := ⟨trivial, Nat.le_refl _⟩

example : ¬ section79_12_crimeRelatedDeathAbsence True False 100 := fun leave => leave.2.1

example : ¬ section79_13_circumstantialRule True False True .spouseOrAdultChildCrimeDeath :=
  fun rule => rule.2.2 trivial

example : section79_14_crimeInterventionSupportsFamilyLeave True .lawfulPreventionOrAttempt True :=
  ⟨trivial, trivial⟩

example : ¬ section79_15_sameChildNewEventCombinedCap True 0 729 :=
  fun cap => (by decide : ¬ 729 ≤ 0 + 104 * 7) (cap trivial)

example : ¬ section79_16_combinedRemunerationCap 2 := fun cap => Nat.lt_irrefl _ cap

end QuebecLaw.LabourStandards
