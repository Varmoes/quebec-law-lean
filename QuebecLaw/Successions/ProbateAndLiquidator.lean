namespace QuebecLaw.Successions

inductive WillSubjectToProbate where
  | holograph
  | witnessed

def article772ProbateRequirements (_willForm : WillSubjectToProbate)
    (interestedApplicant civilProcedureFollowed knownHeirsAndSuccessorsSummoned
      courtGrantedExemption : Bool) : Bool :=
  interestedApplicant && civilProcedureFollowed &&
    (knownHeirsAndSuccessorsSummoned || courtGrantedExemption)

def article773ContestationBarredByAcknowledgement (acknowledgedWill : Bool) : Bool :=
  acknowledgedWill

def article773AcknowledgingPersonMayApplyForProbate (acknowledgedWill : Bool) : Bool :=
  acknowledgedWill

def article773ProponentBearsBurdenToProveOriginAndRegularity
    (probatedWillContested : Bool) : Bool :=
  probatedWillContested

def article774ProbateProductionRequirement (willProduced : Bool) : Bool :=
  willProduced

def article774ReconstitutionRequirements
    (heirsSummoned otherSuccessorsSummoned particularLegateesSummoned
      contentsProvedConclusivelyAndUnequivocally originProvedConclusivelyAndUnequivocally
      regularityProvedConclusivelyAndUnequivocally : Bool) : Bool :=
  heirsSummoned && otherSuccessorsSummoned && particularLegateesSummoned &&
    contentsProvedConclusivelyAndUnequivocally && originProvedConclusivelyAndUnequivocally &&
    regularityProvedConclusivelyAndUnequivocally

inductive WillUnavailability where
  | lost
  | destroyed
  | heldByThirdPerson

def article775TestimonyMayBeAdmitted (_reason : WillUnavailability)
    (willCannotBeProduced proponentColluded : Bool) : Bool :=
  willCannotBeProduced && !proponentColluded

structure SuccessionLiquidationDuties where
  identifiedAndCalledSuccessors : Bool
  determinedSuccessionContents : Bool
  recoveredClaims : Bool
  paidDeceasedDebts : Bool
  paidSuccessionCharges : Bool
  paidDebtsOfSupport : Bool
  paidParticularLegacies : Bool
  renderedAccount : Bool
  deliveredProperty : Bool

def article776LiquidationDutiesSatisfied (duties : SuccessionLiquidationDuties) : Bool :=
  duties.identifiedAndCalledSuccessors && duties.determinedSuccessionContents &&
    duties.recoveredClaims && duties.paidDeceasedDebts && duties.paidSuccessionCharges &&
    duties.paidDebtsOfSupport && duties.paidParticularLegacies &&
    duties.renderedAccount && duties.deliveredProperty

def article777LiquidatorExercisesSeisin
    (isLiquidator successionOpened withinTimeNecessaryForLiquidation : Bool) : Bool :=
  isLiquidator && successionOpened && withinTimeNecessaryForLiquidation

inductive SuccessionPropertyDefendant where
  | heir
  | particularLegatee

def article777LiquidatorMayClaimProperty (_target : SuccessionPropertyDefendant)
    (liquidatorExercisesSeisin : Bool) : Bool :=
  liquidatorExercisesSeisin

structure LiquidatorPublicationFacts where
  publishedInPersonalAndMovableRealRightsRegister : Bool
  landRegisterApplicable : Bool
  publishedInLandRegister : Bool
  noticeRefersToDesignationOrReplacementInstrument : Bool
  noticeIdentifiesDeceasedAndLiquidator : Bool
  immovableDescriptionRequired : Bool
  noticeDescribesImmovables : Bool

def article777PublicationRequirements (facts : LiquidatorPublicationFacts) : Bool :=
  facts.publishedInPersonalAndMovableRealRightsRegister &&
    (!facts.landRegisterApplicable || facts.publishedInLandRegister) &&
    facts.noticeRefersToDesignationOrReplacementInstrument &&
    facts.noticeIdentifiesDeceasedAndLiquidator &&
    (!facts.immovableDescriptionRequired || facts.noticeDescribesImmovables)

