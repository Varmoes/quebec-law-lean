import QuebecLaw.DisclosureOfWrongdoings.AdaptedProtectionsAndOffences

namespace QuebecLaw.DisclosureOfWrongdoings

example : section30AdaptedProvisionApplies .commissionMunicipaleDuQuebec .section33_1 true =
    true := rfl
example : section30AdaptedProvisionApplies .ethicsCommissioner .other true = false := rfl
example : section31TreasuryBoardMayDirect .termsForDesignation = true := rfl
example : section31DirectiveBinds true false = false := rfl
example : section32CivilActionBarred true true .wholeReport = true := rfl
example : section32CivilActionBarred true true (.extractOrSummary false) = false := rfl
example : section32_1CivilImmunityApplies true true false = false := rfl
example : section33Offence true false = true := rfl
example : section33Fine true .naturalPerson = some ⟨5000, 30000⟩ := rfl
example : section33Fine true .other = some ⟨15000, 250000⟩ := rfl
example : section33_1Offence .deputyPublicProtector true true = false := rfl
example : section33_1Fine true = some ⟨5000, 30000⟩ := rfl
example : section34Offence .refusedRequiredInformationDocumentOrAccess = true := rfl
example : section34Fine true .other = some ⟨15000, 100000⟩ := rfl
example : section35SameOffence .section33_1 false true = some .section33_1 := rfl
example : section35SameOffence .section34 false false = none := rfl
example : section35_1AdjustedFine true ⟨15000, 100000⟩ = ⟨30000, 200000⟩ := rfl
example : section35_2ProceedingsWithinLimitation true false = false := rfl
example : section35_2ProceedingsWithinLimitation false true = false := rfl

end QuebecLaw.DisclosureOfWrongdoings
