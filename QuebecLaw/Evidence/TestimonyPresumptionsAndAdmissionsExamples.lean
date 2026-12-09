import QuebecLaw.Evidence.TestimonyPresumptionsAndAdmissions

namespace QuebecLaw.Evidence

example : Article2843TestimonyContent.factsPersonallyKnown.meetsProofRequirements true false
    false = true := by decide
example : Article2843TestimonyContent.expertOpinion.meetsProofRequirements false true
    false = true := by decide
example : Article2843TestimonyContent.other.meetsProofRequirements true true true =
    false := by decide
example : article2844ChildMayTestifyUnsworn true true true = true := rfl
example : article2844ChildMayTestifyUnsworn true true false = false := rfl
example : article2844SoleWitnessNotBarredAsBasisForJudgment true = false := rfl
example : article2844SoleWitnessNotBarredAsBasisForJudgment false = true := rfl
example : article2845ProbativeForceAssessedByCourt = true := rfl
example : Article2846PresumptionSource.court.meetsDefinition true = true := rfl

example : article2847ExemptFromFurtherProof true (some .deemedFact) = true := rfl
example : article2847ExemptFromFurtherProof false (some .presumedFact) = false := rfl
example : Article2847LegalPresumptionKind.presumedFact.rebuttable = true := rfl
example : Article2847LegalPresumptionKind.deemedFact.rebuttable = false := rfl

example : Article2848OrdinaryResJudicataFacts.absolutePresumptionApplies
    ⟨true, true, false, true⟩ = false := rfl
example : Article2848ClassActionRole.party.boundByJudgment = true := rfl
example : (Article2848ClassActionRole.member true).boundByJudgment = false := rfl
example : article2849WithinCourtDiscretion true false true = false := rfl
example : article2849WithinCourtDiscretion true true true = true := rfl
example : article2850MeetsAdmissionDefinition true true = true := rfl
example : article2850MeetsAdmissionDefinition true false = false := rfl

example : (Article2851AdmissionForm.silenceAlone false).allowed = false := rfl
example : (Article2851AdmissionForm.silenceAlone true).allowed = true := rfl
example : Article2851AdmissionForm.impliedOtherThanSilenceAlone.allowed = true := rfl
example : article2852AdmissionEffect true false = .probativeForceForCourtToAssess := rfl
example : article2852AdmissionEffect true true = .proofAgainstParty := rfl
example : article2852JudicialAdmissionMayBeRevoked false = false := rfl
example : (Article2853AdmissionDivisionFacts.mk false false true false false).divisionAllowed =
    true := rfl
example : (Article2853AdmissionDivisionFacts.mk false false false false false).divisionAllowed =
    false := rfl

example : Article2853_1Expression.impliedSympathyOrRegret.isApology = true := by decide
example : article2853_1ApologyUseBarred true .asEvidence = true := rfl
example : article2853_1ApologyUseBarred true .toCancelOrReduceApplicableInsurance =
    true := rfl
example : Article2854RealEvidenceForm.sensoryRepresentationOfObjectFactOrPlace.mayEnableDirectFindings =
    true := by decide
example : Article2855RealEvidenceClass.ordinary.authenticityRequirementMet false = false := rfl
example : (Article2855RealEvidenceClass.technologyDocument false).authenticityRequirementMet
    false = true := rfl
example : (Article2855RealEvidenceClass.technologyDocument true).authenticityRequirementMet
    false = false := rfl
example : article2856CourtMayDrawInference true = true := rfl

end QuebecLaw.Evidence