inductive TestamentaryLiquidationDirection where
  | modifySeisin
  | modifyPowers
  | modifyObligations
  | provideForLiquidation
  | provideForWillExecution

def article778DirectionDeemedUnwritten
    (restrictsLiquidatorPowersOrObligations preventsNecessaryAct exemptsInventory : Bool) : Bool :=
  restrictsLiquidatorPowersOrObligations && (preventsNecessaryAct || exemptsInventory)

def article778DirectionWithinAuthority (_direction : TestamentaryLiquidationDirection)
    (directionDeemedUnwritten : Bool) : Bool :=
  !directionDeemedUnwritten

def article779SimplifiedLiquidationAvailable (manifestlySolvent heirsMutuallyAgree : Bool) :
    Bool :=
  manifestlySolvent && heirsMutuallyAgree

def article779HeirsPersonallyLiableBeyondValueReceived
    (heirsElectedSimplificationUnderArticle779 : Bool) : Bool :=
  heirsElectedSimplificationUnderArticle779

inductive SuccessionSeparationCreditor where
  | successionCreditor
  | heirCreditor
  | particularLegateeCreditor

def article780PersistsSeparateAgainst (_creditor : SuccessionSeparationCreditor)
    (successionLiquidated : Bool) : Bool :=
  !successionLiquidated

inductive SuccessionPropertyPreferredPayee where
  | successionCreditor
  | particularLegatee

def article781PreferredOverHeirCreditor (_payee : SuccessionPropertyPreferredPayee) : Bool :=
  true

def article782HeirPropertyAvailableForSuccessionDebts
    (heirLiableBeyondValueReceived estatePropertyInsufficient : Bool) : Bool :=
  heirLiableBeyondValueReceived && estatePropertyInsufficient

inductive HeirCreditorClaimTiming where
  | beforeOpening
  | afterOpening

inductive HeirCreditorRankAgainstUnpaidSuccessionCreditor where
  | priority
  | concurrent
  deriving DecidableEq

/-- Applies when heir property is available under article 782. -/
def article782HeirCreditorRank :
    HeirCreditorClaimTiming → HeirCreditorRankAgainstUnpaidSuccessionCreditor
  | .beforeOpening => .priority
  | .afterOpening => .concurrent

inductive LiquidatorCandidate where
  | naturalPerson (fullyCapableOfExercisingCivilRights : Bool)
  | legalPerson (authorizedToAdministerPropertyOfOthers : Bool)

def article783LiquidatorEligible : LiquidatorCandidate → Bool
  | .naturalPerson capable => capable
  | .legalPerson authorized => authorized

/-- Sole heirship is necessary for the article 784 exception. Eligibility and
the representative rule are governed by articles 783 and 785.1. -/
def article784FreeToDeclineOffice (isSoleHeir : Bool) : Bool :=
  !isSoleHeir

def article785OfficeDevolvesToHeirs (contraryTestamentaryProvision : Bool) : Bool :=
  !contraryTestamentaryProvision

def article785HeirsMayDesignateAndProvideReplacement
    (officeDefaultApplies : Bool) (heirsInFavour totalHeirs : Nat) : Bool :=
  officeDefaultApplies && decide (heirsInFavour ≤ totalHeirs ∧ totalHeirs < 2 * heirsInFavour)

inductive RepresentedHeirArt785_1 where
  | minor
  | adultUnderTutorship
  | adultUnderProtectionMandate

inductive RepresentedHeirConfigurationArt785_1 where
  | representedHeirAlone
  | representedHeirAndRepresentativeOnly

def article785_1RepresentativeDesignates
    (_heir : RepresentedHeirArt785_1) (_heirConfiguration : RepresentedHeirConfigurationArt785_1)
    (contraryTestamentaryProvision : Bool) : Bool :=
  !contraryTestamentaryProvision

def article785_1DesignationRequirements
    (representativeDesignationRuleApplies designeeIsRepresentative : Bool) : Bool :=
  representativeDesignationRuleApplies && !designeeIsRepresentative

def article785_1RepresentativeMayProvideReplacement
    (representativeDesignationRuleApplies : Bool) : Bool :=
  representativeDesignationRuleApplies

end QuebecLaw.Successions
