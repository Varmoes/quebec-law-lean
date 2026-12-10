import QuebecLaw.AssemblyEmployment.Provisions001To092

namespace QuebecLaw.AssemblyEmployment.Provisions001To092

example : memberContributionWithholding false 10000 900 := by
  simp [memberContributionWithholding]

example : memberContributionWithholding true 10000 0 := by
  simp [memberContributionWithholding]

example : annualPensionCredit 10000 175 := by
  simp [annualPensionCredit]

example : ¬ survivingChildAgeAndStudyGate 21 True := by
  simp [survivingChildAgeAndStudyGate]

example : survivingChildAgeAndStudyGate 20 True := by
  simp [survivingChildAgeAndStudyGate]

example : aggregateRetirementPension [10, 20, 30] = 60 := rfl

example : supplementaryReductionCapIn1200ths 4 3 2 = 16 := rfl

example : ¬ inApplicableEdition False (planParticipationDefault True False) := by
  simp [inApplicableEdition]

end QuebecLaw.AssemblyEmployment.Provisions001To092
