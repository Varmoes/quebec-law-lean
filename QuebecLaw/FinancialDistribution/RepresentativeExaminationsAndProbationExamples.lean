import QuebecLaw.FinancialDistribution.RepresentativeExaminationsAndProbation

namespace QuebecLaw.FinancialDistribution.RepresentativeExaminationsAndProbation

example : yearsAfterThirdFailureBeforeInitialRegistration .mortgage = 1 := rfl
example : examinationReviewRequestTimely 31 True := Or.inr trivial
example : ¬ repeatProbationEligible True True False 2 := fun h => h.2.2 (Nat.le_refl _)
example : probationDurationCompliant .sectorClass 6 7 28 :=
  ⟨rfl, by decide, by decide, by decide⟩
example : changeNotificationTimely true 30 := Nat.le_refl _
example : ¬ supervisorChangeWithoutAffectingDuration True 9 :=
  fun h => (by decide : ¬ 10 ≤ 9) h.2
example : ¬ supervisorTraineeCountCompliant 6 := by unfold supervisorTraineeCountCompliant; decide
example : ¬ replacementSupervisorCompliant True True True False := fun h => h.2.2 trivial

end QuebecLaw.FinancialDistribution.RepresentativeExaminationsAndProbation
