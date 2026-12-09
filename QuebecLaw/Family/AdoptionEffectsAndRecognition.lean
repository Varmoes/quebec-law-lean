namespace QuebecLaw.Family

def article574_foreignAdoptionRecognitionRequirements
    (consentAndChildEligibilityRulesMet underYouthProtectionAgreement
      compliesWithAgreementProcedure compliesWithArticles563And564 seriousReasons
      childInterestDemandsRecognition psychosocialAssessmentAttached : Prop) : Prop :=
  consentAndChildEligibilityRulesMet ∧
  (underYouthProtectionAgreement → compliesWithAgreementProcedure) ∧
  (compliesWithArticles563And564 ∨ (seriousReasons ∧ childInterestDemandsRecognition)) ∧
  psychosocialAssessmentAttached

def article574_1_customaryAdoptionRecognitionCheck
    (isCustomaryAdoptionActOtherThanJudgment conditionsOfRecognizingForeignDecisionsMet : Prop) :
    Prop :=
  isCustomaryAdoptionActOtherThanJudgment ∧ conditionsOfRecognizingForeignDecisionsMet

def article574_1_customaryAdoptionRecognitionForm
    (recognitionConditionsMet certificateStatementsAndNotationsIncluded signedByAuthority : Prop) :
    Prop :=
  recognitionConditionsMet → certificateStatementsAndNotationsIncluded ∧ signedByAuthority

def article575_deceasedAdopterDoesNotBarGrant (adopterDiedAfterPlacementOrder : Prop) : Prop :=
  adopterDiedAfterPlacementOrder

def article575_deceasedAdopterDoesNotBarRecognition
    (foreignAdoptionDecision adopterDied : Prop) : Prop :=
  foreignAdoptionDecision ∧ adopterDied

inductive AdoptedNameOption where
  | adoptersChoice | originalSurnameAndGivenNames | constructedSurname

def article576_nameAssignmentGround (requestedByAdopterOrAdoptee eligibleNameParts : Prop)
    (numberOfParts : Nat) : AdoptedNameOption → Prop
  | .adoptersChoice => True
  | .originalSurnameAndGivenNames => requestedByAdopterOrAdoptee
  | .constructedSurname => requestedByAdopterOrAdoptee ∧ eligibleNameParts ∧ numberOfParts ≤ 2

def article577_filiationSucceeds
    (establishedPreexistingFiliation adopterSpouseOfOneExistingParent
      filiationWithOtherParent : Prop) : Prop :=
  establishedPreexistingFiliation ∧
    (adopterSpouseOfOneExistingParent → filiationWithOtherParent)

def article577_originFamilyEffects
    (ceasesToBelongToOriginFamily statutoryUnionImpedimentsPreserved : Prop) : Prop :=
  ceasesToBelongToOriginFamily ∧ statutoryUnionImpedimentsPreserved

inductive PreexistingFiliationEffectsTrigger where
  | adoptionGranted | customaryAdoptionCertificateNotifiedToRegistrar

def article577_1_originRightsAndDutiesCease
    (contraryCustomSpecifiedInCertificate : Prop) : PreexistingFiliationEffectsTrigger → Prop
  | .adoptionGranted => True
  | .customaryAdoptionCertificateNotifiedToRegistrar => ¬ contraryCustomSpecifiedInCertificate

def article577_1_tutorEffectsAfterCessation
    (tutorRightsCeased tutorOtherDutiesCeased dutyToRenderAccountsPreserved : Prop) : Prop :=
  tutorRightsCeased ∧ tutorOtherDutiesCeased ∧ dutyToRenderAccountsPreserved

def article578_sameEffectsAsFiliationByBirth {Effect : Type}
    (adoptionEffects birthFiliationEffects : Effect → Prop) : Prop :=
  ∀ effect, adoptionEffects effect ↔ birthFiliationEffects effect

inductive AdoptiveCollateralUnion where
  | marriage | civilUnion | parentalUnion

def article578_collateralUnionCourtException
    (betweenAdopteeAndCollateralAdoptiveRelative circumstancesWarrant : Prop)
    (_union : AdoptiveCollateralUnion) : Prop :=
  betweenAdopteeAndCollateralAdoptiveRelative ∧ circumstancesWarrant

