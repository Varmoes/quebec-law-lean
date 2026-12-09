namespace QuebecLaw.Persons

structure BirthEventFields where
  place : Bool
  date : Bool
  time : Bool
  deriving Repr

def BirthEventFields.complete (fields : BirthEventFields) : Bool :=
  fields.place && fields.date && fields.time

def article111BirthAttestationCompliant (drawnUpByBirthAttendant : Bool)
    (event : BirthEventFields) (childsSex birthParentsName birthParentsDomicile : Bool) : Bool :=
  drawnUpByBirthAttendant && event.complete && childsSex && birthParentsName && birthParentsDomicile

def article112CopyDeliveryCompliant (copyForRequiredDeclarants
    separateCopySentToRegistrarWithoutDelay : Bool) : Bool :=
  copyForRequiredDeclarants && separateCopySentToRegistrarWithoutDelay

inductive SurrogacyResponseDocument where
  | statementOfConsent541_9 (copyProvided : Bool)
  | deathBeforeExpressionOfWill (documentIndicatingDeathProvided : Bool)
  | incapacityBeforeExpressionOfWill (certificateOfIncapacityProvided : Bool)
  deriving Repr, DecidableEq

def SurrogacyResponseDocument.provided : SurrogacyResponseDocument → Bool
  | .statementOfConsent541_9 provided
  | .deathBeforeExpressionOfWill provided
  | .incapacityBeforeExpressionOfWill provided => provided

def article113BirthDeclarationCompliant (byOneOrBothParents toRegistrar : Bool)
    (elapsedDays : Nat) : Bool :=
  byOneOrBothParents && toRegistrar && decide (elapsedDays ≤ 30)

def article113SurrogacyDocumentsCompliant (authenticNotarizedAgreementCopyProvided : Bool)
    (response : SurrogacyResponseDocument) : Bool :=
  authenticNotarizedAgreementCopyProvided && response.provided

def article113_1BirthParentMustDeclareOwnFiliation
    (isBirthParent displacedBySurrogacyFiliationRules : Bool) : Bool :=
  isBirthParent && !displacedBySurrogacyFiliationRules

inductive Article114FiliationDeclarant where
  | parentDeclaringOwn
  | spouseInMarriageOrCivilUnion (conceivedOrBornDuringUnion : Bool)
  | deFactoSpouse (conceivedOrBornDuringUnion spouseAffidavitEstablishesTiming
      corroboratingThirdPersonAffidavit otherApplicableEvidenceProvided : Bool)
  | anotherPerson (authorizedByParent : Bool)
  deriving Repr, DecidableEq

def article114FiliationDeclarationPermitted : Article114FiliationDeclarant → Bool
  | .parentDeclaringOwn => true
  | .spouseInMarriageOrCivilUnion during => during
  | .deFactoSpouse during timing corroboration otherEvidence =>
      during && timing && corroboration && otherEvidence
  | .anotherPerson authorized => authorized

def article114DeFactoAffidavitTiming (bornDuringUnion : Bool)
    (daysAfterEndOfUnion : Option Nat) : Bool :=
  bornDuringUnion || (daysAfterEndOfUnion.any fun days => decide (days ≤ 300))

def article114SummaryInvestigationRequired (additionalInformationNeeded : Bool) : Bool :=
  additionalInformationNeeded

inductive Article115DeclarantDesignation where
  | father | mother | parent
  deriving Repr, DecidableEq

def article115Designation (designationAccordingToActOfBirth : Article115DeclarantDesignation)
    (choosesParent : Bool) : Article115DeclarantDesignation :=
  if choosesParent then .parent else designationAccordingToActOfBirth

def article115BirthDeclarationFields (event : BirthEventFields)
    (assignedChildName multipleGivenNames usualGivenName childsSex parentsNamesAndDomiciles
      relationshipToChild : Bool) : Bool :=
  event.complete && assignedChildName && (!multipleGivenNames || usualGivenName) &&
    childsSex && parentsNamesAndDomiciles && relationshipToChild

