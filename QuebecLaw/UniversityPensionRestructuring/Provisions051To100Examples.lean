import QuebecLaw.UniversityPensionRestructuring.Provisions051To100

namespace QuebecLaw.UniversityPensionRestructuring.Provisions051To100

private def verified : Applicability := ⟨True⟩

example : civilProcedureRuleAppliesInArbitration verified False 282 none :=
  ⟨trivial, Or.inl (Or.inl rfl)⟩

example : ¬ civilProcedureRuleAppliesInArbitration verified True 632 (some 3) :=
  fun h => h.2.elim (show ¬ (632 = 282 ∨ 632 = 283 ∨ 632 = 289) from by decide)
    (fun h => h.2 (Or.inr (Or.inl rfl)))

example : agreementSignatureBallotAuthorized verified (.singleAssociation true 6 11) :=
  ⟨trivial, rfl, by decide, by decide⟩

example : ¬ agreementSignatureBallotAuthorized verified (.singleAssociation true 5 10) :=
  fun h => (by decide : ¬ 10 < 2 * 5) h.2.2.2

example : ¬ unrepresentedMembersAmendmentCanApply verified True False 30 100 :=
  fun h => h.2.2.2.2.elim (by decide) id

example : unrepresentedMembersAmendmentCanApply verified True True 30 100 :=
  ⟨trivial, trivial, by decide, by decide, Or.inr trivial⟩

example : fundingReliefEnd verified True True False (some 20180101) 20171231 :=
  ⟨trivial, Or.inl ⟨trivial, trivial⟩, by decide⟩

example : pre2016DeficiencySharingAllowed verified True True 50 100 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : lateActuarialReportFees verified True True 2 100 200 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : lateActuarialReportFees verified True True 9 100 500 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : regulation382TemporalScope verified .municipal 20131231 True :=
  ⟨trivial, Or.inr ⟨rfl, trivial⟩⟩

example : ¬ regulation382TemporalScope verified .municipal 20131231 False :=
  fun h => h.2.elim (by decide) (fun h => h.2)

example : ¬ planAmendmentContents ⟨False⟩ True True True := fun h => h.1

end QuebecLaw.UniversityPensionRestructuring.Provisions051To100
