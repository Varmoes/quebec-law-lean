namespace QuebecLaw.PublicationOfRights

inductive Article2981Register where
  | land
  | personalAndMovableRealRights
  deriving Repr, DecidableEq

structure Article2981ApplicationContents where
  identifiesRightHolders : Bool
  identifiesGrantors : Bool
  describesProperty : Bool
  includesPrescribedMentions : Bool
  statesNatureOfRights : Bool
  statesOtherRelevantFactsForPublication : Bool
  deriving Repr

def Article2981ApplicationContents.complies (contents : Article2981ApplicationContents)
    (registry : Article2981Register) : Bool :=
  contents.identifiesRightHolders && contents.identifiesGrantors && contents.describesProperty &&
    contents.includesPrescribedMentions &&
    match registry with
    | .land => true
    | .personalAndMovableRealRights =>
      contents.statesNatureOfRights && contents.statesOtherRelevantFactsForPublication

def article2981_1DivisionMentionComplies (serialNumberLandFileOpened registrationDivisionNamed :
    Bool) : Bool :=
  serialNumberLandFileOpened || registrationDivisionNamed

inductive Article2981_2RightKind where
  | hypothec
  | restrictionOnRightToDispose
  | fixedTermRight
  | other
  deriving Repr, DecidableEq

inductive Article2981_2ExpiryDateEffect where
  | mayFix
  | mustFix
  | outsideThisRule
  deriving Repr, DecidableEq

def article2981_2ExpiryDateEffect (registry : Article2981Register)
    (right : Article2981_2RightKind) : Article2981_2ExpiryDateEffect :=
  match right, registry with
  | .other, _ => .outsideThisRule
  | _, .land => .mayFix
  | _, .personalAndMovableRealRights => .mustFix

inductive Article2982LandApplicationMethod where
  | actItself
  | authenticExtract
  | documentSummary
  | notice (authorizedByLaw : Bool)
  | other
  deriving Repr, DecidableEq

def Article2982LandApplicationMethod.permitted (method : Article2982LandApplicationMethod) :
    Bool :=
  match method with
  | .actItself | .authenticExtract | .documentSummary => true
  | .notice authorized => authorized
  | .other => false

structure Article2982LandApplicationForm where
  completedBeforePresentation : Bool
  enteredNatureOfActOrRights : Bool
  enteredApplicablePartyOrRightHolderIdentity : Bool
  enteredImmovableDescriptionWhereApplicable : Bool
  enteredOtherRequiredInformation : Bool
  deriving Repr

def Article2982LandApplicationForm.complies (form : Article2982LandApplicationForm) : Bool :=
  form.completedBeforePresentation && form.enteredNatureOfActOrRights &&
    form.enteredApplicablePartyOrRightHolderIdentity && form.enteredImmovableDescriptionWhereApplicable &&
    form.enteredOtherRequiredInformation

def article2982PresentationComplies (filedAtLandRegistryOffice onTechnologicalMedium : Bool)
    (method : Article2982LandApplicationMethod) (form : Article2982LandApplicationForm) : Bool :=
  filedAtLandRegistryOffice && onTechnologicalMedium && method.permitted && form.complies

inductive Article2982_1TransferSigner where
  | notary
  | advocate
  | landSurveyor
  | bailiff
  | other
  deriving Repr, DecidableEq

structure Article2982_1TransferAttestation where
  signer : Article2982_1TransferSigner
  signerPerformedTransfer : Bool
  signatureAffixedAsRegulated : Bool
  attestedOnRegistrarsForm : Bool
  attestedSameInformationAsSource : Bool
  attestedIntegrity : Bool
  deriving Repr

def Article2982_1TransferAttestation.complies
    (attestation : Article2982_1TransferAttestation) : Bool :=
  decide (attestation.signer ≠ .other) && attestation.signerPerformedTransfer &&
    attestation.signatureAffixedAsRegulated && attestation.attestedOnRegistrarsForm &&
    attestation.attestedSameInformationAsSource && attestation.attestedIntegrity

/-- The qualifying attestation substitutes for the technology-framework Act's section 17 documentation. -/
def Article2982_1TransferAttestation.standsInLieuOfSection17Documentation
    (attestation : Article2982_1TransferAttestation) : Bool :=
  attestation.complies