inductive SameSexAdoptiveCouple where
  | male | female

inductive AdoptionParentLawRole where
  | father | mother
  deriving DecidableEq

def article578_1_rolesWhenOneParentBiologicallyRelated
    (couple : SameSexAdoptiveCouple) : AdoptionParentLawRole × AdoptionParentLawRole :=
  match couple with
  | .male => (.father, .mother)
  | .female => (.mother, .father)

def article578_1_rolesDeterminedByAdoptionInstrument
    (sameSexParents neitherParentBiologicallyRelated
      determinedByJudgmentOrActProducingAdoptionEffectsInQuebec : Prop) : Prop :=
  (sameSexParents ∧ neitherParentBiologicallyRelated) →
    determinedByJudgmentOrActProducingAdoptionEffectsInQuebec

def article579_exchangeOrContactScope
    (childDomiciledInQuebec adopterDomiciledInQuebec inAdopteeInterest meansAppropriate : Prop) :
    Prop :=
  childDomiciledInQuebec ∧ adopterDomiciledInQuebec ∧ inAdopteeInterest ∧ meansAppropriate

def article579_agreedContactConsent
    (age : Nat) (adopteeConsents unableToExpressWill : Prop) : Prop :=
  (10 ≤ age → adopteeConsents ∨ unableToExpressWill) ∧ (14 ≤ age → adopteeConsents)

def article579_writtenTerms (age : Nat)
    (inWriting agreedByRelevantOriginFamily adopterAgreedAsTutor adopteeAgreed : Prop) : Prop :=
  inWriting ∧ agreedByRelevantOriginFamily ∧
    (adopterAgreedAsTutor ∨ (14 ≤ age ∧ adopteeAgreed))

def article579_courtContactDeterminationGround
    (age : Nat) (adopteeDoesNotConsent withOriginParentOrGrandparent partiesDisagree
      inAdopteeInterest personsSignificantToAdoptee adopteeConsents : Prop) : Prop :=
  ((10 ≤ age ∧ age < 14 ∧ adopteeDoesNotConsent ∧ withOriginParentOrGrandparent) ∨
    partiesDisagree) ∧ inAdopteeInterest ∧ personsSignificantToAdoptee ∧
    (14 ≤ age → adopteeConsents)

def article579_mayEndWithoutFormality (age : Nat) : Prop := 14 ≤ age

def article580_effectiveFromPlacementOrder (placementDate : Nat) : Nat :=
  placementDate

inductive RecognizedAdoptionEffects where
  | quebecAdoptionJudgment | customaryAdoptionCertificate
  deriving DecidableEq

inductive RecognizedAdoptionRoute where
  | recognizedDecision (pronouncementDate : Nat)
  | conventionRecognitionByOperationOfLaw (pronouncementDate : Nat)
  | customaryAdoptionElsewhereInCanada (effectiveDateInChildsStateOfOrigin : Nat)

def article581_effectsAndDate
    (conventionSection9PermitsOrdinaryEffects : Bool) :
    RecognizedAdoptionRoute → Option (RecognizedAdoptionEffects × Nat)
  | .recognizedDecision date => some (.quebecAdoptionJudgment, date)
  | .conventionRecognitionByOperationOfLaw date =>
    if conventionSection9PermitsOrdinaryEffects then some (.quebecAdoptionJudgment, date) else none
  | .customaryAdoptionElsewhereInCanada date => some (.customaryAdoptionCertificate, date)

def article582_disclosurePermitted (requiredByLaw : Prop) : Prop := requiredByLaw

inductive AdoptionFileExaminationPurpose where
  | study | teaching | research | publicInquiry

def article582_courtMayPermitFileExamination (_purpose : AdoptionFileExaminationPurpose)
    (childAnonymous originParentsAnonymous tutorAnonymous adopterAnonymous : Prop) : Prop :=
  childAnonymous ∧ originParentsAnonymous ∧ tutorAnonymous ∧ adopterAnonymous

end QuebecLaw.Family
