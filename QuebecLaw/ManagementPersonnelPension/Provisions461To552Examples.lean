import QuebecLaw.ManagementPersonnelPension.Provisions461To552

namespace QuebecLaw.ManagementPersonnelPension.Provisions461To552

private def verified : Applicability := ⟨True⟩

example : transitionMembershipUnderOrder verified True True 20010201 20010201 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : transitionalContributionRate verified True True 20011231 100 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : transitionalContributionRate verified True True 20020101 450 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ¬ formerScheduleVIInterestApplies verified True 20010801 :=
  fun h => (by decide : ¬ 20010801 < 20010801) h.2.2

example : ¬ transferredBenefitContinuesUnderManagementPlan verified True True True True :=
  fun h => h.2.2.2.1 trivial

example : transitionContributionDifference verified True True True True 130 100 30 :=
  ⟨trivial, trivial, trivial, trivial, trivial, by decide⟩

example : runningTimeLimitContinues verified True True True 12 12 :=
  ⟨trivial, trivial, trivial, trivial, rfl⟩

example : ¬ runningTimeLimitContinues verified True True True 12 0 :=
  fun h => (by decide : ¬ 0 = 12) h.2.2.2.2

example : ¬ formerTransferAgreementDeemed verified True True :=
  fun h => h.2.2 trivial

example : planCommencement verified .ordinary 20010101 20010120 :=
  ⟨trivial, by decide⟩

example : ¬ planCommencement verified .conservatory 20010101 20010120 :=
  fun h => (by decide : ¬ 20010120 ≤ 20010101) h.2

example : ¬ formerMiscellaneousAndFinalRulesContinue ⟨False⟩ True False :=
  fun h => h.1

end QuebecLaw.ManagementPersonnelPension.Provisions461To552
