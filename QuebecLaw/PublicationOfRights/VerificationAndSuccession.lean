namespace QuebecLaw.PublicationOfRights

structure Article2991PrivateWritingFacts where
  statesDateAndPlaceDrawnUp : Bool
  accompaniedByNotaryOrAdvocateCertificate : Bool
  certifiesPartiesIdentityQualityAndCapacity : Bool
  certifiesFormalValidityAndExpressionOfPartiesWill : Bool
  deriving Repr

/-- For private writings underlying a land registration, removal, or reduction. -/
def Article2991PrivateWritingFacts.complies (facts : Article2991PrivateWritingFacts) : Bool :=
  facts.statesDateAndPlaceDrawnUp && facts.accompaniedByNotaryOrAdvocateCertificate &&
    facts.certifiesPartiesIdentityQualityAndCapacity &&
    facts.certifiesFormalValidityAndExpressionOfPartiesWill

/-- For a land registration sought by summary. A notarial summary can rely on the signature. -/
def article2992SummaryAccuracyCertified (preparingNotaryOrAdvocateCertifiedAccuracy
    notarialSummarySignedByNotary : Bool) : Bool :=
  preparingNotaryOrAdvocateCertifiedAccuracy || notarialSummarySignedByNotary

structure Article2993CertificationFormFacts where
  implicitInAuthorizedSignatureOfNotaryOrLandSurveyor : Bool
  declarationContainsDate : Bool
  declarationNamesDeclarantAndStatesQuality : Bool
  declarationStatesPlaceOfPracticeOrFunctions : Bool
  deriving Repr

def Article2993CertificationFormFacts.complies (facts : Article2993CertificationFormFacts) :
    Bool :=
  facts.implicitInAuthorizedSignatureOfNotaryOrLandSurveyor ||
    (facts.declarationContainsDate && facts.declarationNamesDeclarantAndStatesQuality &&
      facts.declarationStatesPlaceOfPracticeOrFunctions)

def article2994CourtMayAuthorizeDespiteMissingCertification (actSubjectOrAdmissibleToLandPublication
    requiredCertificationImpossible : Bool) : Bool :=
  actSubjectOrAdmissibleToLandPublication && requiredCertificationImpossible

def article2994RegistrationMeetsJudgmentRequirements (courtAuthorizedPublication
    copyOfFinalJudgmentAccompaniesApplication : Bool) : Bool :=
  courtAuthorizedPublication && copyOfFinalJudgmentAccompaniesApplication

inductive Article2995LandDocument where
  | familyResidenceDeclaration
  | immovableLease
  | otherNoticePrescribedByLaw
  | legalOrMovableHypothecRegistrationNotice
  | familyJudgmentRightRegistrationCancellationOrReductionNotice
  | familyResidenceDeclarationCancellationNotice
  | cadastralRightRegistrationNotice
  | publishedRightHolderOrGrantorChangeOfNameNotice
  | dissolvedCorporationDebtSecuritiesTransmissionNotice
  | hypothecaryRepresentativeReplacementNotice
  | other
  deriving Repr, DecidableEq

def article2995VerificationCertificateRequiredInPersonalAndMovableRealRightsRegister :
    Bool :=
  false

def Article2995LandDocument.witnessesMayReplaceVerification (document : Article2995LandDocument)
    (signedInPresenceOfTwoWitnessesWhoSigned oneWitnessUnderOath : Bool) : Bool :=
  match document with
  | .familyResidenceDeclaration | .immovableLease | .otherNoticePrescribedByLaw =>
    signedInPresenceOfTwoWitnessesWhoSigned && oneWitnessUnderOath
  | _ => false

structure Article2996BoundaryMarkingFacts where
  relatedPlanAccompaniesMinutes : Bool
  minutesAccompanyJudgmentApplicationIfHomologated : Bool
  expresslyStatesBoundaryCoincidesWithCadastralLots : Bool
  planAmendmentIndicatedInLandRegister : Bool
  amendmentNoticeForAffectedLotsRegistered : Bool
  deriving Repr

/-- The determination report is optional. The alternative cures absence of the statement. -/
def Article2996BoundaryMarkingFacts.complies (facts : Article2996BoundaryMarkingFacts) :
    Bool :=
  facts.relatedPlanAccompaniesMinutes && facts.minutesAccompanyJudgmentApplicationIfHomologated &&
    (facts.expresslyStatesBoundaryCoincidesWithCadastralLots ||
      (facts.planAmendmentIndicatedInLandRegister && facts.amendmentNoticeForAffectedLotsRegistered))

/-- Cadastral plans do not use this provision. -/
def article2997PlanPublicationRouteMet (landRegistryDepositRequiredByAct cadastralPlan
    planPresented noticeDesignatingImmovablePresented : Bool) : Bool :=
  landRegistryDepositRequiredByAct && !cadastralPlan && planPresented &&
    noticeDesignatingImmovablePresented

