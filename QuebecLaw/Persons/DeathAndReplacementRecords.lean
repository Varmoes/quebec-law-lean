namespace QuebecLaw.Persons

inductive Article122Attester where
  | physician
  | nurse
  deriving Repr, DecidableEq

def Article122Attester.mustDrawAttestation (_attester : Article122Attester)
    (establishedDeath : Bool) : Bool :=
  establishedDeath

inductive Article122RegistrarCopySender where
  | physicianOrNurse
  | funeralBusinessTakingChargeOfBody
  | other
  deriving Repr, DecidableEq

structure Article122AttestationTransmission where
  copyTransmittedToPersonRequiredToDeclare : Bool
  registrarCopySentWithoutDelay : Bool
  registrarCopySender : Article122RegistrarCopySender
  declarationCouldBeTransmittedImmediately : Bool
  declarationAccompaniedRegistrarCopy : Bool
  deriving Repr

def Article122AttestationTransmission.complies (facts : Article122AttestationTransmission) :
    Bool :=
  facts.copyTransmittedToPersonRequiredToDeclare && facts.registrarCopySentWithoutDelay &&
    facts.registrarCopySender != .other &&
    (!facts.declarationCouldBeTransmittedImmediately || facts.declarationAccompaniedRegistrarCopy)

/-- Qualifying peace officers then owe the same obligations as the ordinary attesters. -/
def article123PeaceOfficersMayAttest (attestationByPhysicianOrNurseImpossibleWithinReasonableTime
    deathObvious attestationDrawnByTwoPeaceOfficers : Bool) : Bool :=
  attestationByPhysicianOrNurseImpossibleWithinReasonableTime && deathObvious && attestationDrawnByTwoPeaceOfficers

structure Article124DeathAttestationFacts where
  statesDeceasedNameSexAndBirthDate : Bool
  statesDeathPlaceDateAndTime : Bool
  deriving Repr

def Article124DeathAttestationFacts.complies (facts : Article124DeathAttestationFacts) : Bool :=
  facts.statesDeceasedNameSexAndBirthDate && facts.statesDeathPlaceDateAndTime

inductive Article125DeathDeclarant where
  | spouse
  | closeRelative
  | connectedByMarriageOrCivilUnion
  | otherPerson (preferredDeclarantsUnavailable canIdentifyDeceased : Bool)
  deriving Repr

def Article125DeathDeclarant.qualified (declarant : Article125DeathDeclarant) : Bool :=
  match declarant with
  | .spouse | .closeRelative | .connectedByMarriageOrCivilUnion => true
  | .otherPerson preferredUnavailable identifies => preferredUnavailable && identifies

def Article125DeathDeclarant.declarationComplies (declarant : Article125DeathDeclarant)
    (declaredToRegistrarWithoutDelay : Bool) : Bool :=
  declarant.qualified && declaredToRegistrarWithoutDelay

def article125FuneralBusinessMustDeclareDisposition (hasTakenChargeOfBody : Bool) : Bool :=
  hasTakenChargeOfBody

structure Article126DeathDeclarationFacts where
  statesNameAndBirthActSexDesignation : Bool
  statesBirthPlaceAndDate : Bool
  statesMarriageOrCivilUnionDetailsAndSpouseNameIfApplicable : Bool
  statesParentsNamesAndLastDomicile : Bool
  statesDeathPlaceDateAndTime : Bool
  statesBodyDispositionTimePlaceAndMode : Bool
  deriving Repr

def Article126DeathDeclarationFacts.complies (facts : Article126DeathDeclarationFacts) : Bool :=
  facts.statesNameAndBirthActSexDesignation && facts.statesBirthPlaceAndDate &&
    facts.statesMarriageOrCivilUnionDetailsAndSpouseNameIfApplicable &&
    facts.statesParentsNamesAndLastDomicile && facts.statesDeathPlaceDateAndTime &&
    facts.statesBodyDispositionTimePlaceAndMode

/-- The registrar establishes unknown death timing from the coroner's report and circumstances. -/
def article127RegistrarDeterminesDeathTiming (dateAndTimeUnknown : Bool) : Bool :=
  dateAndTimeUnknown

def article127DeathPlace {Place : Type} (knownDeathPlace : Option Place)
    (bodyDiscoveryPlace : Place) : Place :=
  knownDeathPlace.getD bodyDiscoveryPlace

def article128AttestationUnknownIdentityRequirementsMet (identityUnknown
    bodyDescribed discoveryCircumstancesRecorded : Bool) : Bool :=
  !identityUnknown || (bodyDescribed && discoveryCircumstancesRecorded)

inductive Article129RegistrarNoticeEvent where
  | judgmentModifyingCivilStatus
  | customaryAdoptionCertificate
  | jointDeclarationDissolvingCivilUnion
  deriving Repr, DecidableEq

inductive Article129RegistrarNoticeDuty where
  | clerkNotifiesWhenJudgmentFinal
  | issuingAuthorityNotifiesWithinThirtyDays
  | receivingNotaryNotifiesWithoutDelay
  deriving Repr, DecidableEq

