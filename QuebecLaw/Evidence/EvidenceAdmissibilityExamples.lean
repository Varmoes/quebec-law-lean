import QuebecLaw.Evidence.EvidenceAdmissibility

namespace QuebecLaw.Evidence

example : article2857RelevantEvidenceGenerallyAdmissible true = true := rfl
example : article2858MustReject .fundamentalRightOrFreedom false = false := rfl
example : article2858MustReject .professionalSecrecy false = true := rfl
example : article2858_1PresumedIrrelevant true (.allegedVictimSexualBehaviour true true) =
    false := rfl
example : article2858_1PresumedIrrelevant true (.allegedVictimSexualBehaviour false true) =
    true := rfl
example : article2858_1AdmissibilityDebateInCamera true true .delayInReporting = true := rfl
example : article2859OwnMotionGroundBarred true false = false := rfl
example : article2859OwnMotionGroundBarred true true = true := rfl
example : article2860ProductionQualifies (.certifiedTechnologyCopy false) = false := rfl
example : article2860ProofByAnyMeansPermitted true true false = false := rfl
example : article2861ProofByAnyMeansPermitted true true = true := rfl
example : JuridicalActTestimonyFacts.article2862TestimonyBarred
    ⟨true, 150000, false, false, false⟩ = false := rfl
example : JuridicalActTestimonyFacts.article2862TestimonyBarred
    ⟨true, 150001, true, false, false⟩ = true := rfl
example : JuridicalActTestimonyFacts.article2862TestimonyBarred
    ⟨true, 150001, false, true, false⟩ = true := rfl
example : JuridicalActTestimonyFacts.article2862TestimonyBarred
    ⟨true, 150001, true, true, false⟩ = false := rfl
example : JuridicalActTestimonyFacts.article2862TestimonyBarred
    ⟨true, 150001, false, false, true⟩ = false := rfl
example : article2863TestimonyBarred false = true := rfl
example : article2864TestimonyPermitted .challengeValidityOfAct = true := rfl
example : article2865CommencementOfProof .realEvidence false = false := rfl

end QuebecLaw.Evidence
