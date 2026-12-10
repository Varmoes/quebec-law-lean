import QuebecLaw.ConsumerProtection.ScopeAndContractTerms

namespace QuebecLaw.ConsumerProtection.ScopeAndContractTerms

example : ¬ consumer True True := fun status => status.2 trivial
example : consumer True False := ⟨trivial, id⟩

example : ¬ goodsContractsAndTrustTitlesExcluded True True False := by
  intro excluded
  rcases excluded with premium | sale
  · exact premium.2 trivial
  · exact sale

example : ¬ transactionExempt False True False True := fun exemption => exemption.2 trivial

example : disputeClauseProhibited False True False := Or.inr (Or.inl trivial)

example : laterArbitrationPermitted True True := ⟨trivial, trivial⟩

example : unilateralAmendmentClauseProhibited True False True True True True False :=
  ⟨trivial, id, Or.inr (Or.inr (Or.inr ⟨trivial, id⟩))⟩

example : advanceAmendmentNoticeTimely 30 := by
  unfold advanceAmendmentNoticeTimely
  decide

example : ¬ amendmentRefusalTimely True False 31 :=
  fun h => (by decide : ¬ 31 ≤ 30) h.2

example : ¬ indeterminateCancellationNoticeCompliant True True True 59 :=
  fun h => (by decide : ¬ 60 ≤ 59) (h ⟨trivial, trivial⟩).2

end QuebecLaw.ConsumerProtection.ScopeAndContractTerms
