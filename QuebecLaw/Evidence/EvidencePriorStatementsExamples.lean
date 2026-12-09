import QuebecLaw.Evidence.EvidencePriorStatements

namespace QuebecLaw.Evidence

example : article2866RebuttalEvidenceBarred true false true true = true := rfl
example : article2866RebuttalEvidenceBarred true false false true = false := rfl
example : article2866RebuttalEvidenceBarred true true true false = false := rfl
example : article2867MeansOfProvingOutOfProceedingAdmissionPermitted true false = false := rfl
example : article2868RealEvidenceAdmissible true = true := rfl
example : article2869AdmissibleAsTestimony .madeByPersonWhoDoesNotTestify true false = true := rfl
example : article2869AdmissibleAsTestimony .madeByWitnessBeforeProceeding false true = true := rfl
example : article2869AdmissibleAsTestimony .other true false = false := rfl
example : Article2870NonWitnessStatementFacts.admissible
    ⟨true, true, true, true, true, true, false, .ordinaryCourseEnterpriseDocument, false⟩ =
      true := rfl
example : Article2870NonWitnessStatementFacts.admissible
    ⟨true, true, true, true, true, true, false, .spontaneousAndContemporaneousStatement, true⟩ =
      false := rfl
example : Article2870NonWitnessStatementFacts.admissible
    ⟨true, true, true, true, true, false, true, .documentEnteredInLegallyRequiredRegister, false⟩ =
      false := rfl
example : article2871PriorStatementAdmissible true true false = false := rfl
example : Article2872StatementProof.requirementMet (.writing false) = false := rfl
example : Article2872StatementProof.requirementMet (.otherForm false true) = true := rfl
example : Article2873TranscriptFacts.mayProveStatement ⟨true, true, true, false, false⟩ =
    true := rfl
example : Article2873TranscriptFacts.mayProveStatement ⟨true, true, false, true, false⟩ =
    false := rfl
example : Article2873TranscriptFacts.mayProveStatement ⟨true, true, false, true, true⟩ =
    true := rfl
example : article2874ProvedByRecording true false .ordinaryRecording = false := rfl
example : article2874ProvedByRecording true false (.technologyBasedDocument false) = true := rfl
example : article2874ProvedByRecording true false (.technologyBasedDocument true) = false := rfl
example : article2874_1CriminalJudgmentSufficesToProveFault true true false = false := rfl
example : article2874_1CriminalJudgmentSufficesToProveFault true true true = true := rfl

end QuebecLaw.Evidence
