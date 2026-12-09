namespace QuebecLaw.Family

def article543AdoptionConditionsMet
    (inChildsInterest conditionsPrescribedByLawMet confirmsExistingBirthFiliation : Bool) :
    Bool :=
  inChildsInterest && conditionsPrescribedByLawMet && !confirmsExistingBirthFiliation

structure QuebecIndigenousAdoptionCustomFacts where
  quebecIndigenousCustom : Bool
  harmonizesWithChildsInterest : Bool
  respectsChildsRights : Bool
  respectsConsentOfPersonsConcerned : Bool
  deriving Repr

def QuebecIndigenousAdoptionCustomFacts.article543_1MaySubstituteConditions
    (facts : QuebecIndigenousAdoptionCustomFacts) : Bool :=
  facts.quebecIndigenousCustom && facts.harmonizesWithChildsInterest &&
    facts.respectsChildsRights && facts.respectsConsentOfPersonsConcerned

/-- Applies to the subsequent provisions of the adoption chapter where a qualifying custom applies. -/
def article543_1SubsequentProvisionApplies
    (inDivisionThree lawProvidesContraryRule : Bool) : Bool :=
  inDivisionThree || lawProvidesContraryRule

inductive IndigenousAdoptionAttestingAuthority where
  | authorityForChildsCommunityOrNation
  | authorityForAdoptersCommunityOrNation
  | other
  deriving Repr, DecidableEq

def article543_1AuthorityEligible (childAndAdopterMembersOfDifferentNations : Bool) :
    IndigenousAdoptionAttestingAuthority → Bool
  | .authorityForChildsCommunityOrNation => true
  | .authorityForAdoptersCommunityOrNation => !childAndAdopterMembersOfDifferentNations
  | .other => false

structure IndigenousAdoptionCertificateFacts where
  adoptionCreatesFiliationUnderCustom : Bool
  childOrAdopterApplied : Bool
  authorityCompetent : Bool
  customCompliedWith : Bool
  requiredConsentsValid : Bool
  childInCareOfAdopter : Bool
  adoptionInChildsInterest : Bool
  deriving Repr

def IndigenousAdoptionCertificateFacts.article543_1CertificateRequirementsMet
    (facts : IndigenousAdoptionCertificateFacts) : Bool :=
  facts.adoptionCreatesFiliationUnderCustom && facts.childOrAdopterApplied &&
    facts.authorityCompetent && facts.customCompliedWith && facts.requiredConsentsValid &&
    facts.childInCareOfAdopter && facts.adoptionInChildsInterest

def article544MinorAdoptionConsentOrEligibilityMet
    (requiredParentsOrTutorConsented judiciallyDeclaredEligible : Bool) : Bool :=
  requiredParentsOrTutorConsented || judiciallyDeclaredEligible

inductive AdoptionFiliationRecognition where
  | recognizesPreExistingBondOrBonds
  | doesNotRecognizePreExistingBond
  deriving Repr, DecidableEq

inductive AdoptionConsentScope where
  | recognition
  | noRecognition
  | either
  deriving Repr, DecidableEq

def article544_1ConsentCovers (scope : AdoptionConsentScope)
    (recognition : AdoptionFiliationRecognition) : Bool :=
  match scope, recognition with
  | .either, _ | .recognition, .recognizesPreExistingBondOrBonds
  | .noRecognition, .doesNotRecognizePreExistingBond => true
  | _, _ => false

/-- The court may dispense in the adoptee's interest after considering the relationship,
including its quality, duration and continuity. -/
def article545AdultAdopteeRequirementMet
    (adopterFulfilledParentalRoleWhileAdopteeWasMinor courtDispensedInAdopteesInterest : Bool) :
    Bool :=
  adopterFulfilledParentalRoleWhileAdopteeWasMinor || courtDispensedInAdopteesInterest

def article546AdopterConfigurationPermitted (adultApplicants : List Bool) : Bool :=
  match adultApplicants with
  | [true] | [true, true] => true
  | _ => false

def article547AgeDifferenceRequirementMet (adopterAgeAtLeastEighteenYearsGreater
    adopteeIsAdoptersSpousesChild courtDispensedInAdopteesInterest : Bool) : Bool :=
  adopterAgeAtLeastEighteenYearsGreater || adopteeIsAdoptersSpousesChild ||
    courtDispensedInAdopteesInterest

inductive MinorAdoptionAssessmentRule where
  | requiredUnderYouthProtectionAct
  | atCourtsDiscretion
  deriving Repr, DecidableEq

def article547_1AssessmentRule (basedOnSpecialConsent : Bool) : MinorAdoptionAssessmentRule :=
  if basedOnSpecialConsent then .atCourtsDiscretion
  else .requiredUnderYouthProtectionAct

/-- Applies to giving or withdrawing consent in this chapter. -/
def article548ConsentFormMet (inWriting beforeTwoWitnesses : Bool) : Bool :=
  inWriting && beforeTwoWitnesses

inductive AdopteesConsentPosition where
  | consents
  | unableToExpressWill
  | refuses
  | consentNotEstablished
  deriving Repr, DecidableEq

inductive AdopteesConsentRule where
  | noConsentBarrierUnderTheseRules
  | courtMayDeferOrGrantDespiteRefusal
  | refusalBarsAdoption
  | consentRequiredAndMissing
  deriving Repr, DecidableEq

def article550RefusalBarsAdoption (ageInCompletedYears : Nat) (refused : Bool) : Bool :=
  decide (14 ≤ ageInCompletedYears) && refused

def articles549And550ConsentRule (ageInCompletedYears : Nat)
    (position : AdopteesConsentPosition) : AdopteesConsentRule :=
  if ageInCompletedYears < 10 then .noConsentBarrierUnderTheseRules
  else
    match position with
    | .consents | .unableToExpressWill => .noConsentBarrierUnderTheseRules
    | .refuses =>
        if article550RefusalBarsAdoption ageInCompletedYears true then .refusalBarsAdoption
        else .courtMayDeferOrGrantDespiteRefusal
    | .consentNotEstablished => .consentRequiredAndMissing

end QuebecLaw.Family
