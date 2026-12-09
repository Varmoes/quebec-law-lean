import QuebecLaw.IndustrialAccidents.BenefitCostAllocationAndDirectPayment

namespace QuebecLaw.IndustrialAccidents

example : section324_legalHypothecOnEmployerProperty True := trivial

example : section325_assessmentNoticeIsCommissionDecision True := trivial

example : ¬ section326_employerApplicationRequirements True True False :=
  fun application => application.2.2

example : ¬ section327_allUnitsAllocationRequired False False True True True
    .specifiedCostsWithoutInabilityAfterManifestationDay :=
  fun allocation => allocation.2.2 trivial

example : section328_nonAccidentNoiseHearingAllocation false = .allEmployers := rfl

example : ¬ section329_employerApplicationRequirements True False True :=
  fun application => application.2.1

example : section330_mayAllocateToParagraph1OfSection312Reserve True := trivial

example : section330_1_designatedHealthProfessionalServiceCostsIncluded True := trivial

example : ¬ section331_writtenAllocationNoticeRequirement True False :=
  fun duty => duty trivial

example : ¬ section331_1_entryAuthority True True True False := fun authority => authority.2.2.2

example : section331_2_hinderingInspectionProhibited True := trivial

example : ¬ section331_3_inspectorIdentityDuty True True False := fun duty => (duty trivial).2

example : section332_employerPersonallyLiable True True False True :=
  ⟨trivial, trivial, Or.inr trivial⟩

example : ¬ section333_writtenNoticeRequirement True True True 15 :=
  fun notice => (by decide : ¬ 15 ≤ 14) notice.2.2.2

example : ¬ section334_proofDeadlineRequirements 29 True :=
  fun requirements => (by decide : ¬ 30 ≤ 29) requirements.1

example : ¬ section334_1_replacementFilingRequirements True False 75 :=
  fun requirements => Nat.lt_irrefl _ requirements.1

example : section335_terminationTimingRequirement True 30 := ⟨trivial, Nat.le_refl _⟩

example : ¬ section336_securityDefaultTransfersToChapterNine True False True :=
  fun effect => effect.2.1

example : ¬ section337_formerEmployerAnnualShareDuty True True False :=
  fun duty => duty ⟨trivial, trivial⟩

example : section338_employerMayRecoverByCivilAction True := trivial

example : ¬ section339_paymentMethodAgreementEffective True True False :=
  fun effect => effect.2.2

end QuebecLaw.IndustrialAccidents
