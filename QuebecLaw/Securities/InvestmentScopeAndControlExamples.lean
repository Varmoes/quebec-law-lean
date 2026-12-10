import QuebecLaw.Securities.InvestmentScopeAndControl

namespace QuebecLaw.Securities.InvestmentScopeAndControl

example : investmentContract True True False True := ⟨trivial, trivial, Or.inr trivial⟩

example : ¬ investmentContract True True False False := by
  intro contract
  rcases contract.2.2 with knowledge | decisionRight
  · exact knowledge
  · exact decisionRight

example : titleExemptUnderSectionThree .governmentDebt 5 :=
  ⟨by decide, by decide, by decide, by decide⟩

example : ¬ titleExemptUnderSectionThree .section168CreditBalance 5 :=
  fun exemption => exemption.2.2.1 rfl

example : ¬ initialPublicAgencyControlDeclarationRequired True True 1000 :=
  fun required => Nat.lt_irrefl 1000 required.2.2

example : changeDeclarationTimely 100 50 60 := by
  unfold changeDeclarationTimely
  decide

example : ¬ controlPersonPresumed True 2000 :=
  fun presumed => Nat.lt_irrefl 2000 presumed.2

example : controlPersonPresumed True 2001 := ⟨trivial, by decide⟩

example : affiliates False False True := Or.inr (Or.inr trivial)

end QuebecLaw.Securities.InvestmentScopeAndControl
