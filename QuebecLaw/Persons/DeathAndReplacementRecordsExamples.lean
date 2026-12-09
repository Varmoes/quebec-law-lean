import QuebecLaw.Persons.DeathAndReplacementRecords

namespace QuebecLaw.Persons

example : Article122Attester.nurse.mustDrawAttestation true = true := rfl
example : Article122AttestationTransmission.complies
    ⟨true, true, .funeralBusinessTakingChargeOfBody, false, false⟩ = true := by decide
example : Article122AttestationTransmission.complies
    ⟨true, true, .physicianOrNurse, true, false⟩ = false := by decide
example : Article122AttestationTransmission.complies
    ⟨true, true, .other, true, true⟩ = false := by decide
example : article123PeaceOfficersMayAttest true true true = true := rfl
example : article123PeaceOfficersMayAttest true false true = false := rfl
example : Article124DeathAttestationFacts.complies ⟨true, false⟩ = false := rfl
example : Article125DeathDeclarant.declarationComplies (.otherPerson true true) true = true :=
  rfl
example : Article125DeathDeclarant.declarationComplies (.otherPerson false true) true = false :=
  rfl
example : article125FuneralBusinessMustDeclareDisposition true = true := rfl
example : Article126DeathDeclarationFacts.complies ⟨true, true, true, true, true, false⟩ =
    false := rfl

example : article127RegistrarDeterminesDeathTiming true = true := rfl
example : article127DeathPlace (some "actual place") "discovery" = "actual place" := rfl
example : article127DeathPlace none "discovery" = "discovery" := rfl
example : article128AttestationUnknownIdentityRequirementsMet true true false = false := rfl
example : article128AttestationUnknownIdentityRequirementsMet false false false = true := rfl

example : Article129RegistrarNoticeEvent.customaryAdoptionCertificate.noticeDuty =
    .issuingAuthorityNotifiesWithinThirtyDays := rfl
example : Article129RegistrarNoticeEvent.jointDeclarationDissolvingCivilUnion.noticeDuty =
    .receivingNotaryNotifiesWithoutDelay := rfl
example : article129RegistrarMustMakeEntries true = true := rfl
example : article129_1DesignationOutcome .father true 14 true = .designationAssigned .parent :=
  by decide
example : article129_1DesignationOutcome .father true 13 true = .designationAssigned .father :=
  by decide
example : article129_1DesignationOutcome .parent false 14 false = .designationAssigned .parent :=
  by decide
example : article129_1DesignationOutcome .mother false 14 false =
    .requestNotWithinClassifiedChoices := by decide
example : article129_1ChildMustBeNotifiedOfApplication 14 = true := by decide
example : article129_1ParentAuthorityHolderMustInformOfChange 13 = true := by decide

example : article130SummaryInvestigationRequired true true = true := rfl
example : Article130SupplementalDeclaration.registrarMayAmend (.filiation true true false)
    true true = false := rfl
example : Article130SupplementalDeclaration.registrarMayAmend (.filiation true true true)
    true true = true := rfl
example : Article130SupplementalDeclaration.registrarMayAmend .otherThanFiliation true false =
    false := rfl
example : article131EssentialConflictRuleSatisfied true false = false := rfl

example : article132NewActRequired true (some .notifiedAboriginalCustomaryAdoptionCertificate) =
    true := rfl
example : article132NewActRequired false (some .finalDecisionAuthorizingNameOrSexDesignationChange) =
    false := rfl
example : Article132ReplacementFacts.complies ⟨true, true, true, false, true⟩ = false := rfl
example : article132RegistrarMayRequireSignature true = true := rfl
example : Article132_0_1CustomaryCertificateFacts.complies ⟨true, true, true, false, true, true⟩ =
    false := rfl

example : article132_1RegistrarMustDrawUpBirthAct true true
    (some .otherNotifiedActProducingEffectsInQuebec) = true := rfl
example : article132_1RegistrarMustDrawUpBirthAct false true (some .judgmentRenderedInQuebec) =
    false := rfl
example : article132_1ClerkNoticeComplies true false = false := rfl
example : article132_1MinisterMustNotifyForeignCertificateAndNameDeclaration true true =
    false := rfl
example : article132_1MinisterMustNotifyForeignCertificateAndNameDeclaration true false =
    true := rfl
example : article132_1MinisterMustNotifyConversionCertificate true = true := rfl
example : article132_1CustomaryRecognitionNoticeComplies false true = false := rfl

example : article132_2ClerkNoticeDue false = false := rfl
example : Article132_2RecognitionSubject.foreignBirthAct.registrarRoute =
    .insertRecognizedBirthAct := rfl
example : (Article132_2RecognitionSubject.foreignFiliationDecision true).registrarRoute =
    .drawUpUsingRecognizedDecisionAndSupplementalJudgment := rfl
example : (Article132_2RecognitionSubject.foreignFiliationDecision false).registrarRoute =
    .drawUpBirthActFromRecognizedDecision := rfl

example : article133RegistrarMustDrawUpFromJudgment true = true := rfl
example : Article133_1AbsenteeDeathFacts.declarationRouteMet ⟨true, true, false⟩ = false := rfl
example : Article133_1AbsenteeDeathFacts.declarationRouteMet ⟨true, true, true⟩ = true := rfl
example : article133_1RegistrarMustDetermineUnknownParticulars true true = true := rfl
example : article133_1ActEffectsSameAsDeclaratoryJudgment true = true := rfl

end QuebecLaw.Persons
