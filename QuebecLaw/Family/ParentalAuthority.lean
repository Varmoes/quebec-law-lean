namespace QuebecLaw.Family

def respectOwedArt597 (isParentOfChild : Prop) (_childAge : Nat) : Prop :=
  isParentOfChild

def childSubjectToParentalAuthorityArt598 (reachedMajority emancipated : Prop) : Prop :=
  ¬ reachedMajority ∧ ¬ emancipated

inductive ParentalAuthorityAttribute where
  | custody
  | supervision
  | education

def parentalRightAndDutyArt599 (_attribute : ParentalAuthorityAttribute)
    (isParentOfChild : Prop) : Prop :=
  isParentOfChild

def maintenanceOwedArt599 (isParentOfChild : Prop) : Prop :=
  isParentOfChild

def exerciseViolenceFreeArt599 (authorityExercised violenceUsed : Prop) : Prop :=
  authorityExercised → ¬ violenceUsed

inductive ParentalUnavailability where
  | death
  | deprivation
  | unableToExpressWill

inductive ParentalExerciseArrangement where
  | joint
  | byRemainingParent
  deriving DecidableEq

/-- The unavailability input concerns one of two parents and the other remains
able to exercise parental authority. -/
def exerciseArrangementArt600 : Option ParentalUnavailability → ParentalExerciseArrangement
  | none => .joint
  | some _ => .byRemainingParent

def delegationPermittedArt601 (holdsParentalAuthority : Prop)
    (_attribute : ParentalAuthorityAttribute) : Prop :=
  holdsParentalAuthority

def leavingDomicileBarredArt602
    (isMinor emancipated holderOfParentalAuthorityConsents : Prop) : Prop :=
  isMinor ∧ ¬ emancipated ∧ ¬ holderOfParentalAuthorityConsents

def consentPresumedArt603
    (parentActsAloneInAuthorityRegardingChild thirdPersonInGoodFaith : Prop) : Prop :=
  parentActsAloneInAuthorityRegardingChild ∧ thirdPersonInGoodFaith

structure ParentalServicesAttestation where
  issuedByDesignatedPublicServantOrOfficer : Prop
  officialsReviewedParentAffidavitAboutViolence : Prop
  officialsReviewedCorroborationFromPersonsInContactWithVictims : Prop
  officialsFoundBenefitToChildHealthAndSafety : Prop

def attestationRequirementsArt603_1 (facts : ParentalServicesAttestation) : Prop :=
  facts.issuedByDesignatedPublicServantOrOfficer ∧
    facts.officialsReviewedParentAffidavitAboutViolence ∧
    facts.officialsReviewedCorroborationFromPersonsInContactWithVictims ∧
    facts.officialsFoundBenefitToChildHealthAndSafety

def servicesMayBeRequestedWithoutOtherConsentArt603_1
    (byParentForChild familyOrSexualViolenceCausedByOtherParent
      serviceRecognizedByMinister priorQualifyingAttestation : Prop) : Prop :=
  byParentForChild ∧ familyOrSexualViolenceCausedByOtherParent ∧
    serviceRecognizedByMinister ∧ priorQualifyingAttestation

def promptActionRequiredArt603_1 (designatedOfficialHandlingAttestation : Prop) : Prop :=
  designatedOfficialHandlingAttestation

def authorityDisputeMayBeReferredArt604 (authorityHolder difficultyInExercise : Prop) : Prop :=
  authorityHolder ∧ difficultyInExercise

def authorityDecisionMeetsArt604 (conciliationFostered decisionInChildsInterest : Prop) : Prop :=
  conciliationFostered ∧ decisionInChildsInterest

def parentalSupervisionAndProportionalContributionArt605
    (isParent custodyEntrustedToOneParentOrThirdPerson : Prop) : Prop :=
  isParent ∧ custodyEntrustedToOneParentOrThirdPerson

def discretionaryDeprivationArt606
    (interestedApplicant targetParentOrThirdPartyWithAuthority graveReason
      deprivationInChildsInterest : Prop) : Prop :=
  interestedApplicant ∧ targetParentOrThirdPartyWithAuthority ∧ graveReason ∧
    deprivationInChildsInterest

def deprivationRequiredArt606
    (finalCriminalJudgmentForSexualOffenceInvolvingChild
      finalCivilJudgmentForInjuryFromPotentialSuchOffence
      shownContraryToInterestOfPersonsChild : Prop) : Prop :=
  (finalCriminalJudgmentForSexualOffenceInvolvingChild ∨
    finalCivilJudgmentForInjuryFromPotentialSuchOffence) ∧
    ¬ shownContraryToInterestOfPersonsChild

