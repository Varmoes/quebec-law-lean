import QuebecLaw.PublicationOfRights.RegistryOrganization

namespace QuebecLaw.PublicationOfRights

/-- A cancellation entry targets an earlier registration in the appropriate register. -/
def article3057CancellationEntryRegister (targetRegister : Article2969Registry) :
    Article2969Registry :=
  match targetRegister with
  | .landRegister => .registerOfMentions
  | otherRegister => otherRegister

inductive Article3057_1CancellationRoute where
  | voluntary
  | judicial
  | legal
  deriving Repr, DecidableEq

def article3057_1VoluntaryOrJudicialRoute (voluntaryCancellationAvailable : Bool) :
    Article3057_1CancellationRoute :=
  if voluntaryCancellationAvailable then .voluntary else .judicial

/-- A special statutory procedure is outside this ordinary-application check. -/
def article3057_1OrdinaryApplicationComplies (meetsApplicableRegistryRules
    cancelsLandRegistration submittedAsSummary lawAllowsLandCancellationSummary : Bool) :
    Bool :=
  meetsApplicableRegistryRules &&
    (!cancelsLandRegistration || !submittedAsSummary || lawAllowsLandCancellationSummary)

def article3057_2LandRegisterNotationRequired (cancellationEnteredInRegisterOfMentions
    notationWouldBeInIndexOfNames : Bool) : Bool :=
  cancellationEnteredInRegisterOfMentions && !notationWouldBeInIndexOfNames

/-- Midnight is the beginning of the day following the fixed expiry date. -/
def article3058RegistrationExpiredByLaw (lawOrRegistrationApplicationFixedExpiry
    reachedMidnightBeginningDayFollowingExpiry renewedBeforeThatTime : Bool) : Bool :=
  lawOrRegistrationApplicationFixedExpiry && reachedMidnightBeginningDayFollowingExpiry &&
    !renewedBeforeThatTime

def article3059VoluntaryCancellation (holderOrBeneficiaryConsented : Bool) : Bool :=
  holderOrBeneficiaryConsented

inductive Article3059LandCancellationGround where
  | hypothecRestrictionOrOtherFixedTermRightExpired
  | hypothecExtinguishedByStatutoryLapse
  | other
  deriving Repr, DecidableEq

def article3059LandCancellationOnApplication (ground : Article3059LandCancellationGround)
    (interestedPersonApplied : Bool) : Bool :=
  interestedPersonApplied && decide (ground ≠ .other)

inductive Article3059MovableCancellationGround where
  | hypothecRestrictionOrOtherRightExpiredAccordingToRegister
  | registeredAddressNoLongerEffective
  | other
  deriving Repr, DecidableEq

def Article3059MovableCancellationGround.registrarMayCancelOnOwnInitiative
    (ground : Article3059MovableCancellationGround) : Bool :=
  decide (ground ≠ .other)

def article3059MovableCancellationFormComplies (givesReasons dated : Bool) : Bool :=
  givesReasons && dated

structure Article3061ConstructionCancellationFacts where
  interestedPersonApplied : Bool
  sixMonthsElapsedFromLaterOfRegistrationAndWorkCompletion : Bool
  actionBroughtAndPublishedWithinPeriod : Bool
  priorNoticeOfHypothecaryExercisePublishedWithinPeriod : Bool
  applicationStatesReasons : Bool
  provesServiceOnCreditorsAtLeastTenDaysBeforePresentation : Bool
  deriving Repr

/-- The default route assumes neither alternative preservation step was completed in time. -/
def Article3061ConstructionCancellationFacts.mayCancel (facts : Article3061ConstructionCancellationFacts) :
    Bool :=
  facts.interestedPersonApplied && facts.sixMonthsElapsedFromLaterOfRegistrationAndWorkCompletion &&
    !facts.actionBroughtAndPublishedWithinPeriod &&
    !facts.priorNoticeOfHypothecaryExercisePublishedWithinPeriod && facts.applicationStatesReasons &&
    facts.provesServiceOnCreditorsAtLeastTenDaysBeforePresentation

def article3061SyndicateHypothecMayCancel (interestedPersonApplied
    threeYearsElapsedSinceRegistration actionPreviouslyBroughtAndPublished : Bool) : Bool :=
  interestedPersonApplied && threeYearsElapsedSinceRegistration &&
    !actionPreviouslyBroughtAndPublished

inductive Article3061CancellationAfterActionEvidence where
  | registeredJudgmentDismissingAction
  | registeredJudgmentOrderingCancellation
  | filedCourtClerkCertificateOfDiscontinuance
  | other
  deriving Repr, DecidableEq

def article3061MayCancelAfterPublishedAction (actionBroughtAndPublished : Bool)
    (evidence : Article3061CancellationAfterActionEvidence) : Bool :=
  actionBroughtAndPublished && decide (evidence ≠ .other)

