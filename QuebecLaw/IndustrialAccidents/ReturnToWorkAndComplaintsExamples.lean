import QuebecLaw.IndustrialAccidents.ReturnToWorkAndComplaints

namespace QuebecLaw.IndustrialAccidents

example : ¬ section234_generalReturnDivisionApplies True False True :=
  fun scope => scope.2 trivial

example : ¬ section235_protectedAbsencePeriod True True := fun period => period.2 trivial

example : section236_reinstatementPriority True True .equivalentAtAnotherEstablishmentOfSameEmployer :=
  ⟨trivial, trivial⟩

example : section237_fixedTermReinstatementEndDate 12 = 12 := rfl

example : ¬ section238_collectiveAgreementAppliesAsIfPresent False True True :=
  fun effects => effects.1

example : ¬ section239_firstSuitableEmploymentEntitlement True True True False :=
  fun right => right.2.2.2

example : section240_statutoryReturnPeriodYears 20 = 1 := rfl

example : section240_statutoryReturnPeriodYears 21 = 2 := rfl

example : section240_withinReturnPeriod False True True := Or.inr ⟨trivial, trivial⟩

example : ¬ section241_continuousAbsencePeriodSuspended .section359Proceeding True False :=
  fun suspension => suspension.2

example : ¬ section242_suitableEmploymentPayAndBenefits True False :=
  fun benefits => benefits trivial

example : section243_injuryBasedHiringRefusalProhibited True True := ⟨trivial, trivial⟩

example : ¬ section247_constructionReturnDivisionApplies True False := fun scope => scope.2

example : ¬ section248_constructionReinstatementRight True True False True := fun right => right.2.2.1

example : section249_certificateRenewalProtection .apprentice True True True :=
  ⟨trivial, trivial, trivial⟩

example : section252_commissionExclusiveComplaintJurisdiction True := trivial

example : ¬ section253_complaintRequirements True True 31 :=
  fun complaint => (by decide : ¬ 31 ≤ 30) complaint.2.2

example : ¬ section254_commissionMayReconcile True False := fun authority => authority.2

example : section255_presumesInjuryOrExerciseOfRightCausedMeasure True False True :=
  ⟨trivial, Or.inr trivial⟩

example : ¬ section255_employerRebuttalBurden True False := fun duty => duty trivial

end QuebecLaw.IndustrialAccidents
