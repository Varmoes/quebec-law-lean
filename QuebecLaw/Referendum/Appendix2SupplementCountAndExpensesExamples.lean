import QuebecLaw.Referendum.Appendix2SupplementCountAndExpenses

namespace QuebecLaw.Referendum.Appendix2SupplementCountAndExpenses

open Appendix2Positions089To176 (Applicability)

private def applicable : Applicability := ⟨True, True, True⟩
private def unverifiedVersion : Applicability := ⟨False, True, True⟩
private theorem verified : applicable.verified := ⟨trivial, trivial, trivial⟩

example : optionDisclosureProtected applicable False :=
  ⟨verified, fun h => h⟩

example : ¬ optionDisclosureProtected unverifiedVersion False :=
  fun h => h.1.1

example : mayAttendAddition applicable False True :=
  ⟨verified, Or.inr trivial⟩

example : ¬ referendumDeclarationIssued applicable False True True :=
  fun h => h.2.1

example : ¬ referendumRetentionTrigger applicable True True False :=
  fun h => h.2.elim (fun contested => contested.2)
    (fun uncontested => uncontested.1 trivial)

example : regulatedMixedUseExpenseProportional applicable True 3 1 4000 1000 :=
  ⟨verified, trivial, by decide, by decide, rfl⟩

example : ¬ regulatedMixedUseExpenseProportional applicable True 3 1 4000 1100 :=
  fun h => (by decide : 1100 * (3 + 1) ≠ 4000 * 1) h.2.2.2.2

example : ¬ nationalCommitteeAgentRequirementsMet applicable True True True False :=
  fun h => h.2.2.2.2

end QuebecLaw.Referendum.Appendix2SupplementCountAndExpenses