def narrowerWithdrawalAvailableArt606 (deprivationRequired interventionNecessary : Prop) :
    Prop :=
  ¬ deprivationRequired ∧ interventionNecessary

def courtMayBeSeisedDirectlyForWithdrawalArt606
    (directApplicationForWithdrawal : Prop) : Prop :=
  directApplicationForWithdrawal

def replacementMayBeDesignatedArt607 (courtDeclaresDeprivationOrWithdrawal : Prop) : Prop :=
  courtDeclaresDeprivationOrWithdrawal

def councilAdviceMayBeObtainedArt607
    (councilApplicable beforeDesignationOrAppointment : Prop) : Prop :=
  councilApplicable ∧ beforeDesignationOrAppointment

def tutorAppointmentArt607
    (courtDeclaresDeprivationOrWithdrawal childInterestRequiresTutor : Prop) : Prop :=
  courtDeclaresDeprivationOrWithdrawal ∧ childInterestRequiresTutor

def deprivationExtendsToChildArt608
    (deprivationDeclared childAlreadyBornAndMinorAtJudgment courtOrdersOtherwise : Prop) :
    Prop :=
  deprivationDeclared ∧ childAlreadyBornAndMinorAtJudgment ∧ ¬ courtOrdersOtherwise

def childExemptFromSupportArt609 (deprivationDeclared courtOrdersOtherwise : Prop) : Prop :=
  deprivationDeclared ∧ ¬ courtOrdersOtherwise

def supportExemptionMayBeLiftedArt609
    (childAlreadyExempt reachedFullAge circumstancesWarrant : Prop) : Prop :=
  childAlreadyExempt ∧ reachedFullAge ∧ circumstancesWarrant

def restorationGateArt610
    (parentSubjectToDeprivationOrWithdrawal newCircumstancesSatisfyApplicableThreshold adoptionRulesPermit : Prop) :
    Prop :=
  parentSubjectToDeprivationOrWithdrawal ∧ newCircumstancesSatisfyApplicableThreshold ∧ adoptionRulesPermit

inductive ChildRelationArt611 where
  | grandparent
  | parentsFormerSpouse (importantToChild : Prop)

inductive ChildRelationAction where
  | maintain
  | develop

def relationWithinArt611 (relation : ChildRelationArt611) (action : ChildRelationAction) : Prop :=
  match relation, action with
  | .grandparent, _ => True
  | .parentsFormerSpouse important, .maintain => important
  | .parentsFormerSpouse _, .develop => False

def defaultConsentGateArt611 (age : Nat) (childConsents unableToExpressWill : Prop) : Prop :=
  age < 10 ∨ childConsents ∨ (age < 14 ∧ unableToExpressWill)

def courtDeterminesRelationsArt611 (age : Nat)
    (childConsents disagreementBetweenParties : Prop) : Prop :=
  (10 ≤ age ∧ age < 14 ∧ ¬ childConsents) ∨ disagreementBetweenParties

def courtMayMaintainOrDevelopArt611 (age : Nat)
    (relationWithinScope inChildsInterest childConsents disagreementBetweenParties : Prop) :
    Prop :=
  relationWithinScope ∧ inChildsInterest ∧
    courtDeterminesRelationsArt611 age childConsents disagreementBetweenParties ∧
    (14 ≤ age → childConsents)

inductive ChildSideAgreementSigner where
  | parentAsTutor
  | otherTutor
  | child (age : Nat)

def writtenTermsGateArt611 (signer : ChildSideAgreementSigner)
    (inWriting countersignedByRelevantRelativeOrFormerSpouse : Prop) : Prop :=
  inWriting ∧ countersignedByRelevantRelativeOrFormerSpouse ∧
    match signer with
    | .parentAsTutor | .otherTutor => True
    | .child age => 14 ≤ age

def meansOfRelationsPermittedArt611 (appropriateToSituation : Prop) : Prop :=
  appropriateToSituation

def childMayEndRelationsArt611 (age : Nat) (_courtOrderExists : Prop) : Prop :=
  14 ≤ age

def decisionMayBeReviewedArt612
    (decisionConcerningChild circumstancesWarrantReview : Prop) : Prop :=
  decisionConcerningChild ∧ circumstancesWarrantReview

end QuebecLaw.Family
