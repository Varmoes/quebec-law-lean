namespace QuebecLaw.CivilProcedure.HagueService

def article17ExtrajudicialTransmissionAvailable (documentFromAuthorityOrJudicialOfficer
    originatingAndDestinationStatesContracting conventionMethodsAndConditionsMet : Bool) :
    Bool :=
  documentFromAuthorityOrJudicialOfficer && originatingAndDestinationStatesContracting &&
    conventionMethodsAndConditionsMet

def article18OtherAuthorityDesignationAvailable (contractingState competenceDetermined : Bool) :
    Bool :=
  contractingState && competenceDetermined

def article18DirectCentralAuthorityRequestAvailable (requestUnderConvention : Bool) : Bool :=
  requestUnderConvention

def article18MultipleCentralAuthoritiesAvailable (contractingFederalState : Bool) : Bool :=
  contractingFederalState

def article19InternalTransmissionMethodPreserved (contractingReceivingState
    incomingDocumentForServiceInItsTerritory domesticLawPermitsOtherMethod : Bool) : Bool :=
  contractingReceivingState && incomingDocumentForServiceInItsTerritory &&
    domesticLawPermitsOtherMethod

inductive Article20WaiverSubject where
  | duplicateCopiesArticle3Paragraph2
  | languageArticle5Paragraph3AndArticle7
  | article5Paragraph4
  | article12Paragraph2
  | other
  deriving Repr, DecidableEq

def article20InterStateWaiverAvailable (numberOfAgreeingContractingStates : Nat)
    (subject : Article20WaiverSubject) : Bool :=
  decide (2 ≤ numberOfAgreeingContractingStates) && subject != .other

inductive Article21NotificationSubject where
  | article2And18Authorities
  | article6CertificateAuthority
  | article9ConsularRecipientAuthority
  | article8And10Opposition
  | article15Paragraph2And16Paragraph3Declarations
  | modificationOfListedDesignationOppositionOrDeclaration
  deriving Repr, DecidableEq

def article21MustNotifyDutchForeignMinistry (contractingState : Bool)
    (subject : Article21NotificationSubject) (subjectExistsWhereApplicable : Bool) : Bool :=
  contractingState &&
    match subject with
    | .article2And18Authorities | .article6CertificateAuthority | .article9ConsularRecipientAuthority =>
        true
    | _ => subjectExistsWhereApplicable

def article21NotificationTimingAvailable (atRatificationOrAccessionDepositOrLater : Bool) : Bool :=
  atRatificationOrAccessionDepositOrLater

inductive EarlierCivilProcedureConvention where
  | hague1905
  | hague1954
  deriving Repr, DecidableEq

def article22EarlierArticleReplaced (_earlierConvention : EarlierCivilProcedureConvention)
    (bothStatesPartiesToCurrentAndSpecifiedEarlierConvention : Bool)
    (earlierArticle : Nat) : Bool :=
  bothStatesPartiesToCurrentAndSpecifiedEarlierConvention &&
    decide (1 ≤ earlierArticle ∧ earlierArticle ≤ 7)

def article23PreservedEarlierArticle : EarlierCivilProcedureConvention → Nat
  | .hague1905 => 23
  | .hague1954 => 24

def article23EarlierRulePreserved (earlierConvention : EarlierCivilProcedureConvention)
    (earlierArticle : Nat) (otherwiseApplicable identicalCommunicationMethodsUsed : Bool) : Bool :=
  earlierArticle == article23PreservedEarlierArticle earlierConvention &&
    otherwiseApplicable && identicalCommunicationMethodsUsed

def article24SupplementaryAgreementApplies (agreementSupplementaryToEarlierConventionBetweenParties
    partiesAgreedOtherwise : Bool) : Bool :=
  agreementSupplementaryToEarlierConventionBetweenParties && !partiesAgreedOtherwise

def article25OtherConventionPreserved (contractingStatesAreOrBecomeParties
    containsProvisionsOnMattersGoverned displacedByArticles22Or24 : Bool) : Bool :=
  contractingStatesAreOrBecomeParties && containsProvisionsOnMattersGoverned &&
    !displacedByArticles22Or24

def article26StateMaySign (representedAtTenthSession : Bool) : Bool :=
  representedAtTenthSession