inductive Article2983MovableApplicationMethod where
  | noticeUnderDefaultRule
  | alternateAuthorizedByLawOrRegulations
  | other
  deriving Repr, DecidableEq

def article2983PresentationComplies (filedAtPersonalAndMovableRealRightsRegistryOffice : Bool)
    (copiesFiled : Nat) (method : Article2983MovableApplicationMethod) : Bool :=
  filedAtPersonalAndMovableRealRightsRegistryOffice && decide (copiesFiled = 1) &&
    decide (method ≠ .other)

structure Article2984ApplicationFormalities where
  signedAsPrescribed : Bool
  certifiedAsPrescribed : Bool
  presentedAsPrescribed : Bool
  applicationExclusivelyInFrench : Bool
  deriving Repr

def Article2984ApplicationFormalities.complies (facts : Article2984ApplicationFormalities) :
    Bool :=
  facts.signedAsPrescribed && facts.certifiedAsPrescribed && facts.presentedAsPrescribed &&
    facts.applicationExclusivelyInFrench

/-- The accompanying item is the act, extract or other document actually summarized. -/
def article2985SummaryAccompanimentComplies (landRegistrationRequestedBySummary
    summarizedDocumentPresentedWithSummary : Bool) : Bool :=
  !landRegistrationRequestedBySummary || summarizedDocumentPresentedWithSummary

/-- This publication rule applies regardless of the form of a movable-register application. -/
def article2986RightPublishedUnderApplication (rightStatedInApplication
    rightMustBeEnteredInRegister : Bool) : Bool :=
  rightStatedInApplication && rightMustBeEnteredInRegister

inductive Article2986ReferencePurpose where
  | defineSitusOfRight
  | defineExtentOfRight
  | other
  deriving Repr, DecidableEq

def article2986DocumentReferenceAllowed (authorizedByRegulation : Bool)
    (purpose : Article2986ReferencePurpose) : Bool :=
  authorizedByRegulation && decide (purpose ≠ .other)

inductive Article2987SummaryDocuments where
  | singleDocument
  | multipleDocuments (complementary related sameRightEvidencedInMultiple : Bool)
  | none
  deriving Repr, DecidableEq

def Article2987SummaryDocuments.oneSummaryPermitted (documents : Article2987SummaryDocuments) :
    Bool :=
  match documents with
  | .singleDocument => true
  | .multipleDocuments complementary related sameRight => sameRight || (complementary && related)
  | .none => false

structure SignedVerificationAttestation where
  attestsVerifiedIdentity : Bool
  attestsVerifiedQuality : Bool
  attestsVerifiedCapacity : Bool
  attestsDocumentRepresentsExpressedWill : Bool
  deriving Repr, DecidableEq

inductive Article2988LandRegisterResult where
  | registrationOfRight
  | removalOfRight
  | reductionOfEntry
  | other
  deriving Repr, DecidableEq

/-- This specifies the verification attested by signature, independently of proof of the facts. -/
def article2988NotarialSignatureAttestation (notaryReceivedAndSignedAct : Bool)
    (result : Article2988LandRegisterResult) : Option SignedVerificationAttestation :=
  if notaryReceivedAndSignedAct && decide (result ≠ .other) then some ⟨true, true, true, true⟩
  else none

/-- Applies also to minutes of voluntary boundary-marking done informally. -/
def article2989SurveyorSignatureAttestation (surveyorDrewUpAndSignedVoluntaryBoundaryMinutes :
    Bool) : Option SignedVerificationAttestation :=
  if surveyorDrewUpAndSignedVoluntaryBoundaryMinutes then some ⟨true, true, true, true⟩
  else none

/-- The drafter includes officers of justice and municipal clerks or secretaries. -/
def article2990IdentityAttestationRequired (personDrewUpPublicAuthenticAct
    actIsAdjudicative landRegistrationRequired : Bool) : Bool :=
  personDrewUpPublicAuthenticAct && !actIsAdjudicative && landRegistrationRequired

end QuebecLaw.PublicationOfRights
