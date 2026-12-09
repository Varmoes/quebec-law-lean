import QuebecLaw.PayEquity.SectorCommitteesAndJobValuation

namespace QuebecLaw.PayEquity.SectorCommitteesAndJobValuation

example : ¬ mayFormSectorCommittee (.otherGroup false) True :=
  fun allowed => (by decide : false ≠ true) allowed.2
example : remedyBeforeCommissionBarred True True := ⟨trivial, trivial⟩
example : ¬ commissionMustFurnishApprovedDocuments True True True False True False :=
  fun duty => duty.2.2.elim (fun request => request.2) (fun request => request.1 trivial)
example : enterpriseWideComparisonRequired 2 False := ⟨by decide, id⟩
example : classIdentificationActor true = .committee := rfl
example : compensationComparisonActor false = .employer := rfl
example : classRemuneration (.scale 5000) = 5000 := rfl
example : eligibleClassSize 1 := by unfold eligibleClassSize; decide
example : meetsSixtyPercent 3 5 := by unfold meetsSixtyPercent; decide
example : ¬ meetsSixtyPercent 2 5 := by unfold meetsSixtyPercent; decide
example : ¬ meetsSixtyPercent 0 0 := by unfold meetsSixtyPercent; decide
example : mayClassifyAsPredominant False False True 2 5 := Or.inr (Or.inr (Or.inr trivial))

end QuebecLaw.PayEquity.SectorCommitteesAndJobValuation