def article26RatificationDepositCompliant (ratified instrumentDepositedWithDutchForeignMinistry :
    Bool) : Bool :=
  ratified && instrumentDepositedWithDutchForeignMinistry

inductive Article27RatificationTrigger where
  | thirdRatificationDeposit
  | laterSignatoryRatificationDeposit
  deriving Repr, DecidableEq

def article27EffectiveDay (_trigger : Article27RatificationTrigger) (depositDay : Nat) : Nat :=
  depositDay + 60

def article28AccessionAvailable (stateNotRepresentedAtTenthSession conventionInForceUnderArticle27
    instrumentDepositedWithDutchForeignMinistry : Bool) : Bool :=
  stateNotRepresentedAtTenthSession && conventionInForceUnderArticle27 &&
    instrumentDepositedWithDutchForeignMinistry

def article28ObjectionBlocksAccession (objectingStateRatifiedBeforeAccessionDeposit
    objectionNotifiedToDutchForeignMinistryWithinSixMonthsAfterMinistryNotification : Bool) : Bool :=
  objectingStateRatifiedBeforeAccessionDeposit &&
    objectionNotifiedToDutchForeignMinistryWithinSixMonthsAfterMinistryNotification

/-- The calendar date supplied is the first day of the month after expiration
of the last legally applicable objection period. -/
def article28AccessionEffectiveDate (accessionConditionsMet timelyQualifyingObjection : Bool)
    (firstDayOfMonthAfterLastPeriodExpires : Date) : Option Date :=
  if accessionConditionsMet && !timelyQualifyingObjection then some firstDayOfMonthAfterLastPeriodExpires
  else none

inductive Article29InitialDeclarationStage where
  | signature
  | ratification
  | accession
  deriving Repr, DecidableEq

def article29InitialExtensionEffectiveDate (_stage : Article29InitialDeclarationStage)
    (oneOrMoreTerritoriesUnderStatesInternationalResponsibility : Bool)
    (statesEntryIntoForce : Date) : Option Date :=
  if oneOrMoreTerritoriesUnderStatesInternationalResponsibility then some statesEntryIntoForce
  else none

def article29LaterExtensionEffectiveDay (notificationDayToDutchForeignMinistry : Nat) : Nat :=
  notificationDayToDutchForeignMinistry + 60

def article30CycleLengthYears : Nat :=
  5

def article30CycleAnchor (article27InitialEntryIntoForce : Date) : Date :=
  article27InitialEntryIntoForce

def article30DenunciationQualifies (notifiedToDutchForeignMinistry atLeastSixMonthsBeforeCycleEnd :
    Bool) : Bool :=
  notifiedToDutchForeignMinistry && atLeastSixMonthsBeforeCycleEnd

def article30TacitRenewal (effectiveDenunciationApplies : Bool) : Bool :=
  !effectiveDenunciationApplies

def article30DenunciationAffects (effectiveDenunciation issuedByStateInQuestion
    territoryWithinScope : Bool) : Bool :=
  effectiveDenunciation && issuedByStateInQuestion && territoryWithinScope

inductive Article31NoticeSubject where
  | article26SignaturesAndRatifications
  | article27InitialEntryIntoForceDate
  | article28AccessionsAndEffectiveDates
  | article29ExtensionsAndEffectiveDates
  | article21DesignationsOppositionsAndDeclarations
  | article30Denunciations
  deriving Repr, DecidableEq

def article31DutchForeignMinistryMustNotify (_subject : Article31NoticeSubject)
    (stateRepresentedAtTenthSession stateAccededUnderArticle28 : Bool) : Bool :=
  stateRepresentedAtTenthSession || stateAccededUnderArticle28

/-- The final authentic-text clause identifies both languages as authoritative. -/
inductive FinalClauseAuthenticLanguage where
  | english
  | french
  deriving Repr, DecidableEq

def finalClauseAuthenticLanguages : List FinalClauseAuthenticLanguage :=
  [.english, .french]

def finalClauseDepositAndTransmissionCompliant (singleOriginalDepositedInDutchGovernmentArchives
    certifiedCopiesSentDiplomaticallyToTenthSessionStates : Bool) : Bool :=
  singleOriginalDepositedInDutchGovernmentArchives &&
    certifiedCopiesSentDiplomaticallyToTenthSessionStates

end QuebecLaw.CivilProcedure.HagueService
