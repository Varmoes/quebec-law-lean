namespace QuebecLaw.Property

def article1321_soloExerciseExceedsPowers (mustExerciseJointly exercisedAlone : Prop) : Prop :=
  mustExerciseJointly ∧ exercisedAlone

def article1321_favorableMannerAloneDoesNotExceedPowers
    (mannerMoreAdvantageousThanRequired : Prop) : Prop :=
  mannerMoreAdvantageousThanRequired

inductive AdministrationLiablePatrimony where
  | beneficiary | trust
  deriving DecidableEq

def article1322_liabilityBearer (trustAdministration : Bool) : AdministrationLiablePatrimony :=
  if trustAdministration then .trust else .beneficiary

def article1322_thirdPersonLiabilityLimit (administratorFaultInDuties causedThirdPersonInjury : Prop)
    (benefitDerivedFromAct claimedAmount : Nat) : Prop :=
  administratorFaultInDuties ∧ causedThirdPersonInjury ∧ claimedAmount ≤ benefitDerivedFromAct

def article1323_apparentAdministrationLiability
    (ownerFullyCapable ownerCreatedAppearanceOfAdministration thirdPersonContractedInGoodFaith :
      Prop) : Prop :=
  ownerFullyCapable ∧ ownerCreatedAppearanceOfAdministration ∧ thirdPersonContractedInGoodFaith

inductive AdministrationSafeguard where
  | inventory | insurance | otherSecurity

def article1324_safeguardRequired (_safeguard : AdministrationSafeguard)
    (requiredByLaw requiredByAct courtRequiredOnEligibleApplication : Prop) : Prop :=
  requiredByLaw ∨ requiredByAct ∨ courtRequiredOnEligibleApplication

def article1324_maySeekExemption
    (safeguardRequiredByAct circumstancesWarrantExemption : Prop) : Prop :=
  safeguardRequiredByAct ∧ circumstancesWarrantExemption

def article1325_courtApplicationRequirements (valueConsidered partiesSituationConsidered
    otherCircumstancesConsidered grantCallsOriginalAgreementTermsIntoQuestion applicationGranted :
      Prop) : Prop :=
  valueConsidered ∧ partiesSituationConsidered ∧ otherCircumstancesConsidered ∧
    (grantCallsOriginalAgreementTermsIntoQuestion → ¬ applicationGranted)

structure AdministrationInventoryContent where
  allEntrustedOrPatrimonyPropertyFaithfullyAndAccuratelyEnumerated : Prop
  immovablesIdentified : Prop
  movablesDescribedAndValuesStated : Prop
  movableUniversalityPresent : Prop
  movableUniversalitySufficientlyIdentified : Prop
  cashAndOtherSecuritiesDescribed : Prop
  valuableDocumentsListed : Prop
  liabilitiesStated : Prop
  concludesWithAssetsAndLiabilitiesSummary : Prop

def article1326_inventoryContentsSatisfied (content : AdministrationInventoryContent) : Prop :=
  content.allEntrustedOrPatrimonyPropertyFaithfullyAndAccuratelyEnumerated ∧
    content.immovablesIdentified ∧ content.movablesDescribedAndValuesStated ∧
    (content.movableUniversalityPresent → content.movableUniversalitySufficientlyIdentified) ∧
    content.cashAndOtherSecuritiesDescribed ∧ content.valuableDocumentsListed ∧
    content.liabilitiesStated ∧ content.concludesWithAssetsAndLiabilitiesSummary

inductive AdministrationInventoryForm where
  | notarialActEnMinute
  | privateWriting
  | other

def article1327_inventoryFormSatisfied (twoWitnessesPresent authorAndWitnessesSigned
    dateAndPlaceIndicated : Prop) : AdministrationInventoryForm → Prop
  | .notarialActEnMinute => True
  | .privateWriting => twoWitnessesPresent ∧ authorAndWitnessesSigned ∧ dateAndPlaceIndicated
  | .other => False

inductive InventoryPersonalEffectKind where
  | clothing | personalPapers | jewelry | everydayItem | other

def article1328_personalEffectEnumerationRequired
    (belongsToPatrimonyHolderOrDecedent : Prop) (valueInCents : Nat) :
    InventoryPersonalEffectKind → Prop
  | .other => False
  | _ => belongsToPatrimonyHolderOrDecedent ∧ 10000 < valueInCents

def article1328_personalEffectsGenerallyReferenced
    (containsHolderOrDecedentsPersonalEffects generalReferenceMade : Prop) : Prop :=
  containsHolderOrDecedentsPersonalEffects → generalReferenceMade

def article1329_goodConditionPresumedAtInventoryDate
    (propertyDescribedInInventory contraryAttestationAppended : Prop) : Prop :=
  propertyDescribedInInventory ∧ ¬ contraryAttestationAppended

def article1330_inventoryCopyRequired (commissionedAdministration beneficiary
    administratorKnowsOfInterest copyFurnished : Prop) : Prop :=
  (commissionedAdministration ∨ beneficiary ∨ administratorKnowsOfInterest) → copyFurnished