def Article129RegistrarNoticeEvent.noticeDuty (event : Article129RegistrarNoticeEvent) :
    Article129RegistrarNoticeDuty :=
  match event with
  | .judgmentModifyingCivilStatus => .clerkNotifiesWhenJudgmentFinal
  | .customaryAdoptionCertificate => .issuingAuthorityNotifiesWithinThirtyDays
  | .jointDeclarationDissolvingCivilUnion => .receivingNotaryNotifiesWithoutDelay

/-- On receipt of a qualifying notice, the registrar makes the necessary entries. -/
def article129RegistrarMustMakeEntries (qualifyingNoticeReceived : Bool) : Bool :=
  qualifyingNoticeReceived

inductive Article129_1ParentDesignation where
  | father
  | mother
  | parent
  deriving Repr, DecidableEq

inductive Article129_1DesignationOutcome where
  | designationAssigned (designation : Article129_1ParentDesignation)
  | requestNotWithinClassifiedChoices
  deriving Repr, DecidableEq

/--
The sex-correspondence input is assessed against the applicant's own birth
act. An objection by the child aged at least fourteen is operative for a
requested father or mother designation.
-/
def article129_1DesignationOutcome (requested : Article129_1ParentDesignation)
    (correspondsToApplicantsBirthActSex : Bool) (childAge : Nat)
    (childObjected : Bool) : Article129_1DesignationOutcome :=
  match requested with
  | .parent => .designationAssigned .parent
  | .father | .mother =>
    if correspondsToApplicantsBirthActSex then
      if decide (14 ≤ childAge) && childObjected then .designationAssigned .parent
      else .designationAssigned requested
    else .requestNotWithinClassifiedChoices

def article129_1ChildMustBeNotifiedOfApplication (childAge : Nat) : Bool :=
  decide (14 ≤ childAge)

def article129_1ParentAuthorityHolderMustInformOfChange (childAge : Nat) : Bool :=
  decide (childAge < 14)

/-- The registrar investigates, draws up and inserts the act in the listed cases. -/
def article130SummaryInvestigationRequired (coveredEventOccurredInQuebec
    attestationOrDeclarationOmittedInaccurateOrLate : Bool) : Bool :=
  coveredEventOccurredInQuebec && attestationOrDeclarationOmittedInaccurateOrLate

inductive Article130SupplementalDeclaration where
  | otherThanFiliation
  | filiation (childConsentIfFourteenOrOver noOtherEstablishedFiliation
      prescribedNoticePublishedAndTwentyDaysPassedWithoutObjection : Bool)
  deriving Repr

def Article130SupplementalDeclaration.registrarMayAmend (declaration : Article130SupplementalDeclaration)
    (lateAdditionDoesNotContradict originalDeclarantConsented : Bool) : Bool :=
  lateAdditionDoesNotContradict && originalDeclarantConsented &&
    match declaration with
    | .otherThanFiliation => true
    | .filiation consent noOtherFiliation noObjection =>
      consent && noOtherFiliation && noObjection

/-- The application must come from the registrar or an interested person if authorization is needed. -/
def article131EssentialConflictRuleSatisfied (essentialParticularsContradict
    courtAuthorizedOnQualifiedApplication : Bool) : Bool :=
  !essentialParticularsContradict || courtAuthorizedOnQualifiedApplication

inductive Article132NewActBasis where
  | notifiedJudgmentChangingEssentialParticular
  | finalDecisionAuthorizingNameOrSexDesignationChange
  | notifiedAboriginalCustomaryAdoptionCertificate
  deriving Repr, DecidableEq

def article132NewActRequired (interestedPersonApplied : Bool)
    (establishedBasis : Option Article132NewActBasis) : Bool :=
  interestedPersonApplied && establishedBasis.isSome

def article132RegistrarMayRequireSignature (personCouldSignOriginalDeclaration : Bool) :
    Bool :=
  personCouldSignOriginalDeclaration

structure Article132ReplacementFacts where
  newActSubstitutesForOriginal : Bool
  repeatsUnaffectedParticulars : Bool
  statesRecognizedPreexistingFiliationAndAntecedenceIfApplicable : Bool
  statesSubsistingCustomaryAdoptionRelationsAndRefersToAlteringActIfApplicable : Bool
  substitutionNotedInOriginal : Bool
  deriving Repr

def Article132ReplacementFacts.complies (facts : Article132ReplacementFacts) : Bool :=
  facts.newActSubstitutesForOriginal && facts.repeatsUnaffectedParticulars &&
    facts.statesRecognizedPreexistingFiliationAndAntecedenceIfApplicable &&
    facts.statesSubsistingCustomaryAdoptionRelationsAndRefersToAlteringActIfApplicable &&
    facts.substitutionNotedInOriginal

