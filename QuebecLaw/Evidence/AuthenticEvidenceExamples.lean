import QuebecLaw.Evidence.AuthenticEvidence

namespace QuebecLaw.Evidence

example : Article2813AuthenticityFacts.establishesAuthenticity ⟨true, true⟩ = true := rfl
example : Article2813AuthenticityFacts.establishesAuthenticity ⟨true, false⟩ = false := rfl
example : article2813PresumedAuthentic true = true := rfl
example : Article2814ListedKind.authenticUnderListedCategory .notarialAct false = false := rfl
example : Article2814ListedKind.authenticUnderListedCategory .boundaryMarkingMinutes true =
    true := rfl
example : Article2814ListedKind.authenticUnderListedCategory .other true = false := rfl

example : article2815AuthenticCopy .originalOfAuthenticAct true = true := rfl
example : article2815AuthenticCopy (.authenticCopyOfAuthenticAct false) true = false := rfl
example : article2815AuthenticCopy (.authenticCopyOfAuthenticAct true) true = true := rfl
example : article2815AuthenticCopy (.authenticCopyOfAuthenticAct true) false = false := rfl

example : article2816AuthenticRegisteredDocumentCopy true true .heldByAdverseParty
    .publicOfficerDepositary = true := rfl
example : article2816AuthenticRegisteredDocumentCopy true false .heldByThirdPerson
    .publicOfficerDepositary = false := rfl
example : article2816AuthenticRegisteredDocumentCopy true true .lost
    (.nationalArchivesKeeper true) = true := rfl
example : article2816AuthenticRegisteredDocumentCopy true true .lost
    (.nationalArchivesKeeper false) = false := rfl

example : Article2817ExtractFacts.isAuthentic ⟨true, true, true, true, true⟩ = true := rfl
example : Article2817ExtractFacts.isAuthentic ⟨true, true, false, true, true⟩ = false := rfl
example : article2818RecitalProvesFactAgainstAll true true = true := rfl
example : article2818RecitalProvesFactAgainstAll true false = false := rfl

private def acceptableWitness : Article2819WitnessFacts := ⟨true, true, true, true⟩

example : article2819AllPartiesMeetSigningRequirement
    [.signed, .unableToSign true acceptableWitness] = true := rfl
example : article2819AllPartiesMeetSigningRequirement [.signed, .other] = false := rfl
example : Article2819PartyExecution.meetsRequirement
    (.unableToSign true { acceptableWitness with witnessIsAdult := false }) = false := rfl
example : Article2819PartyExecution.meetsRequirement
    (.unableToSign true { acceptableWitness with witnessCanGiveConsent := false }) = false := rfl
example : Article2819PartyExecution.meetsRequirement
    (.unableToSign true { acceptableWitness with witnessHasNoInterestInAct := false }) = false :=
  rfl
example : Article2819PartyExecution.meetsRequirement
    (.unableToSign true { acceptableWitness with witnessSigned := false }) = false := rfl
example : Article2819NotarialProofSubject.provedAgainstAll .partysDeclarationDirectlyRelatedToAct
    true = true := rfl
example : Article2819NotarialProofSubject.provedAgainstAll .other true = false := rfl

example : Article2820EvidenceKind.authenticCopy.conformityEffect =
    .provesConformityAgainstAllAndSubstitutesForOriginal := rfl
example : Article2820EvidenceKind.authenticExtract.conformityEffect =
    .provesConformityToReproducedPart := rfl
example : Article2821ContestSubject.requiresImprobation
    .contradictsRecitalOfFactOfficerTaskedWithObserving = true := rfl
example : Article2821ContestSubject.officerOrWitnessQualification.requiresImprobation =
    false := rfl
example : Article2821ContestSubject.officersSignature.requiresImprobation = false := rfl

example : Article2822ForeignDocument.proofOnItsFace
    .actApparentlyIssuedByCompetentForeignPublicOfficer =
    .provesContentsAgainstAllWithoutProofOfOfficerStatusOrSignature := rfl
example : Article2822ForeignDocument.proofOnItsFace
    .copyApparentlyIssuedByForeignPublicOfficerWhoIsDepositary =
    .provesConformityAgainstAllAndSubstitutesForOriginal := rfl
example : article2823ForeignPowerOfAttorneyProvesAgainstAll true true true = true := rfl
example : article2823ForeignPowerOfAttorneyProvesAgainstAll true true false = false := rfl
example : article2824NotarialCopyProvesConformityAndSubstitutes true true = true := rfl
example : article2824NotarialCopyProvesConformityAndSubstitutes false true = false := rfl
example : article2825InvocationBearsAuthenticityBurden true true = true := rfl
example : article2825InvocationBearsAuthenticityBurden true false = false := rfl

end QuebecLaw.Evidence
