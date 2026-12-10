import QuebecLaw.FinancialDistribution.HistoricalRepresentativeCertificateTransitions

namespace QuebecLaw.FinancialDistribution.HistoricalRepresentativeCertificateTransitions

example : deemedMortgageQualificationsValidOn 20220430 True :=
  ⟨trivial, by decide, Nat.le_refl _⟩

example : ¬ historicalSupplementalRegistrationTimely 20220501 True True :=
  fun h => (by decide : ¬ 20220501 ≤ 20220430) h.2.2

example : priorMortgagePracticeCountable 20230430 True True :=
  ⟨by decide, Nat.le_refl _, trivial, trivial⟩

example : ¬ extraMortgageSupervisorCheckApplies 20250501 True :=
  fun h => (by decide : ¬ 20250501 ≤ 20250430) h.2.1

example : initialRenewalCompliant True True 20200701 :=
  fun _ => ⟨trivial, Nat.le_refl _⟩

example : ¬ pre2016EquivalentExamValid 20160101 True True True :=
  fun h => (by decide : ¬ 20160101 < 20160101) h.1

example : newMinimumQualificationsRequired 20160101 True False :=
  ⟨Nat.le_refl _, trivial, id⟩

end QuebecLaw.FinancialDistribution.HistoricalRepresentativeCertificateTransitions
