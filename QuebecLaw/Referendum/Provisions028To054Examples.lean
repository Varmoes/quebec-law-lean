import QuebecLaw.Referendum.Provisions028To054

namespace QuebecLaw.Referendum.Provisions028To054

example : officialFundDepositAuthorized True False True False 5000 100 :=
  ⟨trivial, Or.inr (Or.inl ⟨trivial, by decide⟩)⟩

example : ¬ officialFundDepositAuthorized True False True False 5001 100 :=
  fun h => h.2.elim (fun subsidy => subsidy) (fun other =>
    other.elim (fun transfer => (by decide : ¬ 5001 ≤ 50 * 100) transfer.2)
      (fun contribution => contribution))

example : initialSubsidyTimelyAndEqual True True True True 3 :=
  ⟨trivial, trivial, trivial, trivial, by decide⟩

example : recountApplicationReceivable True True True True 15 :=
  ⟨trivial, trivial, trivial, trivial, by decide⟩

example : ¬ referendumContestReceivable True True True True 16 :=
  fun h => (by decide : ¬ 16 ≤ 15) h.2.2.2.2

example : ¬ newReferendumAfterInvalidityAllowed True True False :=
  fun h => h.2.2

example : ¬ adaptedElectionActProvisionApplies True True True True :=
  fun h => h.2.2.2 trivial

example : electionActInstrumentApplies True True False True :=
  ⟨trivial, Or.inl trivial, trivial⟩

example : ¬ electionActInstrumentApplies True False True False :=
  fun h => h.2.2

example : specialVersionTitleChangeAuthorized True True True True :=
  ⟨trivial, trivial, trivial, trivial⟩

end QuebecLaw.Referendum.Provisions028To054
