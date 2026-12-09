namespace QuebecLaw.CharterRights

def section36FreeInterpreterRight (accused deaf understandsHearingLanguage : Bool) : Bool :=
  accused && (deaf || !understandsHearingLanguage)

def section37ConvictionProhibited
    (actOrOmissionViolatedLawWhenCommitted : Bool) : Bool :=
  !actOrOmissionViolatedLawWhenCommitted

def section37_1RetrialProhibited (sameOffence acquitted finallyConvicted : Bool) : Bool :=
  sameOffence && (acquitted || finallyConvicted)

/-- The alternatives and their relative severity are supplied under applicable law. -/
def section37_2LesserPunishment {Penalty : Type} (punishmentVaried : Bool)
    (first second : Penalty) (relativeSeverity : Ordering) : Option Penalty :=
  if punishmentVaried then
    some (if relativeSeverity == .gt then second else first)
  else
    none

inductive TestimonyProsecution where
  | perjury
  | contradictoryTestimony
  | other
  deriving DecidableEq

def section38IncriminatingUseProhibited
    (testifiedBeforeTribunal wouldIncriminateWitness : Bool)
    (prosecution : TestimonyProsecution) : Bool :=
  testifiedBeforeTribunal && wouldIncriminateWitness && decide (prosecution = .other)

def section39ChildCareRight (child parentOrSubstitute withinCapacity : Bool) : Bool :=
  child && parentOrSubstitute && withinCapacity

def section39_1OriginsRight (withinScopeProvidedByLaw : Bool) : Bool :=
  withinScopeProvidedByLaw

def section40FreePublicEducationRight (withinScopeAndStandardsProvidedByLaw : Bool) : Bool :=
  withinScopeAndStandardsProvidedByLaw

def section41ReligiousAndMoralEducationRight
    (parentOrSubstitute inAccordWithConvictions respectsChildRightsAndInterests : Bool) : Bool :=
  parentOrSubstitute && inAccordWithConvictions && respectsChildRightsAndInterests

def section42PrivateSchoolChoiceRight
    (parentOrSubstitute schoolMeetsStandardsPrescribedOrApprovedByLaw : Bool) : Bool :=
  parentOrSubstitute && schoolMeetsStandardsPrescribedOrApprovedByLaw

def section43CulturalLifeAndFrenchParticipationRights (belongsToCulturalMinority : Bool) : Bool :=
  belongsToCulturalMinority

def section44InformationRight (withinScopeProvidedByLaw : Bool) : Bool :=
  withinScopeProvidedByLaw

def section45FinancialAssistanceAndSocialMeasuresRight
    (personInNeed measureForSelfOrFamily providedByLaw canEnsureAcceptableLivingStandard : Bool) :
    Bool :=
  personInNeed && measureForSelfOrFamily && providedByLaw && canEnsureAcceptableLivingStandard

def section46WorkingConditionsComply
    (personWorks justAndReasonable inAccordWithLaw respectsHealth respectsSafety
      respectsPhysicalIntegrityOrWellBeing : Bool) : Bool :=
  !personWorks || (justAndReasonable && inAccordWithLaw && respectsHealth && respectsSafety &&
    respectsPhysicalIntegrityOrWellBeing)

def section46_1HealthfulEnvironmentAndBiodiversityRight
    (withinScopeAndStandardsProvidedByLaw : Bool) : Bool :=
  withinScopeAndStandardsProvidedByLaw

inductive CharterSpousalUnion where
  | marriage
  | civilUnion
  | other
  deriving DecidableEq

def section47SpousalEqualityRight (union : CharterSpousalUnion) : Bool :=
  decide (union = .marriage ∨ union = .civilUnion)

def section47JointDirectionAndEducationRequired (union : CharterSpousalUnion) : Bool :=
  section47SpousalEqualityRight union

def section48ExploitationProtectionRight (older disabled : Bool) : Bool :=
  older || disabled

def section48FamilyProtectionAndSecurityRight
    (older disabled familyOrSubstitute : Bool) : Bool :=
  (older || disabled) && familyOrSubstitute

def section49CessationAvailable (unlawfulInterferenceWithCharterRight : Bool) : Bool :=
  unlawfulInterferenceWithCharterRight

def section49CompensationAvailable
    (unlawfulInterferenceWithCharterRight causedMoralPrejudice causedMaterialPrejudice : Bool) :
    Bool :=
  unlawfulInterferenceWithCharterRight && (causedMoralPrejudice || causedMaterialPrejudice)

def section49PunitiveDamagesMayBeAwarded
    (unlawfulInterferenceWithCharterRight intentional : Bool) : Bool :=
  unlawfulInterferenceWithCharterRight && intentional

def section49_1PayEquityActExclusive (matterCoveredByPayEquityAct : Bool) : Bool :=
  matterCoveredByPayEquityAct

def section49_1CommissionRecourseAvailable
    (payEquityQuestionUnderSection19BetweenPredominantlyFemaleAndMaleJobClasses : Bool)
    (employeeCount : Nat) : Bool :=
  payEquityQuestionUnderSection19BetweenPredominantlyFemaleAndMaleJobClasses &&
    decide (employeeCount < 10)

def section50InterpretationPermitted
    (suppressesOrRestrictsOtherHumanRightsOrFreedoms reducesFrenchLanguageProtection : Bool) :
    Bool :=
  !suppressesOrRestrictsOtherHumanRightsOrFreedoms && !reducesFrenchLanguageProtection

def section50_1EqualGuaranteeComplies (rightsAndFreedomsGuaranteedEquallyToWomenAndMen : Bool) :
    Bool :=
  rightsAndFreedomsGuaranteedEquallyToWomenAndMen

def section51InterpretationPermitted
    (extendsLimitsOrAmendsStatutoryScope providedForBySection52 : Bool) : Bool :=
  !extendsLimitsOrAmendsStatutoryScope || providedForBySection52

end QuebecLaw.CharterRights
