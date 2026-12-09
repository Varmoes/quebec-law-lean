import QuebecLaw.OccupationalHealthAndSafety.SafetyRepresentativesAndLiaisons

namespace QuebecLaw.OccupationalHealthAndSafety

example : ¬ section87_designationDuty True False := fun duty => duty trivial

example : ¬ section87_1_fallbackDesignationDuty True True False :=
  fun duty => (duty trivial).2

example : ¬ section88_designationRequired 20 False True :=
  fun designation => Nat.lt_irrefl _ designation.1

example : ¬ section88_1_commissionMayRequireRepresentative False True :=
  fun authority => authority.1

example : ¬ section89_usesSection72DesignationProcedure True False :=
  fun duty => duty trivial

example : ¬ section90_committeeDisclosureDuty True False True :=
  fun duty => (duty trivial).1

example : ¬ section91_trainingLeaveAndExpenses True False True :=
  fun benefits => benefits.1 trivial

example : section92_necessaryTimeOffForFunction .refusalIntervention := trivial

example : ¬ section92_necessaryTimeOffForFunction .inspectWorkplaces := id

example : section92_regulatoryWorkerCount 30 7 true = 23 := rfl

example : ¬ section93_noticeRequired True False := fun duty => duty trivial

example : ¬ section94_employerDuties True False True := fun duty => duty.2.1

example : section96_representativeDeemedAtWork True := trivial

example : section97_adverseMeasureProhibited True True .discrimination := ⟨trivial, id⟩

example : ¬ section97_adverseMeasureProhibited True True .dismissal :=
  fun prohibition => prohibition.2 trivial

example : ¬ section97_1_liaisonAppointmentDuty True False := fun duty => duty trivial

example : section97_2_isLiaisonFunction .complainToCommission := trivial

example : ¬ section97_3_employerReplyRequirement True 31 :=
  fun reply => (by decide : ¬ 31 ≤ 30) reply.2

example : section97_4_ruleAppliesWithAdaptations .protection97 := trivial

example : ¬ section97_5_liaisonTrainingRequirements False True :=
  fun training => training.1

end QuebecLaw.OccupationalHealthAndSafety
