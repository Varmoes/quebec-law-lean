import QuebecLaw.Evidence.PrivateAndTechnologicalWritings

namespace QuebecLaw.Evidence

example : article2826IsPrivateWriting true true = true := rfl
example : article2826IsPrivateWriting true false = false := rfl
example : article2827IsSignature .personsName true true = true := rfl
example : article2827IsSignature (.distinctivePersonalMark true) true true = true := rfl
example : article2827IsSignature (.distinctivePersonalMark false) true true = false := rfl
example : article2827IsSignature .personsName true false = false := rfl

example : article2828ProofRequirement .purportedSigner false = .acknowledgedByOperationOfRule := rfl
example : article2828ProofRequirement .purportedSignersHeir false = .acknowledgedByOperationOfRule :=
  rfl
example : article2828ProofRequirement .purportedSigner true = .invokerMustProve := rfl
example : article2828ProofRequirement .other false = .invokerMustProve := rfl

example : article2829MakesProofAgainst true .partyStatementDirectlyRelatedToAct = true := rfl
example : article2829MakesProofAgainst true .other = false := rfl
example : article2829MakesProofAgainst false .juridicalActSetForth = false := rfl
example : article2830DateEffectAgainstThirdPersons true =
    .dateOnWritingPresumedAgainstThirdPersons := rfl
example : article2830DateEffectAgainstThirdPersons false =
    .dateAgainstThirdPersonsMayBeEstablishedByAnyMeans := rfl
example : article2831UnsignedWritingProvesContent true true true = true := rfl
example : article2831UnsignedWritingProvesContent true false true = false := rfl

private def testimonyOnly : Article2832EvidentiaryUse → Bool
  | .testimony => true
  | .admissionAgainstAuthor => false

example : article2832MayBeAdmitted true true testimonyOnly .testimony = true := rfl
example : article2832MayBeAdmitted true true testimonyOnly .admissionAgainstAuthor = false := rfl
example : article2833DomesticPaperProvesAgainstAuthor true .receiptOfPayment = true := rfl
example : article2833DomesticPaperProvesAgainstAuthor true
    .noteSuppliesMissingTitleForBeneficiaryOfStatedObligation = true := rfl
example : article2833DomesticPaperProvesAgainstAuthor true .other = false := rfl

example : article2834ReleaseEvidence true .originalDebtTitle false = ⟨true, true⟩ := rfl
example : article2834ReleaseEvidence true .copyAlwaysInCreditorsPossession true =
    ⟨true, false⟩ := rfl
example : article2834ReleaseEvidence true .other false = ⟨false, false⟩ := rfl
example : article2835InvokerMustProveOrigin true = true := rfl
example : article2836WritingsInThisSectionMayBeContradictedByAnyMeans = true := rfl

example : Article2837WritingMedium.technologyBased.isTechnologyBasedDocument = true := rfl
example : article2837MediumAllowsWritingAsProof false false = true := rfl
example : article2837MediumAllowsWritingAsProof true false = false := rfl
example : article2838MakesSameProofAsPaper .copyOfStatute true true = true := rfl
example : article2838MakesSameProofAsPaper .privateWriting false true = false := rfl
example : article2838MakesSameProofAsPaper .authenticWriting true false = false := rfl

example : (Article2839IntegrityFacts.mk true true true true).ensured = true := rfl
example : (Article2839IntegrityFacts.mk true false true true).ensured = false := rfl
example : article2839PossibleFallbackEvidence true true =
    [.testimonialEvidence, .realEvidence, .commencementOfProof] := rfl
example : article2839PossibleFallbackEvidence false true = [] := rfl
example : article2839PossibleFallbackEvidence true false = [] := rfl
example : article2840NeedToProveMediumOrProcessSecuresIntegrity false = false := rfl
example : article2840NeedToProveMediumOrProcessSecuresIntegrity true = true := rfl

example : article2841ReproductionMayStandInLieu .original (.copy true true true) = true := rfl
example : article2841ReproductionMayStandInLieu .original (.copy true false true) = false := rfl
example : article2841ReproductionMayStandInLieu .original (.copy true true false) = false := rfl
example : article2841ReproductionMayStandInLieu .original (.copy false true true) = false := rfl
example : article2841ReproductionMayStandInLieu .original (.informationTransfer false true) = false := rfl
example : article2841ReproductionMayStandInLieu
    .technologicalDocumentFulfillingOriginalFunctionUnderSection12 (.informationTransfer true true) =
    true := rfl
example : article2841ReproductionMayStandInLieu .other (.informationTransfer true true) = false := rfl
example : article2841CertifierMeetsInstitutionalRule true false = false := rfl
example : article2841CertifierMeetsInstitutionalRule true true = true := rfl

example : article2842CopySupportingStatementRequirementMet false none = true := rfl
example : article2842CopySupportingStatementRequirementMet true none = false := rfl
example : article2842CopySupportingStatementRequirementMet true (some ⟨true, true, true, true⟩) =
    true := rfl
example : article2842CopySupportingStatementRequirementMet true (some ⟨true, true, false, true⟩) =
    false := rfl
example : article2842TransferSupportingDocumentationRequirementMet true false = false := rfl
example : article2842TransferSupportingDocumentationRequirementMet true true = true := rfl

end QuebecLaw.Evidence
