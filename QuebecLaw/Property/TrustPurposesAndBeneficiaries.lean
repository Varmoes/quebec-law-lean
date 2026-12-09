import QuebecLaw.Property.InalienabilityAndSubstitution
import QuebecLaw.Property.SubstitutionRightsAndOpening

namespace QuebecLaw.Property

inductive Article1266TrustKind where
  | personal
  | privateUtility
  | socialUtility
  deriving Repr, DecidableEq

inductive Article1266TrustNameBasis where
  | grantor
  | trustee
  | beneficiary
  | objectOfTrust
  deriving Repr, DecidableEq

def article1266TrustNamePermitted (kind : Article1266TrustKind) (basis : Article1266TrustNameBasis)
    (nameIndicatesThatItIsATrust : Bool) : Bool :=
  nameIndicatesThatItIsATrust &&
    (basis != .objectOfTrust || kind != .personal)

def article1267QualifiesAsPersonalTrust
    (constitutedGratuitously securesBenefitForDeterminateOrDeterminablePerson : Bool) : Bool :=
  constitutedGratuitously && securesBenefitForDeterminateOrDeterminablePerson

inductive Article1268PrivateTrustObject where
  | erectionMaintenanceOrPreservationOfCorporealProperty
  | useOfPropertyAppropriatedToSpecificUse
  deriving Repr, DecidableEq

def article1268QualifiesAsPrivateTrust (_object : Article1268PrivateTrustObject)
    (indirectPersonalBenefitMemoryOrOtherPrivatePurpose : Bool) : Bool :=
  indirectPersonalBenefitMemoryOrOtherPrivatePurpose

inductive Article1269OnerousTrustPurpose where
  | investmentProfit
  | retirement
  | benefitForQualifyingPersons
  | otherQualifyingPurpose
  deriving Repr, DecidableEq

def article1269QualifiesAsPrivateTrust (constitutedByOnerousTitle : Bool)
    (_purpose : Article1269OnerousTrustPurpose) : Bool :=
  constitutedByOnerousTitle

def article1270QualifiesAsSocialTrust
    (generalInterestPurpose profitEssential enterpriseOperationEssential : Bool) : Bool :=
  generalInterestPurpose && !profitEssential && !enterpriseOperationEssential

inductive Article1271SuccessiveBeneficiaryRank where
  | fruitsAndRevenues (rank : Nat)
  | capital
  deriving Repr, DecidableEq

/-- The initial fruits-and-revenues rank is numbered 1. The capital beneficiary
is separate from the two permissible fruits-and-revenues ranks. -/
def article1271RankEffectiveUnderPersonalSuccessiveTrust : Article1271SuccessiveBeneficiaryRank → Bool
  | .fruitsAndRevenues rank => decide (1 ≤ rank) && substitutionRankWithinLimit rank
  | .capital => true

def article1271SameRankFruitsAndRevenuesAccretion
    (coBeneficiaryDied shareStipulatedToPassToSurvivors : Bool) : Bool :=
  stipulatedAccretionBetweenCoinstitutesKeepsRank coBeneficiaryDied shareStipulatedToPassToSurvivors

/-- Both date inputs share an ordinal scale. The second is the legally computed
expiry of 100 years after constitution, even if a longer term is stipulated. -/
def article1272FirstRankOpeningDate (stipulatedOpeningDate centuryAfterConstitutionDate : Nat) :
    Nat :=
  min stipulatedOpeningDate centuryAfterConstitutionDate

/-- The condition special to a later opening does not displace the other
beneficiary qualifications. -/
def article1272SubsequentRankOpeningConditionMet
    (opensAfterCenturyFromConstitution qualifiedAtCentenaryOfConstitution : Bool) : Bool :=
  !opensAfterCenturyFromConstitution || qualifiedAtCentenaryOfConstitution

def article1272LegalPersonBeneficiaryEndDate
    (stipulatedEndDate centuryAfterBeneficiaryPeriodStart : Nat) : Nat :=
  min stipulatedEndDate centuryAfterBeneficiaryPeriodStart

def article1273MayBePerpetualUnderThisArticle (kind : Article1266TrustKind) : Bool :=
  kind != .personal

inductive Article1274TrusteeCandidate where
  | naturalPerson (hasFullExerciseOfCivilRights : Bool)
  | legalPerson (authorizedByLaw : Bool)
  deriving Repr, DecidableEq

def article1274EligibleAsTrustee : Article1274TrusteeCandidate → Bool
  | .naturalPerson fullExercise => fullExercise
  | .legalPerson authorized => authorized

