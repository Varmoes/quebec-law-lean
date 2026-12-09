namespace QuebecLaw.Persons

/-- Articles 97–98 apply to a person returning after a declaratory judgment of death. -/
structure ReturnAfterDeathJudgment where
  declaratoryJudgmentOfDeath : Bool
  returned : Bool
  dissolvedMarriageOrCivilUnion : Bool
  childCustodyOrSupportDifficulty : Bool
  returneeFailedToAct : Bool
  applicantInterested : Bool
  entryFollowingJudgment : Bool
  entryNullifiedByReturn : Bool
  thirdPartyRightsRespected : Bool

def ReturnAfterDeathJudgment.judgmentEffectsCease
    (facts : ReturnAfterDeathJudgment) : Bool :=
  facts.declaratoryJudgmentOfDeath && facts.returned

def ReturnAfterDeathJudgment.unionRemainsDissolved
    (facts : ReturnAfterDeathJudgment) : Bool :=
  facts.judgmentEffectsCease && facts.dissolvedMarriageOrCivilUnion

def ReturnAfterDeathJudgment.custodyOrSupportUsesFamilyLawRules
    (facts : ReturnAfterDeathJudgment) : Bool :=
  facts.unionRemainsDissolved && facts.childCustodyOrSupportDifficulty

def ReturnAfterDeathJudgment.returneeMustApplyForAnnulmentAndRectification
    (facts : ReturnAfterDeathJudgment) : Bool :=
  facts.judgmentEffectsCease

def ReturnAfterDeathJudgment.returneeMayApplyToCancelOrRectifyEntry
    (facts : ReturnAfterDeathJudgment) : Bool :=
  facts.judgmentEffectsCease && facts.entryFollowingJudgment &&
    facts.entryNullifiedByReturn && facts.thirdPartyRightsRespected

def ReturnAfterDeathJudgment.interestedApplicantMayApplyAtReturneesExpense
    (facts : ReturnAfterDeathJudgment) : Bool :=
  facts.judgmentEffectsCease && facts.returneeFailedToAct && facts.applicantInterested

/-- Article 99 refers property recovery to the rules on restitution of prestations. -/
def recoveryUsesRestitutionRules (returnAfterDeclaratoryJudgment : Bool) : Bool :=
  returnAfterDeclaratoryJudgment

def reimbursementOwedToPossessor
    (returnAfterDeclaratoryJudgment possessionInGoodFaith dischargedReturneesObligations
      dischargedOtherwiseThanWithReturneesProperty : Bool) : Bool :=
  returnAfterDeclaratoryJudgment && possessionInGoodFaith && dischargedReturneesObligations &&
    dischargedOtherwiseThanWithReturneesProperty

/-- Article 100. The time comparisons are relative to the payment. -/
def paymentValidAndDischargingOnReturn
    (personReturned heirOrParticularLegatee afterDeclaratoryJudgment
      beforeCancellationOrRectification : Bool) : Bool :=
  personReturned && heirOrParticularLegatee && afterDeclaratoryJudgment &&
    beforeCancellationOrRectification

/-- Article 101. Knowledge of survival alone does not end the apparent heir's rights. -/
def apparentHeirRetainsPossessionAndAcquiresFruitsAndRevenues
    (apparentHeir learnedDeclaredDeadPersonWasAlive propertyRecoveryRequested : Bool) : Bool :=
  apparentHeir && learnedDeclaredDeadPersonWasAlive && !propertyRecoveryRequested

/-- Article 102. Authorization concerns the particular alternative proof used. -/
def deathProofModePermitted (actOfDeath otherModeAuthorizedByLaw : Bool) : Bool :=
  actOfDeath || otherModeAuthorizedByLaw

inductive CivilStatusTask where
  | drawUpAct
  | alterAct
  | keepRegister
  | safeguardRegister
  | ensurePublication

/-- Article 103. Each listed responsibility belongs to the sole officer of civil status. -/
def registrarResponsibleFor (_task : CivilStatusTask) (actorIsRegistrar : Bool) : Bool :=
  actorIsRegistrar

inductive CivilStatusRegisterEntry where
  | civilStatusAct
  | juridicalAct (altersCivilStatusAct : Bool)
  | other

/-- Article 104. -/
def CivilStatusRegisterEntry.belongsInRegister : CivilStatusRegisterEntry → Bool
  | .civilStatusAct => true
  | .juridicalAct altersCivilStatusAct => altersCivilStatusAct
  | .other => false

/-- Article 105. -/
def requiredCivilStatusRegisterCopies : Nat := 2

inductive CivilStatusActKind where
  | birth
  | marriage
  | civilUnion
  | death

/-- Article 107. The type enumerates the four kinds of authentic civil-status act. -/
def CivilStatusActKind.isAuthentic (_kind : CivilStatusActKind) : Bool := true

def civilStatusContentsLimitedToLegalRequirements (allRecordedContentRequired : Bool) : Bool :=
  allRecordedContentRequired

inductive CivilStatusSourceDocument where
  | attestation
  | declaration
  | juridicalAct

/-- Article 108. -/
def registrarMustDrawUpWithoutDelay
    (_kind : CivilStatusActKind) (_document : CivilStatusSourceDocument)
    (receivedByRegistrar occurredInQuebec concernsPersonDomiciledInQuebec : Bool) : Bool :=
  receivedByRegistrar && (occurredInQuebec || concernsPersonDomiciledInQuebec)

structure CivilStatusNameTranscription where
  nameContainsCharacterSignOrCombinationUnusedInFrench : Bool
  transcribedIntoFrench : Bool
  transcriptionEnteredInRegister : Bool
  transcriptionUsedOnActCopiesCertificatesAndAttestations : Bool
  spellingPreservedExceptRequiredModifications : Bool

def CivilStatusNameTranscription.complies (facts : CivilStatusNameTranscription) : Bool :=
  !facts.nameContainsCharacterSignOrCombinationUnusedInFrench ||
    (facts.transcribedIntoFrench && facts.transcriptionEnteredInRegister &&
      facts.transcriptionUsedOnActCopiesCertificatesAndAttestations &&
      facts.spellingPreservedExceptRequiredModifications)

inductive CivilStatusPreparation where
  | signReceivedFrenchDeclaration
  | drawUpInFrenchFromReceivedJudgment
  | drawUpInFrenchFromReceivedEnglishDeclaration
  | drawUpInFrenchFromOtherReceivedAct
  | other

def CivilStatusPreparation.followsArticle109 : CivilStatusPreparation → Bool
  | .other => false
  | _ => true

def civilStatusSummaryInvestigationRequired (necessaryToObtainRequiredInformation : Bool) :
    Bool := necessaryToObtainRequiredInformation

/-- Article 109. The investigation requirement is checked separately from constitution of the act. -/
def civilStatusDeclarationConstitutesAct
    (preparation : CivilStatusPreparation)
    (doneByRegistrar dated assignedRegistrationNumber insertedInRegister : Bool) : Bool :=
  preparation.followsArticle109 && doneByRegistrar && dated &&
    assignedRegistrationNumber && insertedInRegister

/-- Article 110. Applies to each attestation or declaration. -/
def attestationOrDeclarationMeetsArticle110
    (indicatesDate indicatesAuthorsName indicatesAuthorsQuality indicatesAuthorsDomicile
      bearsAuthorsSignature : Bool) : Bool :=
  indicatesDate && indicatesAuthorsName && indicatesAuthorsQuality &&
    indicatesAuthorsDomicile && bearsAuthorsSignature

end QuebecLaw.Persons
