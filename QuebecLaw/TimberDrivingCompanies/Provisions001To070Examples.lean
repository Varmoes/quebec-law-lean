import QuebecLaw.TimberDrivingCompanies.Provisions001To070

open QuebecLaw.TimberDrivingCompanies.Provisions001To070

example : ¬ formationPurposeEligible (archivedEditionApplies False) True True := by
  simp [formationPurposeEligible, archivedEditionApplies]

example : ¬ formationConsentsComply True True True True False := by
  simp [formationConsentsComply]

example : ¬ workCommencementComplies True True False := by simp [workCommencementComplies]

example : electionVoteCount 5 2 = 3 := rfl
example : incumbentDirectorsHaveQuorum 5 3 := by simp [incumbentDirectorsHaveQuorum]
example : ¬ incumbentDirectorsHaveQuorum 5 2 := by simp [incumbentDirectorsHaveQuorum]

example : tableToll .cedarRow4 = (2, .perPiece) := rfl
example : tableToll .sawLogs = (8, .per6_75CubicMetres) := rfl

example : ¬ ordinaryTollScheduleEffective True True True True := by
  simp [ordinaryTollScheduleEffective]

example : companyPowersCease True False True True True := by simp [companyPowersCease]

example : ¬ section58FineWithinRange 11 := by simp [section58FineWithinRange]
