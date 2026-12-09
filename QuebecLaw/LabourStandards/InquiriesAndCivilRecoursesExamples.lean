import QuebecLaw.LabourStandards.InquiriesAndCivilRecourses

namespace QuebecLaw.LabourStandards

example : section105_commissionMayInquireOnOwnInitiative := trivial

example : ¬ section106_mayDeclineInquiry False False := fun refusal => refusal.elim id id

example : ¬ section107_refusalOrGroundlessNoticeDuty True False True True False :=
  fun duty => (duty (Or.inl trivial)).2.2

example : ¬ section107_1_reviewRequestRequirements True 31 :=
  fun request => (by decide : ¬ 31 ≤ 30) request.2

example : ¬ section108_inquiryPowerOrImmunity True True .imposeImprisonment := id

example : ¬ section109_mayInspect True True True False := fun authority => authority.2.2.2

example : ¬ section110_copyAdmissibleWithOriginalProbativeValue True False :=
  fun admissibility => admissibility.2

example : section111_paymentDeadlineDaysFromSending = 20 := rfl

example : ¬ section112_commissionMayPay True False True := fun authority => authority.2.1

example : ¬ section113_commissionMayActForEmployee False := id

example : section114_additionalClaim True 100 20 := ⟨trivial, rfl⟩

example : section115_prescriptionStart true 10 25 = 25 := rfl

example : section116_suspensionMonthsFromMailing = 6 := rfl

example : section118_commissionRecoursePrescriptionStart .secretRebate 19 = 19 := rfl

example : section119_amountForJurisdiction [10, 20, 40] id = 70 := rfl

example : section119_1_heardAndDecidedByPreference True := trivial

example : ¬ section120_employerMustRemitToCommission True True :=
  fun requirement => requirement.2 trivial

example : ¬ section121_assistanceRepaymentDeductionDuty True True False :=
  fun duty => (duty trivial).2

example : section121_1_tribunalFilingPreventsCommissionFilingObjection True := trivial

example : ¬ section121_2_agreementOrDecreeRecourseRequirement True False False :=
  fun requirement => (requirement trivial).elim id id

example : ¬ section121_3_diligentInquiryDuty True False True :=
  fun duty => (duty trivial).1

example : ¬ section121_4_postRefusalReferralRequestRequirements True True True 31 :=
  fun request => (by decide : ¬ 31 ≤ 30) request.2.2.2

example : ¬ section121_5_commissionMustRefer True True True False :=
  fun duty => duty ⟨trivial, trivial, trivial⟩

example : section121_6_commissionMayRepresentEmployee True := trivial

example : section121_7_adaptedTribunalRulesAndLabourCode100_12Apply True True := ⟨trivial, trivial⟩

example : ¬ section121_8_tribunalMayOrderRemedy True True False .indemnityForResultingLoss :=
  fun remedy => remedy.2.2

end QuebecLaw.LabourStandards
