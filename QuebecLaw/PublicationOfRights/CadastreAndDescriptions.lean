namespace QuebecLaw.PublicationOfRights

inductive RegistryRegulationSubject where
  | applicationStandardsFormOrContent
  | documentFormOrContent (alreadyGovernedByLaw : Bool)
  | movableIdentification
  | openingKeepingOrClosingFiles
  | registerOrFileFormMediumOrContent
  | applicationPreservation
  | landFileNumberingOrRegistryEntries
  | officeHoursConsultationOrIssuance
  | otherImplementationMeasure (necessaryForBookNine : Bool)
  deriving Repr, DecidableEq

def article3024SubjectWithinRegulationPower : RegistryRegulationSubject → Bool
  | .documentFormOrContent alreadyGoverned => !alreadyGoverned
  | .otherImplementationMeasure necessary => necessary
  | _ => true

def article3025MayChangeHoursOrTemporarilyClose (circumstancesRequire : Bool) : Bool :=
  circumstancesRequire

structure ImmatriculationFacts where
  locatedRelativelyOnCadastralPlan : Bool
  boundariesMeasurementsAndAreaShown : Bool
  distinctNumberAssigned : Bool
  ownerIdentified : Bool
  acquisitionModeAndTitleRegistrationNumberShown : Bool
  anyRequiredNumberCorrespondenceShown : Bool
  deriving Repr

def ImmatriculationFacts.article3026Complete (facts : ImmatriculationFacts) : Bool :=
  facts.locatedRelativelyOnCadastralPlan && facts.boundariesMeasurementsAndAreaShown &&
    facts.distinctNumberAssigned && facts.ownerIdentified &&
    facts.acquisitionModeAndTitleRegistrationNumberShown &&
    facts.anyRequiredNumberCorrespondenceShown

def article3027PlanAccuracyPresumed (qualifyingPlanInLandRegister : Bool) : Bool :=
  qualifyingPlanInLandRegister

def article3028PlanEffectiveFrom (dayLandFileOpened : Option Nat) : Option Nat :=
  dayLandFileOpened

def article3028OpeningOrderAndDiligenceMet (inOrderOfReceipt withAllPossibleDiligence : Bool) :
    Bool :=
  inOrderOfReceipt && withAllPossibleDiligence

/-- Applies to publication of a hypothec on the immovable. -/
def article3028_1RenewalRequired (coveredCadastreActProperty hypothecPreviouslyEnteredInSerialLandFile :
    Bool) : Bool :=
  coveredCadastreActProperty && !hypothecPreviouslyEnteredInSerialLandFile

/-- The timely renewal classification incorporates the two-year period from index-file opening. -/
def article3028_1InitiallyPreservedRightsIneffectiveAgainstThirdPerson
    (renewalRequired renewedWithinTwoYears otherCreditorOrLaterAcquirerDulyPublished : Bool) :
    Bool :=
  renewalRequired && !renewedWithinTwoYears && otherCreditorOrLaterAcquirerDulyPublished

/-- Certified copy for deposit at the Land Registry Office and a copy for the municipality. -/
def article3029MinisterMustTransmitCopies
    (planSubmitted ministerSatisfiedLawfulAndAccurate : Bool) : Bool :=
  planSubmitted && ministerSatisfiedLawfulAndAccurate

def article3030OwnershipLotRequirementMet (territoryWithoutCadastre hasSeparateLotNumber :
    Bool) : Bool :=
  territoryWithoutCadastre || hasSeparateLotNumber

/-- Applies to a declaration of co-ownership or co-emphyteusis. -/
def article3030DeclarationImmatriculationRequirementMet
    (cadastralPlanImmatriculatesPrivateAndCommonPortions : Bool) : Bool :=
  cadastralPlanImmatriculatesPrivateAndCommonPortions

inductive CadastralSitusKind where
  | stateResourceRealRight (legallySeparateProperty : Bool)
  | listedNetwork
  | connectionToServedImmovable
  | other
  deriving Repr, DecidableEq

def article3031MayImmatriculateSitus : CadastralSitusKind → Bool
  | .stateResourceRealRight separate => separate
  | .listedNetwork => true
  | .connectionToServedImmovable | .other => false

def article3032LotNumbersSufficient (planInForce eachRelevantWholeLotIndividuallyNumbered :
    Bool) : Bool :=
  planInForce && eachRelevantWholeLotIndividuallyNumbered

def article3033MustRefuseForMissingLotDescription
    (planInForce lotNumberInAct qualifyingNoticeWithActExtractOrSummary : Bool) : Bool :=
  planInForce && !lotNumberInAct && !qualifyingNoticeWithActExtractOrSummary

def article3034MustRefuseForSerialDescription
    (serialFileOpened assignedNumberUsed wholeOrPartialCorrespondenceIndicated : Bool) : Bool :=
  serialFileOpened && !(assignedNumberUsed && wholeOrPartialCorrespondenceIndicated)

inductive NonCadastralRegistrationRoute where
  | existingFile
  | applicationToOpenFile
  | indexOfNamesOnly
  | noRouteEstablished
  deriving Repr, DecidableEq

inductive NonCadastralLandFileStatus where
  | openedAndReferredTo
  | openedWithoutReference
  | unopened
  deriving Repr, DecidableEq

/-- Applies to non-cadastral immovables, qualifying networks and State resource rights. -/
def article3035Route (file : NonCadastralLandFileStatus)
    (openingApplicationSubmitted legallyEligibleToOpenFile
      evidencesRealRightCreatedByAgreementOrAgreementAboutRealRight : Bool) :
    NonCadastralRegistrationRoute :=
  match file with
  | .openedAndReferredTo => .existingFile
  | .openedWithoutReference => .noRouteEstablished
  | .unopened =>
    if openingApplicationSubmitted && legallyEligibleToOpenFile then .applicationToOpenFile
    else if !evidencesRealRightCreatedByAgreementOrAgreementAboutRealRight then .indexOfNamesOnly
    else .noRouteEstablished

def article3035ResourceRightEligibleForSerialFile (declaredSeparatePropertyByLaw : Bool) : Bool :=
  declaredSeparatePropertyByLaw

end QuebecLaw.PublicationOfRights
