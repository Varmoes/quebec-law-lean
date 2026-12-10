import QuebecLaw.StudentFinancialAssistance.RegulationSchedules

namespace QuebecLaw.StudentFinancialAssistance.RegulationSchedules

example : ¬ isEmploymentIncome .grossEmployment 2020 20200831 True False False True True := by
  intro h
  exact (h.2.2 rfl).2.2 ⟨True.intro, Or.inl ⟨rfl, by decide, by decide⟩⟩

example : isEmploymentIncome .grossEmployment 2020 20200901 True False False True True := by
  refine ⟨True.intro, True.intro, fun _ => ⟨False.elim, False.elim, ?_⟩⟩
  intro h
  have outside : ¬ coveredHealthEmploymentWindow 2020 20200901 := by
    unfold coveredHealthEmploymentWindow
    decide
  exact outside h.2

example : ¬ isOtherIncome (.governmentAllowance .canadaDisabilityBenefit) True True := by
  intro h
  have impossible : GovernmentAllowanceKind.canadaDisabilityBenefit ≠ .other := by decide
  exact impossible (h.2.2 .canadaDisabilityBenefit rfl)

example : countedSupportAmount 700000 0 100000 True True :=
  ⟨True.intro, True.intro, rfl⟩

example : countedSupportAmount 1199999 2 0 True True :=
  ⟨True.intro, True.intro, rfl⟩

example : contributionCents .parentsLivingTogether 75000 = 0 := by decide
example : contributionCents .parentsLivingTogether 75001 = 19 := by decide
example : contributionCents .parentsLivingTogether 102000 = 513000 := by decide
example : contributionCents .parentsLivingTogether 102001 = 513029 := by decide
example : contributionCents .parentWithoutSpouseOrSponsor 102001 = 803039 := by decide
example : contributionCents .spouse 113001 = 1310049 := by decide

example : ¬ contributionMatchesSchedule .spouse 113001 1310049 False :=
  fun h => h.1

end QuebecLaw.StudentFinancialAssistance.RegulationSchedules