inductive Article2998MovableSubject where
  | transmissionOfHypothecaryClaim
  | transmissionOfRestrictionOnDisposition
  | advanceRegistration
  | other
  deriving Repr, DecidableEq

/-- Assumes the right of an heir or legatee by particular title in a succession immovable. -/
def article2998ImmovableRouteMet (notarialDeclarationEnMinuteRegistered : Bool) : Bool :=
  notarialDeclarationEnMinuteRegistered

/-- Assumes the proposed movable registration is of such an heir's or legatee's right. -/
def Article2998MovableSubject.registrationRouteMet (subject : Article2998MovableSubject)
    (noticePresented refersToWillIfApplicable : Bool) : Bool :=
  subject != .other && noticePresented && refersToWillIfApplicable

structure Article2999SuccessionDeclarationFacts where
  identifiesDeceasedAndLastDomiciliaryAddress : Bool
  statesDeathDateAndPlaceNationalityAndCivilStatus : Bool
  statesApplicableMatrimonialOrCivilUnionRegime : Bool
  specifiesLegalOrTestateSuccession : Bool
  specifiesRelevantHeirLegateeOrSpouseQualities : Bool
  statesDegreesOfRelationshipAndRenunciationsWhereApplicable : Bool
  describesPropertyPersonsAndTheirRights : Bool
  deriving Repr

def Article2999SuccessionDeclarationFacts.complies
    (facts : Article2999SuccessionDeclarationFacts) : Bool :=
  facts.identifiesDeceasedAndLastDomiciliaryAddress &&
    facts.statesDeathDateAndPlaceNationalityAndCivilStatus &&
    facts.statesApplicableMatrimonialOrCivilUnionRegime && facts.specifiesLegalOrTestateSuccession &&
    facts.specifiesRelevantHeirLegateeOrSpouseQualities &&
    facts.statesDegreesOfRelationshipAndRenunciationsWhereApplicable &&
    facts.describesPropertyPersonsAndTheirRights

inductive LandNoticeAccuracyCertification where
  | notaryOrAdvocateCertifiedAccuracy
  | notarialNoticeSignedByNotary
  | missing
  deriving Repr, DecidableEq

def LandNoticeAccuracyCertification.sufficient (certification : LandNoticeAccuracyCertification) :
    Bool :=
  certification != .missing

inductive Article2999_1LeaseNoticeSubject where
  | rightsUnderLease
  | assignmentOfLease
  | extinctionOfLeaseRights
  deriving Repr, DecidableEq

structure Article2999_1LeaseNoticeFacts where
  nonDwellingImmovableLease : Bool
  presentedToLandRegistrar : Bool
  refersToLeaseAndIdentifiesLessorAndLessee : Bool
  describesImmovableContainingLeasedPremises : Bool
  statesEffectiveDateAndExpiryIfAnyOrDeterminants : Bool
  statesRenewalRightsWhereApplicable : Bool
  deriving Repr

def Article2999_1LeaseNoticeFacts.complies (facts : Article2999_1LeaseNoticeFacts)
    (subject : Article2999_1LeaseNoticeSubject) (certification : LandNoticeAccuracyCertification) :
    Bool :=
  let dateAndRenewalRequirementsMet := match subject with
    | .rightsUnderLease => facts.statesEffectiveDateAndExpiryIfAnyOrDeterminants &&
      facts.statesRenewalRightsWhereApplicable
    | .assignmentOfLease | .extinctionOfLeaseRights => true
  facts.nonDwellingImmovableLease && facts.presentedToLandRegistrar &&
    facts.refersToLeaseAndIdentifiesLessorAndLessee && facts.describesImmovableContainingLeasedPremises &&
    certification.sufficient && dateAndRenewalRequirementsMet

structure Article2999_1_1FamilyJudgmentNoticeFacts where
  presentedToLandRegistrar : Bool
  identifiesRightAndDescribesImmovable : Bool
  includesPertinentExtractOfOperativePart : Bool
  includesPertinentAgreementOrDraftExtractIfReferredTo : Bool
  deriving Repr

def Article2999_1_1FamilyJudgmentNoticeFacts.complies (facts : Article2999_1_1FamilyJudgmentNoticeFacts)
    (certification : LandNoticeAccuracyCertification) : Bool :=
  facts.presentedToLandRegistrar && facts.identifiesRightAndDescribesImmovable &&
    facts.includesPertinentExtractOfOperativePart &&
    facts.includesPertinentAgreementOrDraftExtractIfReferredTo && certification.sufficient

/-- Successor alone may give the notice if it states conditions and terms of replacement were met. -/
def article2999_2ReplacementNoticeGivenByRequiredPersons (givenBySuccessor
    alsoGivenByReplacedRepresentative noticeStatesReplacementConditionsAndTermsMet : Bool) :
    Bool :=
  givenBySuccessor &&
    (alsoGivenByReplacedRepresentative || noticeStatesReplacementConditionsAndTermsMet)

end QuebecLaw.PublicationOfRights
