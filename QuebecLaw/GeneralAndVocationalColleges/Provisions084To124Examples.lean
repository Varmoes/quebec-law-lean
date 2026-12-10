import QuebecLaw.GeneralAndVocationalColleges.Provisions084To124

namespace QuebecLaw.GeneralAndVocationalColleges.Provisions084To124

example : ¬ regionalCollegeBoardTermAndRenewalCompliant True .appointedStudent 2 1 := by
  simp [regionalCollegeBoardTermAndRenewalCompliant, regionalGovernorTermComplies]

example : ¬ constituentBoardTermAndRenewalCompliant True .electedStaff 3 2 := by
  simp [constituentBoardTermAndRenewalCompliant, constituentGovernorTermComplies]

example : regionalDirectorGeneralInitialAppointmentCompliant True True False 3 := by
  simp [regionalDirectorGeneralInitialAppointmentCompliant, directorInitialAppointmentConditionsMet]

example : ¬ constituentDirectorInitialAppointmentCompliant True False False 3 := by
  simp [constituentDirectorInitialAppointmentCompliant, directorInitialAppointmentConditionsMet]

example : ¬ regionalCollegeImmovableUseCancellationEffective True True True False := by
  simp [regionalCollegeImmovableUseCancellationEffective]

example : constituentBoardCompositionChangeAvailable True 9 6 10 11 True True := by
  simp [constituentBoardCompositionChangeAvailable]

example : ¬ constituentBoardCompositionChangeAvailable True 9 5 10 11 True True := by
  simp [constituentBoardCompositionChangeAvailable]

example : ¬ constituentBoardCompositionChangeAvailable True 9 6 11 10 True True := by
  simp [constituentBoardCompositionChangeAvailable]

example : ¬ constituentGoverningBoardSpecialPowerAvailable True True True False True := by
  simp [constituentGoverningBoardSpecialPowerAvailable]

example : ¬ constituentDirectorInterestTriggersForfeiture True True True True := by
  simp [constituentDirectorInterestTriggersForfeiture]

end QuebecLaw.GeneralAndVocationalColleges.Provisions084To124
