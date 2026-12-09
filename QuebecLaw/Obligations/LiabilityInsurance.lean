namespace QuebecLaw.Obligations

inductive InsurableCivilLiabilityBasis where
  | contractual
  | extracontractual
  deriving Repr, DecidableEq

/-- Both classified bases of civil liability fall within the subject matter of art. 2498. -/
def article2498CivilLiabilityMayBeInsured (_basis : InsurableCivilLiabilityBasis) : Bool := true

structure Article2499LiabilityPolicyParticulars where
  generalInsuranceParticularsPresent : Bool
  liabilityRelationBetweenPersonsAndPropertyStated : Bool
  liabilityRelationBetweenPersonsAndActsOrOmissionsStated : Bool
  coverageAmountsAndExclusionsStated : Bool
  compulsoryOrOptionalCharacterStated : Bool
  directAndIndirectBeneficiariesStated : Bool
  deriving Repr

def Article2499LiabilityPolicyParticulars.complies
    (facts : Article2499LiabilityPolicyParticulars) : Bool :=
  facts.generalInsuranceParticularsPresent && facts.liabilityRelationBetweenPersonsAndPropertyStated &&
    facts.liabilityRelationBetweenPersonsAndActsOrOmissionsStated &&
    facts.coverageAmountsAndExclusionsStated && facts.compulsoryOrOptionalCharacterStated &&
    facts.directAndIndirectBeneficiariesStated

/-- The default exclusivity applies absent an authorized departure under art. 2503. -/
def article2500ProceedsExclusivelyForInjuredThirdPersons (authorizedDepartureForExclusivity : Bool) :
    Bool :=
  !authorizedDepartureForExclusivity

inductive Article2501DirectActionTarget where
  | insured
  | insurer
  | both
  deriving Repr, DecidableEq

def article2501AvailableDirectActionTargets (injuredThirdPerson : Bool) :
    List Article2501DirectActionTarget :=
  if injuredThirdPerson then [.insured, .insurer, .both] else []

/-- The selection of a procedural target alone does not extinguish other recourses. -/
def article2501TargetSelectionWaivesOtherRecourses (_target : Article2501DirectActionTarget) :
    Bool :=
  false

inductive Article2502DefenceGround where
  | availableAgainstInsuredAtTimeOfLoss
  | pertainingToFactsAfterLoss
  | other
  deriving Repr, DecidableEq

structure Article2502GroundEffect where
  opposableToInjuredThirdPerson : Bool
  recursoryRouteAgainstInsured : Bool
  deriving Repr, DecidableEq

/-- The recursory route is not a finding that the insurer succeeds on the merits. -/
def Article2502DefenceGround.effect (ground : Article2502DefenceGround) :
    Article2502GroundEffect :=
  match ground with
  | .availableAgainstInsuredAtTimeOfLoss => ⟨true, false⟩
  | .pertainingToFactsAfterLoss => ⟨false, true⟩
  | .other => ⟨false, false⟩

inductive Article2503DerogableRule where
  | exclusiveProceeds
  | insurerAssumesDefence
  | supplementaryCostsExpensesAndInterest
  deriving Repr, DecidableEq

structure Article2503DepartureFacts (_rule : Article2503DerogableRule) where
  contractCategoryEligibleUnderRegulation : Bool
  insuredClassEligibleUnderRegulation : Bool
  departureForThisRuleAuthorizedAndStipulated : Bool
  applicableRegulatoryStandardsMet : Bool
  deriving Repr

/-- The facts concern the indicated rule and applicable regulation. -/
def Article2503DepartureFacts.authorized {rule : Article2503DerogableRule}
    (facts : Article2503DepartureFacts rule) : Bool :=
  facts.contractCategoryEligibleUnderRegulation && facts.insuredClassEligibleUnderRegulation &&
    facts.departureForThisRuleAuthorizedAndStipulated && facts.applicableRegulatoryStandardsMet

def article2503InsurerMustAssumeDefence (personEntitledToInsuranceBenefit
    actionBroughtAgainstPerson authorizedDepartureForDefence : Bool) : Bool :=
  personEntitledToInsuranceBenefit && actionBroughtAgainstPerson && !authorizedDepartureForDefence

/-- Applies to costs and expenses of actions against the insured and interest on the proceeds. -/
def article2503InsurerBearsSupplementaryCostsExpensesAndInterest
    (authorizedDepartureForSupplementaryCosts : Bool) : Bool :=
  !authorizedDepartureForSupplementaryCosts

theorem Article2503DepartureFacts.notAuthorizedWithoutEligibleClass
    {rule : Article2503DerogableRule} (facts : Article2503DepartureFacts rule)
    (ineligible : facts.insuredClassEligibleUnderRegulation = false) :
    facts.authorized = false := by
  simp [Article2503DepartureFacts.authorized, ineligible]

/-- This checks the bar in art. 2504, independently of other settlement requirements. -/
def article2504SettlementBarredAgainstInsurer (insurerConsented : Bool) : Bool :=
  !insurerConsented

end QuebecLaw.Obligations
