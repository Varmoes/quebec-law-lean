import QuebecLaw.DepositProtection.DepositScopeAndControl

namespace QuebecLaw.DepositProtection.DepositScopeAndControl

example : promissoryNoteExcluded True 12 50000 := ⟨by decide, fun _ => by decide⟩

example : ¬ promissoryNoteExcluded True 12 49999 :=
  fun excluded => (by decide : ¬ 50000 ≤ 49999) (excluded.2 trivial)

example : ¬ ministerExceptionAvailable True 25 :=
  fun available => (by decide : ¬ 25 ≤ 24) available.2

example : ¬ businessCorporationControl 5000 False := by
  intro control
  rcases control with voting | directors
  · exact Nat.lt_irrefl 5000 voting
  · exact directors

example : significantInterest 0 1000 := Or.inr (by decide)

example : ¬ concertedControlAttributed False True := fun attributed => attributed.1

example : indirectControlAttributed True True := ⟨trivial, trivial⟩

example : ¬ securityEntitlementTreatedAsSecurity True True :=
  fun treated => treated.2 trivial

example : affiliatedGroupsFormFinancialGroup True True := ⟨trivial, trivial⟩

end QuebecLaw.DepositProtection.DepositScopeAndControl
