import QuebecLaw.QuebecPensionPlan.PhasedRetirement

namespace QuebecLaw.QuebecPensionPlan.PhasedRetirement

private def verified : Context := ⟨True⟩

private def verifiedFrench : AgreementEligibilityContext :=
  { toContext := verified, applicableEmployerRule := (· = .frenchArchive) }

example : agreementEligibility verifiedFrench .frenchArchive True True False True 400 600 350 :=
  ⟨trivial, rfl, ⟨trivial, trivial, by decide, by decide⟩, Or.inr trivial⟩

example : ¬ employerCondition .englishArchive False True := id

example : ¬ commonEligibility True True 399 601 350 := by
  rintro ⟨_, _, _, remunerationFloor⟩
  exact (by decide : ¬ ((399 : Std.Internal.Rat) + 601) * 2 ≤ 399 * 5) remunerationFloor

example : noticeRequired verified False True := ⟨trivial, Or.inr trivial⟩

example : noticeDutyDischarged False True := Or.inr trivial

example : agreementTerminatesIn verified False True False 8 9 :=
  ⟨trivial, Or.inr (Or.inl trivial), rfl⟩

example : ¬ agreementTerminatesIn verified False True False 8 8 := by
  intro termination
  exact (by decide : 8 ≠ 8 + 1) termination.2.2

end QuebecLaw.QuebecPensionPlan.PhasedRetirement
