import QuebecLaw.Referendum.Appendix2SupplementDetentionAndPolling

namespace QuebecLaw.Referendum.Appendix2SupplementDetentionAndPolling

open Appendix2Positions089To176 (Applicability)

private def verified : Applicability := ⟨True, True, True⟩

example : listedEdits .french .s280 = [.deleteParagraph 2] := rfl

example : listedEdits .english .s293_5 = [
    .deletePhrase (.paragraph 1) .placesToConsultCandidateList,
    .deletePhrase (.paragraph 2) .requiresScheduleIVModel] := rfl

example : applicableEdits verified False .english .s318
    [.replace .section .candidate .officialDelegateOfEachNationalCommittee] := by
  simp [applicableEdits, verified, Applicability.verified, listedEdits]

example : ¬ applicableEdits verified False .english .s350 (listedEdits .english .s350) := by
  simp [applicableEdits]

example : Edit.replace (.subparagraph 1 3) .election .referendum ∈ listedEdits .french .s350 := by
  decide

example : Edit.replace (.subparagraph 1 8) .election .referendum ∈ listedEdits .english .s350 := by
  decide

example : ¬ applicableEdits ⟨False, True, True⟩ True .french .s320 (listedEdits .french .s320) := by
  simp [applicableEdits, Applicability.verified]

end QuebecLaw.Referendum.Appendix2SupplementDetentionAndPolling