structure Article132_0_1CustomaryCertificateFacts where
  statesChildNameSexAndBirthPlaceDateAndTime : Bool
  statesAdoptionDateAndNewNameIfApplicable : Bool
  identifiesOriginParentsAndAdoptersWithBirthDatesAndDomiciles : Bool
  confirmsApplicableAboriginalCustom : Bool
  statesRecognizedFiliationAndSubsistingRightsAndObligationsIfApplicable : Bool
  statesCertificateDateAndAuthorNameCapacityDomicileAndSignature : Bool
  deriving Repr

def Article132_0_1CustomaryCertificateFacts.complies
    (facts : Article132_0_1CustomaryCertificateFacts) : Bool :=
  facts.statesChildNameSexAndBirthPlaceDateAndTime &&
    facts.statesAdoptionDateAndNewNameIfApplicable &&
    facts.identifiesOriginParentsAndAdoptersWithBirthDatesAndDomiciles &&
    facts.confirmsApplicableAboriginalCustom &&
    facts.statesRecognizedFiliationAndSubsistingRightsAndObligationsIfApplicable &&
    facts.statesCertificateDateAndAuthorNameCapacityDomicileAndSignature

inductive Article132_1ForeignDomicileAdoptionBasis where
  | judgmentRenderedInQuebec
  | decisionJudiciallyRecognizedInQuebec
  | otherNotifiedActProducingEffectsInQuebec
  deriving Repr, DecidableEq

def article132_1RegistrarMustDrawUpBirthAct (childDomiciledOutsideQuebec adopterDomiciledInQuebec :
    Bool) (qualifyingBasis : Option Article132_1ForeignDomicileAdoptionBasis) : Bool :=
  childDomiciledOutsideQuebec && adopterDomiciledInQuebec && qualifyingBasis.isSome

def article132_1ClerkNoticeComplies (notifiedWhenJudgmentFinal
    decisionOrActAttachedIfApplicable : Bool) : Bool :=
  notifiedWhenJudgmentFinal && decisionOrActAttachedIfApplicable

def article132_1MinisterMustNotifyForeignCertificateAndNameDeclaration
    (receivedDocumentsUnderConventionAct appliedToCourtUnderSection9SecondParagraph :
      Bool) : Bool :=
  receivedDocumentsUnderConventionAct && !appliedToCourtUnderSection9SecondParagraph

def article132_1MinisterMustNotifyConversionCertificate (applicableCertificateDrawnUp : Bool) :
    Bool :=
  applicableCertificateDrawnUp

def article132_1CustomaryRecognitionNoticeComplies (notifiedWithinThirtyDays
    recognizedActAttached : Bool) : Bool :=
  notifiedWithinThirtyDays && recognizedActAttached

inductive Article132_2RecognitionSubject where
  | foreignBirthAct
  | foreignFiliationDecision (establishedFiliationToOnlyOneProjectSpouse : Bool)
  deriving Repr, DecidableEq

inductive Article132_2RegistrarRoute where
  | insertRecognizedBirthAct
  | drawUpBirthActFromRecognizedDecision
  | drawUpUsingRecognizedDecisionAndSupplementalJudgment
  deriving Repr, DecidableEq

/--
Assumes the classified parental-project and foreign-domicile facts required
by the article. Notice of the recognition judgment is due on finality.
-/
def article132_2ClerkNoticeDue (qualifyingRecognitionJudgmentFinal : Bool) : Bool :=
  qualifyingRecognitionJudgmentFinal

/-- On receipt of the recognition judgment. The supplemental judgment is the one under art. 541.34, second paragraph. -/
def Article132_2RecognitionSubject.registrarRoute
    (subject : Article132_2RecognitionSubject) : Article132_2RegistrarRoute :=
  match subject with
  | .foreignBirthAct => .insertRecognizedBirthAct
  | .foreignFiliationDecision false => .drawUpBirthActFromRecognizedDecision
  | .foreignFiliationDecision true => .drawUpUsingRecognizedDecisionAndSupplementalJudgment

def article133RegistrarMustDrawUpFromJudgment (declaratoryDeathJudgmentNotified : Bool) :
    Bool :=
  declaratoryDeathJudgmentNotified

structure Article133_1AbsenteeDeathFacts where
  courtFoundGuiltForCausingDeathOfMissingPersonOrDisappearanceOfBody : Bool
  interestedPersonDeclaresDeath : Bool
  copyOfFinalGuiltyJudgmentAttached : Bool
  deriving Repr

def Article133_1AbsenteeDeathFacts.declarationRouteMet (facts : Article133_1AbsenteeDeathFacts) :
    Bool :=
  facts.courtFoundGuiltForCausingDeathOfMissingPersonOrDisappearanceOfBody &&
    facts.interestedPersonDeclaresDeath && facts.copyOfFinalGuiltyJudgmentAttached

/-- Unknown death particulars are determined from the judgment and circumstances. -/
def article133_1RegistrarMustDetermineUnknownParticulars (qualifyingDeclaration
    deathParticularsUnknown : Bool) : Bool :=
  qualifyingDeclaration && deathParticularsUnknown

def article133_1ActEffectsSameAsDeclaratoryJudgment (actDrawnUpUnderArticle : Bool) : Bool :=
  actDrawnUpUnderArticle

end QuebecLaw.Persons
