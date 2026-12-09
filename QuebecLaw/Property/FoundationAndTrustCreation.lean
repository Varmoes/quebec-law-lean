import QuebecLaw.Property.Classification

namespace QuebecLaw.Property

def article1256FoundationRequirementsMet
    (irrevocableAppropriation lastingSocialPurpose profitEssential enterpriseEssential : Bool) :
    Bool :=
  irrevocableAppropriation && lastingSocialPurpose && !profitEssential && !enterpriseEssential

/-- Article 1257. The patrimony determines which set of rules applies. -/
inductive FoundationPatrimony where
  | autonomousUnderSocialTrustRules
  | legalPersonUnderRulesOfItsKind
  deriving DecidableEq, Repr

inductive TrustFoundationAct where
  | gift
  | will
  deriving DecidableEq, Repr

def article1258FoundationEstablished (act : Option TrustFoundationAct)
    (requirementsOfActMet : Bool) : Bool :=
  act.isSome && requirementsOfActMet

/-- A contrary stipulation displaces these default requirements. -/
def article1259DefaultPreservationRequirementsMet
    (contraryStipulation assetsPreserved purposeFulfilled solelyRevenueDistributed
      useDoesNotAppreciablyAlterPatrimony : Bool) : Bool :=
  contraryStipulation ||
    (assetsPreserved && purposeFulfilled &&
      (solelyRevenueDistributed || useDoesNotAppreciablyAlterPatrimony))

def article1260TrustRequirementsMet
    (settlorTransfersToNewPatrimony specificPurpose trusteeAcceptsHoldingAndAdministration :
      Bool) : Bool :=
  settlorTransfersToNewPatrimony && specificPurpose && trusteeAcceptsHoldingAndAdministration

structure TrustPatrimonyStatus where
  autonomous : Bool
  distinctFromParties : Bool
  settlorHasRealRight : Bool
  trusteeHasRealRight : Bool
  beneficiaryHasRealRight : Bool
  deriving DecidableEq, Repr

def article1261TrustPatrimonyStatus : TrustPatrimonyStatus :=
  ⟨true, true, false, false, false⟩

inductive TrustCreationRoute where
  | onerousContract
  | gratuitousContract
  | will
  | law (caseProvided : Bool)
  | judgment (authorizedByLaw : Bool)
  deriving DecidableEq, Repr

def article1262CreationRouteAllowed : TrustCreationRoute → Bool
  | .onerousContract | .gratuitousContract | .will => true
  | .law allowed | .judgment allowed => allowed

/-- Evaluate the publication requirement for each asset transferred into an onerous security trust. -/
def article1263SecurityTrustOpposable
    (asset : PropertyKind) (publishedInMovableRightsRegister publishedInLandRegister : Bool) :
    Bool :=
  match asset with
  | .movable => publishedInMovableRightsRegister
  | .immovable => publishedInLandRegister

def article1263HypothecaryExerciseRulesApply (onerousSecurityTrust settlorDefault : Bool) :
    Bool :=
  onerousSecurityTrust && settlorDefault

inductive TrustEffectStart where
  | trusteeAcceptance
  | dayOfDeath
  deriving DecidableEq, Repr

def article1264TrustEffectStart (testamentary atLeastOneTrusteeAccepted : Bool) :
    Option TrustEffectStart :=
  if atLeastOneTrusteeAccepted then
    some (if testamentary then .dayOfDeath else .trusteeAcceptance)
  else none

structure TrustAcceptanceEffects where
  divestsSettlor : Bool
  trusteeMustEnsureAppropriation : Bool
  trusteeMustAdminister : Bool
  beneficiaryRightIsCertain : Bool
  deriving DecidableEq, Repr

def article1265AcceptanceEffects (trusteeAccepted : Bool) : TrustAcceptanceEffects :=
  ⟨trusteeAccepted, trusteeAccepted, trusteeAccepted, trusteeAccepted⟩

end QuebecLaw.Property
