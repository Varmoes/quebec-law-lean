import QuebecLaw.AdministrativeJustice.SocialAffairsSchedule

namespace QuebecLaw.AdministrativeJustice.SocialAffairsSchedule

example : clause .roadSafety560 = "3(2.2)" := rfl

example : withinScheduleJurisdiction .roadSafety560 ⟨"C-24.2", some "560(1)"⟩ True := by
  simp [withinScheduleJurisdiction, references]

example : ¬ withinScheduleJurisdiction .roadSafety560 ⟨"C-24.2", some "560(2)"⟩ True := by
  simp [withinScheduleJurisdiction, references]

example : ¬ withinScheduleJurisdiction .healthCertificate ⟨"S-4.2", some "346.0.16"⟩ False := by
  simp [withinScheduleJurisdiction, references]

example : ¬ paymentExemptionIssueCovered False False True := by
  simp [paymentExemptionIssueCovered]

example : healthProfessionalApplicant False False False True := by
  simp [healthProfessionalApplicant]

example : withinScheduleJurisdiction .immigrationMinisterDecision ⟨"I-0.2.1", some "72"⟩ True := by
  simp [withinScheduleJurisdiction, references]

end QuebecLaw.AdministrativeJustice.SocialAffairsSchedule
