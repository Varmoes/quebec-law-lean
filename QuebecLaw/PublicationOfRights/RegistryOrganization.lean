namespace QuebecLaw.PublicationOfRights

inductive Article2969Registry where
  | landRegister
  | registerOfMentions
  | otherRegisterRequiredAtLandRegistryByLawOrRegulation
  | registerOfPersonalAndMovableRealRights
  deriving Repr, DecidableEq

inductive Article2969KeepingAuthority where
  | landRegistrar
  | personalAndMovableRealRightsRegistrar
  deriving Repr, DecidableEq

def Article2969Registry.keepingAuthority (registry : Article2969Registry) :
    Article2969KeepingAuthority :=
  match registry with
  | .landRegister | .registerOfMentions | .otherRegisterRequiredAtLandRegistryByLawOrRegulation =>
    .landRegistrar
  | .registerOfPersonalAndMovableRealRights => .personalAndMovableRealRightsRegistrar

inductive Article2970RightClassification (Division : Type) where
  | concerningImmovable (immovableDivision : Division)
  | movableRealRightAlsoPertainingToImmovable (immovableDivision : Division)
  | otherRightPublishedInMovableRegistry
  deriving Repr, DecidableEq

inductive Article2970PublicationRoute (Division : Type) where
  | landBook (division : Division)
  | personalAndMovableRealRightsRegister
  deriving Repr, DecidableEq

def Article2970RightClassification.publicationRoutes {Division : Type}
    (right : Article2970RightClassification Division) : List (Article2970PublicationRoute Division) :=
  match right with
  | .concerningImmovable division => [.landBook division]
  | .movableRealRightAlsoPertainingToImmovable division =>
    [.personalAndMovableRealRightsRegister, .landBook division]
  | .otherRightPublishedInMovableRegistry => [.personalAndMovableRealRightsRegister]

inductive Article2971ConsultationStatus where
  | publicSubjectToRegulatoryConsultationProcedure
  | notEstablishedUnderArticle2971
  deriving Repr, DecidableEq

def article2971ConsultationStatus (registrarKeepsDocumentForPublication : Bool) :
    Article2971ConsultationStatus :=
  if registrarKeepsDocumentForPublication then .publicSubjectToRegulatoryConsultationProcedure
  else .notEstablishedUnderArticle2971

def article2971_1UseProhibited (usedInformationFromRegistrarsRecords
    personIdentifiedInTheRecord injuresReputation invadesPrivacy : Bool) : Bool :=
  usedInformationFromRegistrarsRecords && personIdentifiedInTheRecord &&
    (injuresReputation || invadesPrivacy)

inductive Article2972LandBookComponent where
  | indexOfImmovables
  | stateResourceDevelopmentRightsRegister
  | publicServiceNetworksAndUnsurveyedTerritoryImmovablesRegister
  | indexOfNames
  deriving Repr, DecidableEq

structure Article2972LandBook (Division : Type) where
  division : Division
  components : List Article2972LandBookComponent
  deriving Repr, DecidableEq

/-- Supply each Québec registration division once. -/
def article2972LandBooks {Division : Type} (divisions : List Division) :
    List (Article2972LandBook Division) :=
  divisions.map fun division =>
    ⟨division, [.indexOfImmovables, .stateResourceDevelopmentRightsRegister,
      .publicServiceNetworksAndUnsurveyedTerritoryImmovablesRegister, .indexOfNames]⟩

def article2972RoutesToIndexOfNames (entryCanGoInImmovablesIndexOrAnotherLandRegistrarRegister :
    Bool) : Bool :=
  !entryCanGoInImmovablesIndexOrAnotherLandRegistrarRegister

/-- One index file is established for each immatriculated immovable on the division's plan. -/
def article2972_1RequiresImmovablesIndexFile (onCadastralPlanForDivisionAndImmatriculated :
    Bool) : Bool :=
  onCadastralPlanForDivisionAndImmatriculated

inductive Article2972_2SerialFileSubject where
  | stateResourceDevelopmentRightWithUnimmatriculatedSitus
  | nonImmatriculatedPublicServiceNetworkInRelevantTerritory
  | nonImmatriculatedImmovableInTerritoryWithoutCadastralSurvey
  | other
  deriving Repr, DecidableEq

inductive Article2972_2SerialFileRegister where
  | stateResourceDevelopmentRightsRegister
  | publicServiceNetworksAndUnsurveyedTerritoryImmovablesRegister
  deriving Repr, DecidableEq

/-- File by qualifying subject within its division, regardless of a common owner. -/
def Article2972_2SerialFileSubject.registerForSerialFile (subject : Article2972_2SerialFileSubject) :
    Option Article2972_2SerialFileRegister :=
  match subject with
  | .stateResourceDevelopmentRightWithUnimmatriculatedSitus => some .stateResourceDevelopmentRightsRegister
  | .nonImmatriculatedPublicServiceNetworkInRelevantTerritory
  | .nonImmatriculatedImmovableInTerritoryWithoutCadastralSurvey =>
    some .publicServiceNetworksAndUnsurveyedTerritoryImmovablesRegister
  | .other => none

/-- A real-right-holder directory supplements both article 2972.2 registers. -/
def article2972_2RealRightHolderDirectoryRequired (_register : Article2972_2SerialFileRegister) :
    Bool :=
  true

inductive Article2972_3Territory where
  | withoutCadastralSurvey
  | withCadastralSurvey (openingPermittedByLaw : Bool)
  deriving Repr, DecidableEq

