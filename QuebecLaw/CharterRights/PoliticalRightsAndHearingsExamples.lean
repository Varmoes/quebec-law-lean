import QuebecLaw.CharterRights.PoliticalRightsAndHearings

open QuebecLaw.CharterRights

example : section21PetitionWithinScope true false = false := rfl
example : section22ElectionRightsApply true false = false := rfl
example : section22ElectionRightsApply true true = true := rfl
example : section23HearingSubjectCovered .meritsOfCharge = true := rfl
example : section23MayOrderClosedHearing false true = true := rfl
example : section23SafeguardsMet ⟨true, true, true, false, true⟩ false = false := rfl
example : section23SafeguardsMet ⟨true, true, true, true, false⟩ false = false := rfl
example : section23SafeguardsMet ⟨true, true, true, true, false⟩ true = true := rfl
