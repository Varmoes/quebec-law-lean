import QuebecLaw.JamesBayBeneficiaries.Provisions035To067

namespace QuebecLaw.JamesBayBeneficiaries.Provisions035To067

example : inuitRightsSuspended 10 False False False :=
  ⟨by decide, fun h => h.elim id (fun h => h.elim id id)⟩

example : ¬ inuitRightsSuspended 12 False True False := fun h => h.2 (.inr (.inl trivial))

example : communityCommitteeVote 13 7 := by
  unfold communityCommitteeVote
  decide

example : ¬ validSimultaneousAffiliations 2 := by
  unfold validSimultaneousAffiliations
  decide

example : mayReapplyToAnotherCommittee True False True False := ⟨trivial, .inr (.inl trivial)⟩

example : ¬ mayReapplyToAnotherCommittee True False False False :=
  fun h => h.2.elim id (fun h => h.elim id id)

example : permanentReviewListComposition 2 2 2 := by
  unfold permanentReviewListComposition
  decide

example : reviewPanelRegionalComposition 1 1 1 := by
  unfold reviewPanelRegionalComposition
  decide

example : ¬ reviewDecisionVote 2 2 := by
  unfold reviewDecisionVote
  decide

example : reviewDecisionVote 3 2 := by
  unfold reviewDecisionVote
  decide

example : ¬ committeeMemberProceedingsBar True True False := fun h => h.2.2

example : mayProvideInuitRegisterStorage True True := ⟨trivial, trivial⟩

end QuebecLaw.JamesBayBeneficiaries.Provisions035To067