inductive Article3062FamilyResidenceGround where
  | spousesConsentedToCancellation
  | spouseDiedAndSuccessionLiquidated
  | separationFromBedAndBoard
  | divorce
  | parentalUnionCeased (daysElapsed : Nat)
  | civilUnionDissolved
  | marriageOrCivilUnionAnnulled
  | immovableAlienated (spousesConsented courtAuthorized : Bool)
  | other
  deriving Repr, DecidableEq

def Article3062FamilyResidenceGround.qualifies (ground : Article3062FamilyResidenceGround) :
    Bool :=
  match ground with
  | .parentalUnionCeased days => decide (120 < days)
  | .immovableAlienated spousesConsented courtAuthorized => spousesConsented || courtAuthorized
  | .other => false
  | _ => true

inductive Article3062JudgmentNoticeCertification where
  | accuracyCertifiedByNotaryOrAdvocate
  | notarialNoticeSignedByNotary
  | absent
  deriving Repr, DecidableEq

inductive Article3062SupportingDocument where
  | judgmentNotice (pertinentOperativeExtractReproduced : Bool)
      (certification : Article3062JudgmentNoticeCertification)
  | deathAndLiquidation (deathCertificateIncluded liquidationDeclarationCertified : Bool)
  | priorNoticeOfIntendedCancellation (servedOnOtherSpouseWithProof : Bool)
  | copyOrExtractOfNotarialActAttestingEndOfParentalUnion
  | extractOfJointNotarialCivilUnionDissolutionDeclaration
  | none
  deriving Repr, DecidableEq

def Article3062SupportingDocument.formComplete (document : Article3062SupportingDocument) :
    Bool :=
  match document with
  | .judgmentNotice extract certificate => extract && decide (certificate ≠ .absent)
  | .deathAndLiquidation certificate certifiedDeclaration => certificate && certifiedDeclaration
  | .priorNoticeOfIntendedCancellation proof => proof
  | .copyOrExtractOfNotarialActAttestingEndOfParentalUnion
  | .extractOfJointNotarialCivilUnionDissolutionDeclaration => true
  | .none => false

/-- The applicable document route must be assessed for the particular ground and application. -/
def article3062FamilyResidenceCancellationSupported
    (interestedPersonApplied supportingDocumentAppropriateForApplication : Bool)
    (ground : Article3062FamilyResidenceGround) (document : Article3062SupportingDocument) :
    Bool :=
  interestedPersonApplied && ground.qualifies &&
    (decide (ground = .spousesConsentedToCancellation) ||
      (supportingDocumentAppropriateForApplication && document.formComplete))

inductive Article3063JudicialCancellationGround where
  | registrationWithoutRightOrIrregular
  | nullOrFormallyIrregularTitle
  | registeredRightAnnulledResolvedResiliatedOrExtinguished
  | familyResidenceDeclarationPropertyCeasedToServeThatPurpose
  | other
  deriving Repr, DecidableEq

inductive Article3063JudicialCancellationEffect where
  | courtMayOrderCancellation
  | courtShallOrderCancellation
  | noGroundEstablishedUnderArticle3063
  deriving Repr, DecidableEq

def Article3063JudicialCancellationGround.effect (ground : Article3063JudicialCancellationGround) :
    Article3063JudicialCancellationEffect :=
  match ground with
  | .familyResidenceDeclarationPropertyCeasedToServeThatPurpose => .courtShallOrderCancellation
  | .registrationWithoutRightOrIrregular | .nullOrFormallyIrregularTitle
  | .registeredRightAnnulledResolvedResiliatedOrExtinguished => .courtMayOrderCancellation
  | .other => .noGroundEstablishedUnderArticle3063

def article3063LandRegisterCancellationSummaryAvailable
    (landRegistration qualifyingCancellationJudgmentUnderArticle3063 : Bool) : Bool :=
  landRegistration && qualifyingCancellationJudgmentUnderArticle3063

inductive Article3065Acquittance where
  | total
  | partialAcquittance (amount : Nat)
  deriving Repr, DecidableEq

inductive Article3065ConsentEffect where
  | consentToCancellation
  | consentToEquivalentReduction (amount : Nat)
  deriving Repr, DecidableEq

def Article3065Acquittance.consentEffect (acquittance : Article3065Acquittance) :
    Article3065ConsentEffect :=
  match acquittance with
  | .total => .consentToCancellation
  | .partialAcquittance amount => .consentToEquivalentReduction amount

def article3065CreditorMustRegisterAcquittance (received registrationFee sendingCosts : Nat) :
    Bool :=
  decide (registrationFee + sendingCosts ≤ received)

/-- The permitted demand cannot be enlarged by agreement. -/
def article3065DemandWithinCosts (demanded registrationFee sendingCosts : Nat) : Bool :=
  decide (demanded ≤ registrationFee + sendingCosts)

end QuebecLaw.PublicationOfRights
