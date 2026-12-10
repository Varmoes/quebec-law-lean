import QuebecLaw.PublicEducation.Provisions301To350

namespace QuebecLaw.PublicEducation.Provisions301To350

private def applicable : Context := ⟨fun _ => True⟩

example : ¬ ordinaryBoardVacancy applicable True True False False False False False False := by
  simp [ordinaryBoardVacancy, applicable]

example : ¬ absenceTerminatesTerm applicable True True True False := by
  simp [absenceTerminatesTerm, applicable]

example : absenceTerminatesTerm applicable True True True True := by
  simp [absenceTerminatesTerm, applicable]

example : resignationEffectiveDate applicable True 20260101 (some 20260122) 20260122 := by
  exact ⟨trivial, trivial, by decide⟩

example : ¬ fillStaffVacancy applicable True False True 1 1 := by
  simp [fillStaffVacancy, applicable]

example : allocationCommitteeComposition applicable 8 15 True True := by
  simp [allocationCommitteeComposition, applicable]

example : ¬ allocationCommitteeComposition applicable 9 16 True True := by
  simp [allocationCommitteeComposition, applicable]

example : ¬ studentSuccessPlanRejection applicable True True False := by
  simp [studentSuccessPlanRejection, applicable]

example : committeeProcedure applicable 3 True True True := by
  simp [committeeProcedure, applicable]

end QuebecLaw.PublicEducation.Provisions301To350
