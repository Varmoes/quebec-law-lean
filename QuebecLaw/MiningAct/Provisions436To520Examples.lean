import QuebecLaw.MiningAct.Provisions436To520

namespace QuebecLaw.MiningAct.Provisions436To520

example : ¬ section315FineWithinBounds ⟨False⟩ true 2500 := by
  simp [section315FineWithinBounds]

example : guaranteeOffenceFineMatches ⟨True⟩ 5000 500 := by
  simp [guaranteeOffenceFineMatches]

example : ¬ historicalConcessionTransferAnnulmentBar ⟨True⟩ True False True := by
  simp [historicalConcessionTransferAnnulmentBar]

example : formerSecondaryRoadsAllocationApplies ⟨True⟩ True 20241129 := by
  simp [formerSecondaryRoadsAllocationApplies]

end QuebecLaw.MiningAct.Provisions436To520
