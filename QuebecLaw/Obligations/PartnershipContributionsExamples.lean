import QuebecLaw.Obligations.PartnershipContributions

namespace QuebecLaw.Obligations

example : article2198PartnerOwesContribution true = true := rfl
example : article2198InterestRunsFromDueDate false = false := rfl
example : article2198InterestRunsFromDueDate true = true := rfl

example : article2199PropertyContributionMade true true = true := rfl
example : article2199PropertyContributionMade true false = false := rfl
example : Article2199ContributionKind.ownership.titleEffect = .transfersOwnership := rfl
example : Article2199ContributionKind.titleEffect (.enjoyment false) = .grantsEnjoyment := rfl
example : Article2199ContributionKind.titleEffect (.enjoyment true) =
    .transfersOwnershipSubjectToReturnOfEquivalentProperty := rfl
example : Article2199ContributionKind.ownership.warrantyAnalogy = .sellerToBuyer := rfl
example : Article2199ContributionKind.warrantyAnalogy (.enjoyment false) = .lessorToLessee := rfl

example : article2200ContributionDueContinuously true true = true := rfl
example : article2200ContributionDueContinuously true false = false := rfl
example : article2200OwesProfitFromContribution true = true := rfl
example : article2201ParticipationEntailsLossSharing true = true := rfl

example : Article2202ShareBasis.assessedShare (.noSharesSpecified 3) = some ⟨1, 4⟩ := rfl
example : Article2202ShareBasis.assessedShare (.onlyOneOtherClassSpecified ⟨4, 9⟩) =
    some ⟨4, 9⟩ := rfl
example : Article2202ShareBasis.assessedShare (.specifiedForThisClass ⟨2, 5⟩) =
    some ⟨2, 5⟩ := rfl
example : Article2202ShareBasis.interpretationRequired.assessedShare = none := rfl

example : article2203ProfitExclusionWithoutEffect true = true := rfl
example : article2203LossExemptionInopposableToThirdPersons true = true := rfl

example : Article2204PartnerActivity.competesForThirdPerson.isProhibited = true := rfl
example : Article2204PartnerActivity.other.profitBelongsToPartnership true = false := rfl
example : Article2204PartnerActivity.profitBelongsToPartnership
    .deprivesPartnershipOfPromisedContribution true = true := rfl

example : article2205Recovery true ⟨100, 400, 20⟩ = some ⟨100, 400, 20⟩ := rfl
example : article2205Recovery false ⟨100, 400, 20⟩ = none := rfl

example : article2206AllocatePayment true true 300 700 100 = some ⟨⟨30000, 1000⟩, ⟨70000, 1000⟩⟩ :=
  by decide
example : article2206AllocatePayment true false 300 700 100 = none := by decide
example : article2206AllocatePayment false true 300 700 100 = none := by decide
example : article2206AllocatePayment true true 0 0 100 = none := by decide

example : article2207Remittance true true 900 = some 900 := rfl
example : article2207Remittance true false 900 = none := rfl

example : article2208UseAllowed true true true = true := rfl
example : article2208UseAllowed true true false = false := rfl
example : article2208AuthorityToBind true false false = true := rfl
example : article2208AuthorityToBind true true false = false := rfl
example : article2208AuthorityToBind true false true = false := rfl

end QuebecLaw.Obligations
