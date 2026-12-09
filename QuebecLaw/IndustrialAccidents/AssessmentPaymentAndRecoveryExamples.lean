import QuebecLaw.IndustrialAccidents.AssessmentPaymentAndRecovery

namespace QuebecLaw.IndustrialAccidents.AssessmentPaymentAndRecovery

example : periodicPaymentSchedule true true true = none := rfl
example : periodicPaymentSchedule false true false = some .commissionRegulation := rfl
example : allocatedPeriodicPayment 50 100 10 5 := by unfold allocatedPeriodicPayment; decide
example : ¬ allocatedPeriodicPayment 100 100 10 10 := by unfold allocatedPeriodicPayment; decide

example : overdueInformationPenalty 99 = 2475 := by decide
example : overdueInformationPenalty 101 = 2500 := by decide
example : injuryDefaultAssessment 95 = 100 := by decide

example : latePeriodicPaymentPenaltyPercent 0 = none := rfl
example : latePeriodicPaymentPenaltyPercent 7 = some 7 := rfl
example : latePeriodicPaymentPenaltyPercent 8 = some 11 := rfl
example : latePeriodicPaymentPenaltyPercent 14 = some 11 := rfl
example : latePeriodicPaymentPenaltyPercent 15 = some 15 := rfl
example : deficiencyPenaltyPercent 40 25 none = some 15 := rfl
example : deficiencyPenaltyPercent 40 40 (some 1) = none := rfl

example (facts : DirectorDefault) (excused : facts.couldNotHaveKnown) :
    ¬ directorSolidarilyLiable facts :=
  fun liability => liability.2 (Or.inr excused)

example (facts : DirectorDefault) :
    ¬ mustAssessDirectorAsEmployer facts True False :=
  fun assessment => assessment.2 (Or.inl trivial)

example (facts : DirectorDefault) :
    ¬ mustAssessDirectorAsEmployer facts False True :=
  fun assessment => assessment.2 (Or.inr trivial)

end QuebecLaw.IndustrialAccidents.AssessmentPaymentAndRecovery
