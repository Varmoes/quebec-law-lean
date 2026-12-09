namespace QuebecLaw.Persons

def article167_declarationEmancipationTime (minor requestedByMinor councilAgreed : Prop)
    (yearsOfAge : Nat) (declarationFiledWithPublicCuratorAt : Nat → Prop) (time : Nat) : Prop :=
  minor ∧ 16 ≤ yearsOfAge ∧ requestedByMinor ∧ councilAgreed ∧
    declarationFiledWithPublicCuratorAt time

def article168_courtMayGrantSimpleEmancipation
    (minor tutorAdviceObtained councilApplicable councilAdviceObtained : Prop) : Prop :=
  minor ∧ tutorAdviceObtained ∧ (councilApplicable → councilAdviceObtained)

def article168_minorMayApplyAlone (minor : Prop) : Prop := minor

def article169_tutorDuties (accountRendered assistanceContinuedGratuitously : Prop) : Prop :=
  accountRendered ∧ assistanceContinuedGratuitously

def article170_simpleEmancipationEffects
    (remainsMinor acquiresAllMajorityRights mustBeRepresentedToExerciseCivilRights : Prop) : Prop :=
  remainsMinor ∧ ¬ acquiresAllMajorityRights ∧ ¬ mustBeRepresentedToExerciseCivilRights

def article171_emancipatedMinorDomicileAndAuthority
    (mayEstablishOwnDomicile remainsUnderParentalAuthority : Prop) : Prop :=
  mayEstablishOwnDomicile ∧ ¬ remainsUnderParentalAuthority

def article172_mayActAlone (minorMayAlreadyActAlone simpleAdministration : Prop) : Prop :=
  minorMayAlreadyActAlone ∨ simpleAdministration

def article172_leasePermitted (asLessee : Prop) (termWithinThreeYears : Prop) : Prop :=
  asLessee ∧ termWithinThreeYears

def article172_giftPermitted (accordingToMeans appreciablyReducesCapital : Prop) : Prop :=
  accordingToMeans ∧ ¬ appreciablyReducesCapital

inductive EmancipatedMinorActBeyondSimpleAdministration where
  | acceptGiftWithCharge | renounceSuccession | other

def article173_assistanceRequired
    (_act : EmancipatedMinorActBeyondSimpleAdministration) (tutorAssisted : Prop) : Prop :=
  tutorAssisted

def article173_missingAssistanceRemedyPrerequisite (tutorAssisted injuryFromAct : Prop) : Prop :=
  ¬ tutorAssisted ∧ injuryFromAct

inductive EmancipatedMinorActRequiringCourtAuthorization where
  | largeLoanRelativeToPatrimony | largeBorrowingRelativeToPatrimony
  | alienateImmovable | alienateEnterprise

def article174_authorizationRequirement
    (_act : EmancipatedMinorActRequiringCourtAuthorization)
    (courtAuthorizes tutorAdviceObtained : Prop) : Prop :=
  courtAuthorizes ∧ tutorAdviceObtained

def article174_missingAuthorizationRemedyPrerequisites
    (onMinorsApplication courtAuthorized injuryFromAct : Prop) : Prop :=
  onMinorsApplication ∧ ¬ courtAuthorized ∧ injuryFromAct

def article175_fullEmancipationByMarriage (minorMarried : Prop) : Prop := minorMarried

def article175_courtMayGrantFullEmancipation
    (minorApplied seriousReason authorityHoldersSummoned tutorSummoned custodyHoldersSummoned
      councilApplicable councilSummoned : Prop) : Prop :=
  minorApplied ∧ seriousReason ∧ authorityHoldersSummoned ∧ tutorSummoned ∧
    custodyHoldersSummoned ∧ (councilApplicable → councilSummoned)

def article176_fullEmancipationCivilExerciseEffect (mayExerciseAsIfAdult : Prop) : Prop :=
  mayExerciseAsIfAdult

inductive CourtEmancipationKind where
  | simple | full
  deriving DecidableEq

def article176_1_clerkCertificateEligibility
    (requestedByEmancipatedMinor emancipatedByCourt : Prop) : Prop :=
  requestedByEmancipatedMinor ∧ emancipatedByCourt

def article176_1_certificateStatesCorrectKind (actual stated : CourtEmancipationKind) : Prop :=
  stated = actual

def article177_tutorshipPurposes
    (minorsInterest protectsPerson administersPatrimony securesCivilRightsExercise : Prop) : Prop :=
  minorsInterest ∧ protectsPerson ∧ administersPatrimony ∧ securesCivilRightsExercise

inductive MinorTutorshipKind where
  | legal | suppletive | dative

inductive MinorTutorDesignationSource where
  | law | authorizedParent | court

def article178_designationSourceFitsKind : MinorTutorshipKind → MinorTutorDesignationSource → Prop
  | .legal, .law | .suppletive, .authorizedParent | .dative, .authorizedParent | .dative, .court =>
    True
  | _, _ => False

def article179_eligibleForPersonalOffice
    (naturalPerson fullExerciseOfCivilRights ableToAssumeOffice : Prop) : Prop :=
  naturalPerson ∧ fullExerciseOfCivilRights ∧ ableToAssumeOffice

def article180_dativeTutorshipCompulsionException (noOtherPerson youthProtectionDirector
    publicCurator tutorshipToProperty : Prop) : Prop :=
  noOtherPerson ∧ (youthProtectionDirector ∨ (publicCurator ∧ tutorshipToProperty))

def article181_tutorHeirResponsibilities (tutorshipPassed priorAdministrationAccountable heirAdult
    newTutorAppointed continuesAdministration : Prop) : Prop :=
  ¬ tutorshipPassed ∧ priorAdministrationAccountable ∧
    ((heirAdult ∧ ¬ newTutorAppointed) → continuesAdministration)

def article182_tutorshipAttachedToOffice
    (exercisedByYouthProtectionDirector exercisedByPublicCurator : Prop) : Prop :=
  exercisedByYouthProtectionDirector ∨ exercisedByPublicCurator

inductive Article183Tutor where
  | parent | youthProtectionDirector | personRecommendedByYouthProtectionDirector

def article183_gratuitousServiceDefault (_tutor : Article183Tutor) : Prop := True

def article183_parentPropertyAdministrationRemunerationException
    (administrationOfChildProperty principalOccupation courtFixed councilAdvice : Prop) : Prop :=
  administrationOfChildProperty ∧ principalOccupation ∧ courtFixed ∧ councilAdvice

def article184_dativeTutorRemunerationRequirements
    (setByCourt councilAdvice setByAppointingParent setBySuccessionLiquidator
      liquidatorAuthorized expensesAndRevenueConsidered : Prop) : Prop :=
  expensesAndRevenueConsidered ∧
    ((setByCourt ∧ councilAdvice) ∨ setByAppointingParent ∨
      (setBySuccessionLiquidator ∧ liquidatorAuthorized))

inductive DativeRemunerationCourtTiming where
  | atInstitution | subsequently

def article184_courtMaySetRemunerationAndRenewalTerms
    (_time : DativeRemunerationCourtTiming) : Prop :=
  True

end QuebecLaw.Persons
