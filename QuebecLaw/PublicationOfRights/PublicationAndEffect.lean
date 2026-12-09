namespace QuebecLaw.PublicationOfRights

inductive PublicationMethod where
  | registerOfPersonalAndMovableRealRights (appropriateRegister : Bool)
  | landRegister (appropriateRegister : Bool)
  | otherMethod (expresslyPermittedByLaw : Bool)
  deriving Repr, DecidableEq

/-- Registration benefits the persons whose rights are published. -/
def article2934PublicationMethodPermitted : PublicationMethod → Bool
  | .registerOfPersonalAndMovableRealRights appropriate | .landRegister appropriate => appropriate
  | .otherMethod permitted => permitted

inductive Article2934_1RightMention where
  | ordinaryApplication (rightMentionedInApplication : Bool)
  | summaryApplication (rightMentionedInAccompanyingDocument : Bool)
  deriving Repr, DecidableEq

def Article2934_1RightMention.matchesRequiredDocument : Article2934_1RightMention → Bool
  | .ordinaryApplication mentioned | .summaryApplication mentioned => mentioned

def article2934_1LandRegistrationValidAsToRight
    (documentNatureSummarilyIndicated registrationRefersToApplication
      rightRequiresOrAdmissibleForPublication : Bool) (mention : Article2934_1RightMention) :
    Bool :=
  documentNatureSummarilyIndicated && registrationRefersToApplication &&
    rightRequiresOrAdmissibleForPublication && mention.matchesRequiredDocument

inductive PublicationRequesterCapacity where
  | minor
  | adultUnderTutorship
  | underProtectionMandate
  | other
  deriving Repr, DecidableEq

inductive PublicationRequestAccount where
  | ownBehalf
  | onBehalfOfAnother
  deriving Repr, DecidableEq

/-- Capacity and whose behalf the request is on do not restrict the ability
to request publication under this article. -/
def article2935PublicationRequestAllowed
    (_capacity : PublicationRequesterCapacity) (_account : PublicationRequestAccount) : Bool :=
  true

inductive PublicationRestrictionClause where
  | renunciation
  | restriction
  | relatedPenalClause
  deriving Repr, DecidableEq

def article2936ClauseWithoutEffect (rightRequiresOrAdmissibleForPublication : Bool)
    (_clause : PublicationRestrictionClause) : Bool :=
  rightRequiresOrAdmissibleForPublication

def article2937MayRequestRenewal (interestedPerson : Bool) : Bool :=
  interestedPerson

inductive PublicationStatus where
  | required
  | permitted
  | noGroundEstablished
  deriving Repr, DecidableEq

inductive ImmovableRightEvent where
  | acquisition
  | creation
  | recognition
  | modification
  | transmission
  | extinction
  deriving Repr, DecidableEq

inductive RenunciationMatter where
  | succession
  | legacy
  | communityOfProperty
  | partitionValueOfAcquests
  | partitionFamilyPatrimony
  | partitionParentalUnionPatrimony
  deriving Repr, DecidableEq

inductive Article2938PublicationEvent where
  | immovableRealRight (event : ImmovableRightEvent)
  | renunciation (matter : RenunciationMatter)
  | judgmentAnnullingRenunciation (matter : RenunciationMatter)
  | otherPersonalOrMovableRealRight (prescribedByLaw expresslyAuthorizedByLaw : Bool)
  | modificationOrExtinctionOfPublishedRight
  deriving Repr, DecidableEq

def article2938PublicationStatus : Article2938PublicationEvent → PublicationStatus
  | .immovableRealRight _ | .renunciation _ | .judgmentAnnullingRenunciation _ |
    .modificationOrExtinctionOfPublishedRight => .required
  | .otherPersonalOrMovableRealRight prescribed authorized =>
    if prescribed then .required else if authorized then .permitted else .noGroundEstablished

inductive Article2939ConnectedRight where
  | dispositionRestriction (purelyPersonal : Bool)
  | resolutionResiliationOrEventualExtinction
  | transferOrTransmissionOfSuchRight
  deriving Repr, DecidableEq

