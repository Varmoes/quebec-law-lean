namespace QuebecLaw.Persons

/-- Article 1 concerns enjoyment of rights, distinct from their exercise under article 4. -/
def article1_humanPersonalityAndEnjoyment
    (human juridicalPersonality fullEnjoymentOfCivilRights : Prop) : Prop :=
  human → juridicalPersonality ∧ fullEnjoymentOfCivilRights

def article2_personHoldsPatrimony (holdsPatrimony : Prop) : Prop :=
  holdsPatrimony

inductive PatrimonyOperation where
  | division | appropriationToPurpose

def article2_patrimonyOperationWithinStatutoryExtent
    (permittedByLaw : PatrimonyOperation → Prop) (operation : PatrimonyOperation) : Prop :=
  permittedByLaw operation

/-- Named examples from the non-exhaustive list in article 3. -/
inductive NamedPersonalityRight where
  | life | inviolability | integrity | respectForName | respectForReputation | privacy

def article3_holdsNamedPersonalityRights (holds : NamedPersonalityRight → Prop) : Prop :=
  ∀ right, holds right

def article3_personalityRightInalienable {Right : Type}
    (personalityRight transferable : Right → Prop) : Prop :=
  ∀ right, personalityRight right → ¬ transferable right

def article4_fullExerciseCapacity (hasFullCapacity : Prop) : Prop :=
  hasFullCapacity

def article4_representationProvided (coveredByStatutoryRepresentationRegime : Prop) : Prop :=
  coveredByStatutoryRepresentationRegime

structure CivilExerciseNames where
  assignedSurname : String
  assignedUsualGivenName : String
  birthActSurname : String
  birthActUsualGivenName : String

def article5_exerciseUsesCivilNames (names : CivilExerciseNames)
    (surname givenNameUsed : String) : Prop :=
  surname = names.assignedSurname ∧ surname = names.birthActSurname ∧
    givenNameUsed = names.assignedUsualGivenName ∧ givenNameUsed = names.birthActUsualGivenName

def article6_exerciseCompliesWithGoodFaith (meetsGoodFaithRequirements : Prop) : Prop :=
  meetsGoodFaithRequirements

def article7_exerciseProhibited (intentToInjure excessive unreasonable : Prop) : Prop :=
  intentToInjure ∨ (excessive ∧ unreasonable)

def article8_renunciationWithinPublicOrder (consistentWithPublicOrder : Prop) : Prop :=
  consistentWithPublicOrder

inductive CivilCodeRuleKind where
  | defaultRule | publicOrderRule

def article9_derogationAllowed : CivilCodeRuleKind → Prop
  | .defaultRule => True
  | .publicOrderRule => False

def article10_entitledToInviolabilityAndIntegrity (inviolability integrity : Prop) : Prop :=
  inviolability ∧ integrity

def article10_interferenceConsentRequirementSatisfied
    (providedForByLaw consentGiven free enlightened : Prop) : Prop :=
  providedForByLaw ∨ (consentGiven ∧ free ∧ enlightened)

inductive CareDecision where
  | consent | refusal

inductive CareConsentWithdrawalMode where
  | verbal | other

def article11_careConsentRequirementSatisfied (hasEffectiveConsent : Prop) : Prop :=
  hasEffectiveConsent

def article11_defaultCareConsentFormRequirementSatisfied
    (lawProvidesSpecialForm specialFormSatisfied : Prop) : Prop :=
  lawProvidesSpecialForm → specialFormSatisfied

def article11_defaultWithdrawalPermitted (lawProvidesOtherwise : Prop)
    (_mode : CareConsentWithdrawalMode) (_time : Nat) : Prop :=
  ¬ lawProvidesOtherwise

def article11_substituteMayDecide
    (incapableOfCareDecision authorizedByLaw authorizedByProtectionMandate : Prop)
    (applicableAdvanceMedicalDirective : Option CareDecision) : Prop :=
  incapableOfCareDecision ∧ applicableAdvanceMedicalDirective = none ∧
    (authorizedByLaw ∨ authorizedByProtectionMandate)

structure SubstituteCareAssessment where
  solelyInPersonsInterest : Prop
  expressedWishesFollowedAsFarAsPossible : Prop
  beneficialDespiteGraveOrPermanentEffects : Prop
  advisableInCircumstances : Prop
  risksNotDisproportionateToAnticipatedBenefit : Prop

def article12_substituteDecisionRequirements
    (decision : CareDecision) (assessment : SubstituteCareAssessment) : Prop :=
  assessment.solelyInPersonsInterest ∧ assessment.expressedWishesFollowedAsFarAsPossible ∧
  match decision with
  | .refusal => True
  | .consent =>
    assessment.beneficialDespiteGraveOrPermanentEffects ∧ assessment.advisableInCircumstances ∧
    assessment.risksNotDisproportionateToAnticipatedBenefit

end QuebecLaw.Persons
