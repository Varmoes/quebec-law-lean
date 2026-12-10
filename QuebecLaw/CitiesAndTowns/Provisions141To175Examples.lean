import QuebecLaw.CitiesAndTowns.Provisions141To175

namespace QuebecLaw.CitiesAndTowns.Provisions141To175

example : executiveCommitteeDelegationAllowed True False 6 9 :=
  ⟨trivial, id, by decide, by decide, by decide⟩
example : ¬ executiveCommitteeDelegationAllowed True True 6 9 := fun h => h.2.1 trivial
example : ¬ executiveCommitteeBelowAwardThreshold 100 100 := by
  unfold executiveCommitteeBelowAwardThreshold
  decide
example : executiveSittingScheduleAuthority True True False := .inl ⟨trivial, trivial⟩
example : ¬ executiveSittingClosed False True := fun h => h (.inr trivial)
example : ¬ executiveMeetingQuorum 4 8 := by
  unfold executiveMeetingQuorum
  decide
example : protectedDisciplineVoteThreshold false 5 9 := by
  unfold protectedDisciplineVoteThreshold
  decide
example : ¬ protectedDisciplineVoteThreshold true 5 9 := by
  unfold protectedDisciplineVoteThreshold
  decide
example : ¬ disciplineComplaintFilingAllowed True True True True := fun h => h.2.2.2 trivial
example : ¬ unpaidSuspensionPassesStatutoryGate 20 False :=
  fun h => h.elim (fun gt => (by decide : ¬ 20 < 20) gt) id
example : unpaidSuspensionPassesStatutoryGate 20 True := .inr trivial
example : ¬ delegatedHiringEffective True True False := fun h => h.2.2
example : ¬ departingOfficerDeliveryTimely True 9 := fun h => (by decide : ¬ 9 ≤ 8) h.2
example : clerkMayRelinquishCustody False True := .inr trivial

example : ¬ labourRelationsServiceFundingRequired False True False := by
  simp [labourRelationsServiceFundingRequired]

example : ¬ labourRelationsServiceFundingRequired True True True := by
  simp [labourRelationsServiceFundingRequired]

example : labourRelationsServiceFundingSatisfied
    (fun service : Bool => service = true) (fun _ => True) (fun _ => True) :=
  ⟨true, rfl, trivial, trivial⟩

end QuebecLaw.CitiesAndTowns.Provisions141To175
