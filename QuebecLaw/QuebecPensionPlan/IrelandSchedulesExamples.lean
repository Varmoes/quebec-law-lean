import QuebecLaw.QuebecPensionPlan.IrelandSchedules

namespace QuebecLaw.QuebecPensionPlan.IrelandSchedules

private def applicable : Context := ⟨fun _ => True, fun _ => True⟩
private def agreementOnly : Context := ⟨fun _ => True, fun _ => False⟩

example : postingRetainsSendingLaw applicable 24 True True True False :=
  ⟨trivial, trivial, trivial, trivial, Or.inl (by decide)⟩

example : ¬ postingRetainsSendingLaw applicable 25 True True True False :=
  fun h => h.2.2.2.2.elim (by decide : ¬ 25 ≤ 24) id

example : dualCrewEmploymentLaw applicable true True .ireland := ⟨trivial, trivial, rfl⟩

example : ¬ foreignPeriodTotalisable applicable True True False True := fun h => h.2.2.2.1

example : quebecRecognizesContributionYear applicable 13 True True :=
  ⟨trivial, trivial, trivial, by decide⟩

example : irelandRecognizesFiftyTwoWeeks applicable 1966 false True True 52 :=
  ⟨trivial, trivial, trivial, by decide, rfl⟩

example : ¬ irelandRecognizesFiftyTwoWeeks applicable 1970 true True True 52 :=
  fun h => (by decide : ¬ 1971 ≤ 1970) h.2.2.2.1

example : equivalentClaimDeemedFiled applicable True False True := ⟨trivial, trivial, Or.inr trivial⟩

example : ¬ coverageCertificateRequired agreementOnly True True True := fun h => h.1

example : annualStatisticsExchangeComplies applicable True True True :=
  ⟨trivial, trivial, trivial, trivial⟩

example : quebecProratedFlatRate applicable True 20 40 600 300 :=
  ⟨trivial, trivial, by decide, by decide, by decide⟩

example : irishProratedBenefit applicable True True 60 40 500 300 :=
  ⟨trivial, trivial, trivial, by decide, by decide⟩

example : irelandNotRequiredToAward applicable 51 False := ⟨trivial, by decide, not_false⟩

example : earlyTotalisedClaimRightDate applicable True True True True 100 120 120 :=
  ⟨trivial, trivial, trivial, trivial, trivial, by decide⟩

end QuebecLaw.QuebecPensionPlan.IrelandSchedules
