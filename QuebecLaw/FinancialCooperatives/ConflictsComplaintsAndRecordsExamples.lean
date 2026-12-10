import QuebecLaw.FinancialCooperatives.ConflictsComplaintsAndRecords

namespace QuebecLaw.FinancialCooperatives.ConflictsComplaintsAndRecords

example : ¬ conflictDisclosureCompliant False True True False := by
  intro h
  rcases h with meeting | written
  · exact meeting.1
  · exact written.1
example : conflictDisclosureCompliant True True True False := Or.inl ⟨trivial, trivial, trivial⟩
example : ¬ armLengthDutyApplies True True := fun h => h.2 trivial
example : ¬ boardApprovalRequired True True True := fun h => h.2.2 trivial
example : examinerFor true = .federation := rfl
example : ¬ consensualResolutionPermitted True False True 61 := by
  intro h
  rcases h.2.2 with within | extended
  · exact (by decide : ¬ 61 ≤ 60) within
  · exact extended
example : consensualResolutionPermitted True True True 61 := ⟨trivial, trivial, Or.inr trivial⟩
example : ¬ memberMayExamine True True True := fun h => h.2.2 trivial
example : accountingRecordsCompliant true True False False := trivial

end QuebecLaw.FinancialCooperatives.ConflictsComplaintsAndRecords
