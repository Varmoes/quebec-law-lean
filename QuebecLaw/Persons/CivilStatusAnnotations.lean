namespace QuebecLaw.Persons

inductive CivilStatusAnnotationTarget where
  | birthAct
  | marriageAct
  | civilUnionAct
  | deathAct
  deriving Repr, DecidableEq

inductive ExistingCivilStatusUnionAct where
  | marriage
  | civilUnion
  deriving Repr, DecidableEq

inductive CivilStatusActToCrossReference where
  | marriage
  | civilUnion
  | death (applicableMarriageOrCivilUnionAct : Option ExistingCivilStatusUnionAct)
  deriving Repr, DecidableEq

def article134AnnotationTargets :
    CivilStatusActToCrossReference → List CivilStatusAnnotationTarget
  | .marriage | .civilUnion => [.birthAct]
  | .death (some .marriage) => [.birthAct, .marriageAct]
  | .death (some .civilUnion) => [.birthAct, .civilUnionAct]
  | .death _ => [.birthAct]

inductive RegistrarCivilStatusNotification where
  | divorceJudgment
  | jointNotarialDeclarationOrJudgmentDissolvingCivilUnion
  | marriageDeclarationIndicatingExistingCivilUnion
  | judgmentDeclaringMarriageNull
  | judgmentDeclaringCivilUnionNull
  | judgmentAnnullingDeclaratoryJudgmentOfDeath
  deriving Repr, DecidableEq

inductive RegistrarCivilStatusUpdate where
  | annotateEachPartysActs (targets : List CivilStatusAnnotationTarget)
  | annotateCivilUnionAct
  | cancelAndEnsureRegistryCoherence (target : CivilStatusAnnotationTarget)
  deriving Repr, DecidableEq

def article135RequiredUpdate : RegistrarCivilStatusNotification → RegistrarCivilStatusUpdate
  | .divorceJudgment => .annotateEachPartysActs [.birthAct, .marriageAct]
  | .jointNotarialDeclarationOrJudgmentDissolvingCivilUnion =>
      .annotateEachPartysActs [.birthAct, .civilUnionAct]
  | .marriageDeclarationIndicatingExistingCivilUnion => .annotateCivilUnionAct
  | .judgmentDeclaringMarriageNull => .cancelAndEnsureRegistryCoherence .marriageAct
  | .judgmentDeclaringCivilUnionNull => .cancelAndEnsureRegistryCoherence .civilUnionAct
  | .judgmentAnnullingDeclaratoryJudgmentOfDeath => .cancelAndEnsureRegistryCoherence .deathAct

inductive CivilStatusAnnotationBasis where
  | judgment (subjectDateCourtAndRecordNumberEntered : Bool)
  | otherAct (entriesEnableRetrievalOfAlteringAct : Bool)
  deriving Repr, DecidableEq

def article136NotationRequirementsMet : CivilStatusAnnotationBasis → Bool
  | .judgment judgmentDetails => judgmentDetails
  | .otherAct retrievable => retrievable

inductive ForeignCivilStatusInsertionBasis where
  | receivedCivilStatusAct (personDomiciledInQuebec : Bool)
  | receivedJuridicalActAlteringOrReplacingCivilStatusActHeldByRegistrar
  | other
  deriving Repr, DecidableEq

inductive ForeignCivilStatusInsertionDuty where
  | insertAsIfDrawnUpInQuebec
  | insertAndMakeNecessaryRegistryEntries
  deriving Repr, DecidableEq

/-- Assumes that the submitted act was made outside Québec, subject to valid refusal under article 138. -/
def article137InsertionDuty : ForeignCivilStatusInsertionBasis → Option ForeignCivilStatusInsertionDuty
  | .receivedCivilStatusAct true => some .insertAsIfDrawnUpInQuebec
  | .receivedJuridicalActAlteringOrReplacingCivilStatusActHeldByRegistrar =>
      some .insertAndMakeNecessaryRegistryEntries
  | _ => none

def article137ForeignActRemainsSemiAuthentic (actMadeOutsideQuebec validityRecognizedByQuebecCourt :
    Bool) : Bool :=
  actMadeOutsideQuebec && !validityRecognizedByQuebecCourt

/-- Concerns issuance of a copy, certificate or attestation relating to the inserted act. -/
def article137SemiAuthenticityNotationRequired
    (insertedForeignAct validityRecognizedByQuebecCourt : Bool) : Bool :=
  article137ForeignActRemainsSemiAuthentic insertedForeignAct validityRecognizedByQuebecCourt

def article138RegistrarMayRefuse (foreignCivilStatusOrJuridicalAct validityDoubtful
    validityRecognizedByQuebecCourt : Bool) : Bool :=
  foreignCivilStatusOrJuridicalAct && validityDoubtful && !validityRecognizedByQuebecCourt

/-- Applies to drawing up a replacement act or making a notation on an act already held. -/
def article139RegistrarBarredWithoutCourtAuthorization
    (foreignCivilStatusActLostDestroyedOrCopyUnobtainable courtAuthorized : Bool) : Bool :=
  foreignCivilStatusActLostDestroyedOrCopyUnobtainable && !courtAuthorized

inductive CivilStatusTranslationRule where
  | foreignCivilStatusOrJuridicalAct (inFrench : Bool)
  | indigenousCustomaryAdoptionCertificateOrRecognitionAct (inFrenchOrEnglish : Bool)
  | other
  deriving Repr, DecidableEq

def article140QuebecAuthenticatedTranslationRequired : CivilStatusTranslationRule → Bool
  | .foreignCivilStatusOrJuridicalAct inFrench => !inFrench
  | .indigenousCustomaryAdoptionCertificateOrRecognitionAct inFrenchOrEnglish => !inFrenchOrEnglish
  | .other => false

def article141RectificationOrInsertionOrderReservedToCourt
    (chapterProvidesException : Bool) : Bool :=
  !chapterProvidesException

def article141CourtMayReview (registrarDecisionRelatesToCivilStatusAct interestedPersonApplies :
    Bool) : Bool :=
  registrarDecisionRelatesToCivilStatusAct && interestedPersonApplies

inductive CivilStatusRegistrarCorrection where
  | mandatoryClericalCorrection
  | permissiveCorrectionToBirthActName
  | noModeledCorrectionGround
  deriving Repr, DecidableEq

/-- Classifies one proposed correction. -/
def article142CorrectionRule (clericalError nameDiffersFromBirthAct : Bool) :
    CivilStatusRegistrarCorrection :=
  if clericalError then .mandatoryClericalCorrection
  else if nameDiffersFromBirthAct then .permissiveCorrectionToBirthActName
  else .noModeledCorrectionGround

/-- Article 143 requires reconstitution from information obtained, using the Code of Civil Procedure. -/
def article143RegistrarMustReconstitute (actLostOrDestroyed : Bool) : Bool :=
  actLostOrDestroyed

end QuebecLaw.Persons