def article1330_inventoryFilingRequired (legalFilingDuty filedInventoryAtIndicatedPlace
    filedClosureNoticeAtIndicatedPlace specifiesWhereInventoryMayBeConsulted : Prop) : Prop :=
  legalFilingDuty → filedInventoryAtIndicatedPlace ∨
    (filedClosureNoticeAtIndicatedPlace ∧ specifiesWhereInventoryMayBeConsulted)

inductive InventoryChallenge where
  | contestInventory | contestItem | demandNewInventory

def article1330_interestedPersonMayChallenge (_request : InventoryChallenge) (interested : Prop) :
    Prop :=
  interested

def article1331_mayInsureEntrustedPropertyAtBeneficiaryOrTrustExpense
    (entrustedProperty ordinaryRisk : Prop) : Prop :=
  entrustedProperty ∧ ordinaryRisk

def article1331_mayInsurePerformance : Prop := True

def article1331_performanceInsuranceAtBeneficiaryOrTrustExpense (administrationGratuitous : Prop) :
    Prop :=
  administrationGratuitous

def article1332_mayActByDefaultMajority (multipleAdministrators majorityActs
    lawOrActRequiresJointOrSpecifiedProportion : Prop) : Prop :=
  multipleAdministrators ∧ majorityActs ∧ ¬ lawOrActRequiresJointOrSpecifiedProportion

inductive AdministratorsBlockedAct where
  | conservatory | requiresImmediateAction | other

def article1333_mayActWhileBlocked
    (impedimentOrSystematicOppositionPreventsRequiredVote courtAuthorized : Prop) :
    AdministratorsBlockedAct → Prop
  | .conservatory => impedimentOrSystematicOppositionPreventsRequiredVote
  | .requiresImmediateAction => impedimentOrSystematicOppositionPreventsRequiredVote ∧ courtAuthorized
  | .other => False

inductive AdministrationDeadlockOrder where
  | exemptFromVotingProportion | divideDuties | designateCastingVote | otherAppropriateOrder

def article1333_courtMayAddressPersistentDeadlock
    (situationPersists administrationSeriouslyImpeded interestedPersonApplied : Prop)
    (_order : AdministrationDeadlockOrder) : Prop :=
  situationPersists ∧ administrationSeriouslyImpeded ∧ interestedPersonApplied

def article1334_jointAdministratorsSolidarilyLiable
    (jointAdministrators authorizedDivisionOfDuties divisionRespected : Prop) : Prop :=
  jointAdministrators ∧ ¬ (authorizedDivisionOfDuties ∧ divisionRespected)

def article1334_onlyLiableForOwnAdministration
    (jointAdministrators authorizedDivisionOfDuties divisionRespected : Prop) : Prop :=
  jointAdministrators ∧ authorizedDivisionOfDuties ∧ divisionRespected

def article1335_decisionByCoAdministratorsPresumedApproved (decisionMadeByCoAdministrators : Prop) :
    Prop :=
  decisionMadeByCoAdministrators

def article1335_timelyDissentReleasesFromDecisionLiability
    (immediateDissentToCoAdministrators beneficiaryNotifiedWithinReasonableTime : Prop) : Prop :=
  immediateDissentToCoAdministrators ∧ beneficiaryNotifiedWithinReasonableTime

def article1335_seriousReasonsMayRelieveLiability
    (provedUnableToNotifyBeneficiaryInDueTimeForSeriousReasons : Prop) : Prop :=
  provedUnableToNotifyBeneficiaryInDueTimeForSeriousReasons

def article1336_absentAdministratorPresumedToApprove (absentAtDecision
    dissentToOtherAdministratorsAndBeneficiaryWithinReasonableTimeAfterAwareness : Prop) : Prop :=
  absentAtDecision ∧ ¬ dissentToOtherAdministratorsAndBeneficiaryWithinReasonableTimeAfterAwareness

inductive AdministrationDelegationScope where
  | specificAct | conductOfAdministrationGenerally | discretionaryPower

def article1337_delegationScopePermitted (toCoAdministrator : Prop) :
    AdministrationDelegationScope → Prop
  | .specificAct => True
  | .conductOfAdministrationGenerally | .discretionaryPower => toCoAdministrator

def article1337_unauthorizedSelectionGroundOfAccountability (authorizedSelection : Prop) : Prop :=
  ¬ authorizedSelection

def article1337_authorizedSelectionCareAccountabilityGround
    (authorizedSelection lackedCareSelecting lackedCareInstructing : Prop) : Prop :=
  authorizedSelection ∧ (lackedCareSelecting ∨ lackedCareInstructing)

def article1338_beneficiaryMayRepudiate (beneficiaryInjured actByMandatedPerson
    contraryToConstitutingAct contraryToUsage : Prop) : Prop :=
  beneficiaryInjured ∧ actByMandatedPerson ∧ (contraryToConstitutingAct ∨ contraryToUsage)

def article1338_validMandateDoesNotBarBeneficiaryRemedy
    (otherwiseAvailableRemedy : Prop) (_administratorCouldValidlyConferMandate : Prop) : Prop :=
  otherwiseAvailableRemedy

end QuebecLaw.Property