def article2972_3QualifyingLandFileOpening (territory : Article2972_3Territory)
    (openedAsRegulationsPrescribe : Bool) : Bool :=
  openedAsRegulationsPrescribe && match territory with
    | .withoutCadastralSurvey => true
    | .withCadastralSurvey permitted => permitted

/-- The file covers entries concerning its immovable, real rights or network. -/
def article2972_4LandFileEntries {Entry : Type} (entries : List Entry)
    (concernsFileSubject : Entry → Bool) : List Entry :=
  entries.filter concernsFileSubject

inductive Article2978ConsolidationBasis where
  | ownerOfSeveralUnimmatriculatedImmovables (sameRegistrationDivision : Bool)
  | holderOfResourceDevelopmentRightsWithUnimmatriculatedSitus (sameNature sameDuration : Bool)
  deriving Repr, DecidableEq

def article2978MayRequireConsolidation (basis : Article2978ConsolidationBasis)
    (contiguous chargedWithSameRealRights : Bool) : Bool :=
  contiguous && chargedWithSameRealRights && match basis with
    | .ownerOfSeveralUnimmatriculatedImmovables sameDivision => sameDivision
    | .holderOfResourceDevelopmentRightsWithUnimmatriculatedSitus sameNature sameDuration =>
      sameNature && sameDuration

structure Article2978ApplicationFacts where
  describesImmovableResultingFromConsolidation : Bool
  identifiesRelatedLandFiles : Bool
  identifiesSubsistingEntriesToCarryOver : Bool
  deriving Repr

def Article2978ApplicationFacts.hasRequiredContents (facts : Article2978ApplicationFacts) :
    Bool :=
  facts.describesImmovableResultingFromConsolidation && facts.identifiesRelatedLandFiles &&
    facts.identifiesSubsistingEntriesToCarryOver

/-- Applies upon parcelling an immovable that has not been immatriculated. -/
def article2979NewLandFilesRequired (unimmatriculatedImmovableParcelled : Bool) : Bool :=
  unimmatriculatedImmovableParcelled

structure Article2979DeclarationFacts where
  includedOrAttachedToParcellingDocument : Bool
  describesImmovablesConcerned : Bool
  identifiesOriginalFile : Bool
  identifiesEntriesToCarryOver : Bool
  deriving Repr

def Article2979DeclarationFacts.hasRequiredContents (facts : Article2979DeclarationFacts) :
    Bool :=
  facts.includedOrAttachedToParcellingDocument && facts.describesImmovablesConcerned &&
    facts.identifiesOriginalFile && facts.identifiesEntriesToCarryOver

inductive Article2978Or2979RegistrarAction where
  | recordsCorrespondenceBetweenOldAndNewFiles
  | carriesOverRequiredEntries
  deriving Repr, DecidableEq

/-- Applies on qualifying consolidation or parcelling. -/
def article2978Or2979RegistrarActions : List Article2978Or2979RegistrarAction :=
  [.recordsCorrespondenceBetweenOldAndNewFiles, .carriesOverRequiredEntries]

def article2979_1EntryGoesInRegisterOfMentions (casePrescribedByLaw
    mentionOrEntryRequiredByLawOrRegulation relatesToEntryInLandRegistrarRegister : Bool) :
    Bool :=
  casePrescribedByLaw && mentionOrEntryRequiredByLawOrRegulation &&
    relatesToEntryInLandRegistrarRegister

inductive Article2980PersonalFileOrder where
  | alphabetical
  | alphanumerical
  | numerical
  deriving Repr, DecidableEq

inductive Article2980MovableFilingBasis where
  | chargedMovableDesignation
  | universalityNature
  | grantorName
  deriving Repr, DecidableEq

inductive Article2980OrdinaryFilingBasis where
  | personalRight (order : Article2980PersonalFileOrder)
  | movableRealRight (basis : Article2980MovableFilingBasis)
  deriving Repr, DecidableEq

inductive Article2980FilingSituation where
  | ordinary (basis : Article2980OrdinaryFilingBasis)
  | rightsUnderMovableLease (propertyOtherwiseHasIdentificationNumberFile : Bool)
      (ordinaryBasis : Article2980OrdinaryFilingBasis)
  deriving Repr, DecidableEq

inductive Article2980FileDesignation where
  | personsNamedInApplication (order : Article2980PersonalFileOrder)
  | movable (basis : Article2980MovableFilingBasis)
  | namedLesseeOnly
  deriving Repr, DecidableEq

def Article2980OrdinaryFilingBasis.fileDesignation (basis : Article2980OrdinaryFilingBasis) :
    Article2980FileDesignation :=
  match basis with
  | .personalRight order => .personsNamedInApplication order
  | .movableRealRight movableBasis => .movable movableBasis

def Article2980FilingSituation.fileDesignation (situation : Article2980FilingSituation) :
    Article2980FileDesignation :=
  match situation with
  | .ordinary basis | .rightsUnderMovableLease false basis => basis.fileDesignation
  | .rightsUnderMovableLease true _ => .namedLesseeOnly

/-- Each file lists registrations pertaining to that person or movable. -/
def article2980RegistrationsInFile {Registration : Type} (registrations : List Registration)
    (pertainsToFiledPersonOrMovable : Registration → Bool) : List Registration :=
  registrations.filter pertainsToFiledPersonOrMovable

end QuebecLaw.PublicationOfRights
