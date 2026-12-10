import QuebecLaw.TeachersPension.Provisions068To134

namespace QuebecLaw.TeachersPension.Provisions068To134

example : teacherAnnualContributionTimesTenThousand 1200 100 1000 false =
    808 * 100 + 628 * 900 + 808 * 200 := rfl

example : teacherAnnualContributionTimesTenThousand 1200 100 1000 true = 0 := rfl

example : pensionFormulaExact 50000 40000 10 20 1 26000 := by
  simp [pensionFormulaExact]

example : ¬ eligibleSurvivingChild True True 21 := by
  simp [eligibleSurvivingChild]

example : eligibleSurvivingChild True True 20 := by
  simp [eligibleSurvivingChild]

example : ¬ survivingSpousePensionCap 3000 2001 := by
  simp [survivingSpousePensionCap]

example : ¬ inApplicableEdition False (eligibleSurvivingChild True True 20) := by
  simp [inApplicableEdition]

end QuebecLaw.TeachersPension.Provisions068To134
