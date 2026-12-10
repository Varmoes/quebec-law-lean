import QuebecLaw.FinancialDistribution.FirmRecordsComplaintsAndOversight

open QuebecLaw.FinancialDistribution.FirmRecordsComplaintsAndOversight

example : ¬ unrelatedFileAccessCompliant True True True False :=
  fun h => h ⟨trivial, trivial, trivial⟩

example : ¬ requestedReviewRoutedCorrectly True True True False :=
  fun h => (h trivial).1 trivial

example : mediationOrConciliationCompliant 61 True True True :=
  ⟨trivial, trivial, Or.inr trivial⟩

example : ¬ mediationOrConciliationCompliant 61 True False True := by
  simp [mediationOrConciliationCompliant]

example : tribunalPenaltyAllowed 50000 True True True :=
  ⟨trivial, trivial, fun _ => ⟨by decide, by decide⟩, fun h => (h trivial).elim⟩

example : ¬ tribunalPenaltyAllowed 1999 True True True := by
  simp [tribunalPenaltyAllowed]

example : ¬ directorOfficerProhibitionAllowed 6 True True := by
  simp [directorOfficerProhibitionAllowed]
