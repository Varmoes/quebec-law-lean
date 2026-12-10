import QuebecLaw.AccessAndPrivacy.IntergovernmentalAndEconomicRecords

namespace QuebecLaw.AccessAndPrivacy.IntergovernmentalAndEconomicRecords

example : mayRefuseRelease18 .treasuryBoard .internationalOrganization = true := by decide
example : mayRefuseRelease18 .other .internationalOrganization = false := by decide
example : mayRefuseRelease19 true true = true := by decide
example : mayRefuseRelease20 true false true true true = false := by decide
example : mayRefuseRelease20 true true true false true = false := by decide

private def groupHarm : DisclosureHarm21 := ⟨false, false, false, true⟩

example : mayRefuseReleaseOrConfirmation21 true true .proposedBorrowing groupHarm =
    true := by decide
example : mayRefuseReleaseOrConfirmation21 true false .proposedBorrowing groupHarm =
    false := by decide

private def competitiveEffect : DisclosureEffects22 := ⟨false, false, false, true, false⟩

example : mayRefuseRelease22 true true false .industrialSecret
    ⟨false, false, false, false, false⟩ = true := by decide
example : mayRefuseRelease22 true true false .financial competitiveEffect = false := by decide
example : mayRefuseRelease22 true true true .financial competitiveEffect = true := by decide
example : mayRefuseRelease22 true false true .financial competitiveEffect = false := by decide

end QuebecLaw.AccessAndPrivacy.IntergovernmentalAndEconomicRecords
