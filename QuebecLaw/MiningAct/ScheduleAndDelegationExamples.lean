import QuebecLaw.MiningAct.ScheduleAndDelegation

namespace QuebecLaw.MiningAct

example : consolidationRepeals True True True 324 := by simp [consolidationRepeals]
example : ¬ consolidationRepeals True True True 325 := by simp [consolidationRepeals]
example : ¬ consolidationRepeals True True True 327 := by simp [consolidationRepeals]
example : consolidationRepeals True True True 328 := by simp [consolidationRepeals]
example : ¬ consolidationRepeals True True True 383 := by simp [consolidationRepeals]

open HistoricalPowerDelegation

example : mayExerciseSubjectPower .directorOfGasAndPetroleum .brine True True True := by
  simp [mayExerciseSubjectPower]

example : ¬ mayExerciseSubjectPower .other .naturalGas True True True := by
  simp [mayExerciseSubjectPower]

example : ¬ mayExerciseSubjectPower .associateDeputyMinisterForEnergy .petroleum False True True := by
  simp [mayExerciseSubjectPower]

example : ¬ mayExerciseListedPowerAlone True True True False True := by
  simp [mayExerciseListedPowerAlone]

end QuebecLaw.MiningAct