def article116CustodianMustDeclare (sheltersOrHoldsNewborn
    parentsUnknownOrPreventedFromActing : Bool) : Bool :=
  sheltersOrHoldsNewborn && parentsUnknownOrPreventedFromActing

def article116DeclarationCompliant (toRegistrar : Bool) (elapsedDays : Nat)
    (childsSex knownChildNameAndBirthDetails factsAndCircumstancesNote
      knownParentsNamesInNote : Bool) : Bool :=
  toRegistrar && decide (elapsedDays ≤ 30) && childsSex && knownChildNameAndBirthDetails &&
    factsAndCircumstancesNote && knownParentsNamesInNote

inductive Article116CustodianAgreementCopy where
  | hasAccess (authenticCopyProvided : Bool)
  | noAccess (informationHeldProvided : Bool)
  deriving Repr, DecidableEq

def article116CustodianSurrogacyDocuments (agreement : Article116CustodianAgreementCopy)
    (response : SurrogacyResponseDocument) : Bool :=
  response.provided &&
    match agreement with
    | .hasAccess provided | .noAccess provided => provided

def article116RegistrarMayObtainAuthenticCopy : Article116CustodianAgreementCopy → Bool
  | .hasAccess _ => false
  | .noAccess _ => true

def article116_1SexEntryConditionPermitted (requiresMedicalTreatmentOrSurgery : Bool) : Bool :=
  !requiresMedicalTreatmentOrSurgery

def article117RegistrarDeterminationRequired (birthDetailsUnknown : Bool) : Bool :=
  birthDetailsUnknown

def article117DeterminationBasis (usesMedicalReport usesPresumptionsFromCircumstances : Bool) :
    Bool :=
  usesMedicalReport && usesPresumptionsFromCircumstances

def article118MarriageDeclarationCompliant (byOfficiant toRegistrar : Bool)
    (daysSinceSolemnization : Nat) : Bool :=
  byOfficiant && toRegistrar && decide (daysSinceSolemnization ≤ 30)

structure UnionDeclarationFields where
  spousesNamesAndDomiciles : Bool
  spousesBirthPlacesAndDates : Bool
  unionPlaceAndDate : Bool
  spousesParentsNames : Bool
  witnessNames : Bool
  officiantNameDomicileAndCapacity : Bool
  religiousSocietyWhereApplicable : Bool
  deriving Repr

def article119MarriageDeclarationFields (fields : UnionDeclarationFields) : Bool :=
  fields.spousesNamesAndDomiciles && fields.spousesBirthPlacesAndDates &&
    fields.unionPlaceAndDate && fields.spousesParentsNames && fields.witnessNames &&
    fields.officiantNameDomicileAndCapacity && fields.religiousSocietyWhereApplicable

def article120MarriageDeclarationAdditionalFields (dispensationGranted dispensationRecorded
    alreadyInCivilUnion priorCivilUnionRecorded spouseIsMinor courtAuthorizationRecorded : Bool) :
    Bool :=
  (!dispensationGranted || dispensationRecorded) &&
    (!alreadyInCivilUnion || priorCivilUnionRecorded) &&
    (!spouseIsMinor || courtAuthorizationRecorded)

def article121DeclarationSigned (officiantSigned spousesSigned witnessesSigned : Bool) : Bool :=
  officiantSigned && spousesSigned && witnessesSigned

def article121_1CivilUnionDeclarationCompliant (byOfficiant toRegistrar withoutDelay : Bool) : Bool :=
  byOfficiant && toRegistrar && withoutDelay

def article121_2CivilUnionDeclarationFields (fields : UnionDeclarationFields)
    (dispensationGranted dispensationRecorded : Bool) : Bool :=
  article119MarriageDeclarationFields fields && (!dispensationGranted || dispensationRecorded)

def article121_3DeclarationSigned (officiantSigned spousesSigned witnessesSigned : Bool) : Bool :=
  article121DeclarationSigned officiantSigned spousesSigned witnessesSigned

end QuebecLaw.Persons
