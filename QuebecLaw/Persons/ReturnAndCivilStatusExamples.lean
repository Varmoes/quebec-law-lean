import QuebecLaw.Persons.ReturnAndCivilStatus

namespace QuebecLaw.Persons

private def returnFacts : ReturnAfterDeathJudgment where
  declaratoryJudgmentOfDeath := true
  returned := true
  dissolvedMarriageOrCivilUnion := true
  childCustodyOrSupportDifficulty := true
  returneeFailedToAct := true
  applicantInterested := true
  entryFollowingJudgment := true
  entryNullifiedByReturn := true
  thirdPartyRightsRespected := false

example : returnFacts.judgmentEffectsCease = true := rfl
example : returnFacts.unionRemainsDissolved = true := rfl
example : returnFacts.custodyOrSupportUsesFamilyLawRules = true := rfl
example : returnFacts.returneeMustApplyForAnnulmentAndRectification = true := rfl
example : returnFacts.returneeMayApplyToCancelOrRectifyEntry = false := rfl
example : returnFacts.interestedApplicantMayApplyAtReturneesExpense = true := rfl
example : recoveryUsesRestitutionRules true = true := rfl
example : reimbursementOwedToPossessor true true true false = false := rfl
example : paymentValidAndDischargingOnReturn true true true true = true := rfl
example : paymentValidAndDischargingOnReturn true true true false = false := rfl
example : apparentHeirRetainsPossessionAndAcquiresFruitsAndRevenues true true false = true := rfl
example : apparentHeirRetainsPossessionAndAcquiresFruitsAndRevenues true true true = false := rfl
example : deathProofModePermitted false true = true := rfl
example : registrarResponsibleFor .ensurePublication false = false := rfl
example : CivilStatusRegisterEntry.belongsInRegister (.juridicalAct false) = false := rfl
example : requiredCivilStatusRegisterCopies = 2 := rfl
example : CivilStatusActKind.isAuthentic .civilUnion = true := rfl
example : civilStatusContentsLimitedToLegalRequirements false = false := rfl
example : registrarMustDrawUpWithoutDelay .birth .attestation true false true = true := rfl

example : CivilStatusNameTranscription.complies
    ⟨true, true, true, false, true⟩ = false := rfl

example : civilStatusSummaryInvestigationRequired true = true := rfl
example : civilStatusDeclarationConstitutesAct
    .drawUpInFrenchFromReceivedEnglishDeclaration true true true true = true := rfl
example : civilStatusDeclarationConstitutesAct
    .signReceivedFrenchDeclaration true true true false = false := rfl
example : attestationOrDeclarationMeetsArticle110 true true true true false = false := rfl

end QuebecLaw.Persons