/-- The supplied status classifies the qualifying restriction or underlying right
as required or admissible for publication. -/
def article2939PublicationStatus (connectedRight : Article2939ConnectedRight)
    (applicableStatus : PublicationStatus) : PublicationStatus :=
  match connectedRight with
  | .dispositionRestriction true => .noGroundEstablished
  | .dispositionRestriction false | .resolutionResiliationOrEventualExtinction |
    .transferOrTransmissionOfSuchRight => applicableStatus

inductive Article2940TransferParties where
  | quebecAndCanada
  | quebecOrCanadaAndPublicInterestLegalPerson
  | other
  deriving Repr, DecidableEq

/-- The transfers may run in either direction. -/
def article2940MayPublishImmovableAuthorityTransfer
    (parties : Article2940TransferParties) : Bool :=
  parties != .other

def article2940FilingRequirementsMet
    (noticeFiled immovableDescribed extentStated termStated authorizingActStated : Bool) : Bool :=
  noticeFiled && immovableDescribed && extentStated && termStated && authorizingActStated

/-- General opposability and ranking consequences of a valid publication. -/
def article2941OpposabilityAndRankFromPublication (validlyPublished : Bool) : Bool :=
  validlyPublished

def article2941EffectConferredByPublication
    (validlyPublished lawMakesPublicationConstitutive : Bool) : Bool :=
  validlyPublished && lawMakesPublicationConstitutive

/-- Assumes a subsisting right and tests whether publication is a prerequisite
between the parties. -/
def article2941InterPartesPublicationConditionMet
    (rightPublished lawExpresslyRequiresPublicationForInterPartesEffects : Bool) : Bool :=
  rightPublished || !lawExpresslyRequiresPublicationForInterPartesEffects

/-- Renewal by compliant notice preserves opposability at the original rank. -/
def article2942RenewalPreservesOpposabilityAndRank (noticeCompliesWithRegulations : Bool) : Bool :=
  noticeCompliesWithRegulations

def article2943KnowledgePresumed
    (rightRegisteredInRegardToProperty personAcquiresOrPublishesRightInSameProperty : Bool) :
    Bool :=
  rightRegisteredInRegardToProperty && personAcquiresOrPublishesRightInSameProperty

inductive Article2943RegisterConsultation where
  | movableRegister (appropriateRegisterConsulted : Bool)
  | landRegister (appropriateRegisterAndApplicationConsulted : Bool)
  | landRegisterWithSummary
    (appropriateRegisterAndApplicationConsulted accompanyingDocumentConsulted : Bool)
  deriving Repr, DecidableEq

def Article2943RegisterConsultation.requiredConsultationComplete :
    Article2943RegisterConsultation → Bool
  | .movableRegister consulted | .landRegister consulted => consulted
  | .landRegisterWithSummary consulted accessoryConsulted => consulted && accessoryConsulted

/-- Consultation only removes this bar to invoking good faith; it does not
establish good faith or that the knowledge presumption has been rebutted. -/
def article2943GoodFaithRebuttalBarred
    (knowledgePresumed : Bool) (consultation : Article2943RegisterConsultation) : Bool :=
  knowledgePresumed && !consultation.requiredConsultationComplete

inductive Article2943_1PredecessorTitle where
  | acquiredWithoutTitle
  | originalTitleOfState
  | otherTitle (registered : Bool)
  deriving Repr, DecidableEq

/-- Applies to land-register entries for conventional real rights or agreements
concerning real rights. Other conditions for effect and precise timing are separate. -/
def article2943_1PredecessorTitleConditionMet : Article2943_1PredecessorTitle → Bool
  | .acquiredWithoutTitle | .originalTitleOfState => true
  | .otherTitle registered => registered

/-- Proper registration entails a simple presumption of existence against all persons. -/
def article2944ExistenceRebuttablyPresumed (rightRegisteredInRelevantRegister : Bool) : Bool :=
  rightRegisteredInRelevantRegister

end QuebecLaw.PublicationOfRights
