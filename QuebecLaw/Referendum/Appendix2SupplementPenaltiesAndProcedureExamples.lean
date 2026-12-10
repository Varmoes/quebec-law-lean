import QuebecLaw.Referendum.Appendix2SupplementPenaltiesAndProcedure

namespace QuebecLaw.Referendum.Appendix2SupplementPenaltiesAndProcedure

private def confirmedBase : ApplicableAdaptation := ⟨True, True, False, True⟩

private theorem confirmedBaseVerified : confirmedBase.verified := by
  simp [confirmedBase, ApplicableAdaptation.verified,
    Appendix2Positions177To265.adaptedRuleApplies,
    Provisions028To054.adaptedElectionActProvisionApplies]

example : councilContestation confirmedBase True False True True :=
  ⟨confirmedBaseVerified, Or.inl trivial, trivial, trivial⟩

example : ¬ regulatedExpenseClause5591 confirmedBase False True True :=
  fun h => h.2.1

example : ¬ survivingOffence556Paragraph confirmedBase 4 :=
  fun h => (by decide : ¬ (4 = 1 ∨ 4 = 2 ∨ 4 = 3 ∨ 4 = 5)) h.2

example : moreThanOneVoteSameReferendum confirmedBase True 2 :=
  ⟨confirmedBaseVerified, trivial, by decide⟩

example : ¬ adaptedCorruptElectoralPractice confirmedBase True True False :=
  fun h => h.2.2.1 trivial

example : ¬ exceptionalAdaptationReport confirmedBase True True 31 :=
  fun h => (by decide : ¬ 31 ≤ 30) h.2.2.2

example : referendumProsecutionForum confirmedBase True True :=
  ⟨confirmedBaseVerified, trivial, trivial⟩

example : ¬ referendumElectoralListCorrection ⟨True, True, False, False⟩ True True := by
  simp [referendumElectoralListCorrection, ApplicableAdaptation.verified,
    Appendix2Positions177To265.adaptedRuleApplies]

end QuebecLaw.Referendum.Appendix2SupplementPenaltiesAndProcedure