def article1275JointActionRequirementMet
    (actingTrusteeIsSettlorOrBeneficiary actedJointlyWithTrusteeNeitherSettlorNorBeneficiary :
      Bool) : Bool :=
  !actingTrusteeIsSettlorOrBeneficiary || actedJointlyWithTrusteeNeitherSettlorNorBeneficiary

inductive Article1276SettlorArrangement where
  | appointOneOrSeveralTrustees
  | provideAppointmentMethod
  | provideReplacementMethod
  deriving Repr, DecidableEq

def article1276SettlorMayProvide (_arrangement : Article1276SettlorArrangement) : Bool :=
  true

def article1277CourtMayAppointTrustee
    (interestedPersonApplied courtDesignatedPersonsNotified settlorFailedToAppoint
      appointmentOrReplacementImpossible : Bool) : Bool :=
  interestedPersonApplied && courtDesignatedPersonsNotified &&
    (settlorFailedToAppoint || appointmentOrReplacementImpossible)

def article1277CourtMayAddTrustees (administrativeConditionsRequireAdditionalTrustees : Bool) :
    Bool :=
  administrativeConditionsRequireAdditionalTrustees

inductive Article1278TrusteeAuthority where
  | controlAndExclusiveAdministration
  | titlesDrawnInTrusteesName
  | exerciseRightsOfTrustPatrimony
  | properMeasuresToEnsureAppropriation
  | fullAdministrationOfPropertyOfOthers
  deriving Repr, DecidableEq

/-- Title in the trustee's name is distinct from a real right in the patrimony. -/
def article1278AuthorityRecognized (_authority : Article1278TrusteeAuthority) : Bool :=
  true

/-- Eligibility in a gratuitous trust is assessed at opening, with preservation
for a claimant who avails themself of the right when a co-beneficiary of
the same rank is qualified. -/
def article1279GratuitousTrustBeneficiaryEligible
    (qualifiedToReceiveByGiftOrWillAtOpening sameRankAsOtherBeneficiary
      otherBeneficiaryQualifiedAtOpening claimantAvailsThemselfOfRight : Bool) : Bool :=
  article1242QualifiesOrProtected qualifiedToReceiveByGiftOrWillAtOpening
    sameRankAsOtherBeneficiary otherBeneficiaryQualifiedAtOpening claimantAvailsThemselfOfRight

def article1280MayReceive (beneficiaryMeetsConstitutingActConditions : Bool) : Bool :=
  beneficiaryMeetsConstitutingActConditions

inductive Article1281SettlorReservation where
  | fruitsAndRevenues
  | capital (capitalReservationApplicable : Bool)
  | participationInBenefits
  deriving Repr, DecidableEq

/-- Gratuitous constitution does not bar the listed reservations. -/
def article1281ReservationPermitted : Article1281SettlorReservation → Bool
  | .fruitsAndRevenues | .participationInBenefits => true
  | .capital applicable => applicable

inductive Article1282PowerHolder where
  | settlor
  | trustee
  | thirdPerson
  deriving Repr, DecidableEq

inductive Article1282PowerAction where
  | appointBeneficiaries
  | determineShares
  deriving Repr, DecidableEq

def article1282PowerAvailable (kind : Article1266TrustKind) (holder : Article1282PowerHolder)
    (action : Article1282PowerAction)
    (powerReservedOrConferred constitutingActClearlyDeterminesClass : Bool) : Bool :=
  let presumed := kind == .socialUtility && holder == .trustee
  let appointmentClassRequired :=
    kind != .socialUtility && holder != .settlor && action == .appointBeneficiaries
  (powerReservedOrConferred || presumed) &&
    (!appointmentClassRequired || constitutingActClearlyDeterminesClass)

inductive Article1283PowerExercise where
  | initialDecision
  | changeOrRevoke (forTrustNeeds : Bool)
  deriving Repr, DecidableEq

def article1283ExercisePermitted (hasPower exercisedForOwnBenefit : Bool)
    (exercise : Article1283PowerExercise) : Bool :=
  hasPower && !exercisedForOwnBenefit &&
    match exercise with
    | .initialDecision => true
    | .changeOrRevoke forTrustNeeds => forTrustNeeds

inductive Article1284BeneficiaryDemand where
  | grantedBenefit
  | fruitsAndRevenues
  | capital
  | fruitsRevenuesAndCapital
  deriving Repr, DecidableEq

def article1284MayDemand (trustInEffect demandConformsToConstitutingAct : Bool)
    (_demand : Article1284BeneficiaryDemand) : Bool :=
  trustInEffect && demandConformsToConstitutingAct

end QuebecLaw.Property
