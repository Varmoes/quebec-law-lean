namespace QuebecLaw.Persons

def article256_adultTutorshipPurposes
    (adultInterest personalProtection patrimonyAdministration civilExerciseSecured
      resultingIncapacitySolelyForAdult : Prop) : Prop :=
  adultInterest ∧ personalProtection ∧ patrimonyAdministration ∧ civilExerciseSecured ∧
    resultingIncapacitySolelyForAdult

def article257_decisionRequirements
    (adultInterest respectsRights safeguardsAutonomy accountsForWishesAndPreferences
      canInform informedWithoutDelay : Prop) : Prop :=
  adultInterest ∧ respectsRights ∧ safeguardsAutonomy ∧ accountsForWishesAndPreferences ∧
    (canInform → informedWithoutDelay)

def article258_representationalIncapacityGround
    (incapableOfSelfCare incapableOfPropertyAdministration qualifyingImpairment : Prop) : Prop :=
  (incapableOfSelfCare ∨ incapableOfPropertyAdministration) ∧ qualifyingImpairment

def article258_prodigalityGround
    (prodigal endangersMarriedOrCivilUnionSpouse endangersMinorChildren : Prop) : Prop :=
  prodigal ∧ (endangersMarriedOrCivilUnionSpouse ∨ endangersMinorChildren)

def article260_tutorResponsibilities
    (courtDecidesOtherwise custodyAndMaintenanceEnsured moralAndMaterialWellBeingEnsured
      considersConditionNeedsFacultiesAndCircumstances : Prop) : Prop :=
  (¬ courtDecidesOtherwise → custodyAndMaintenanceEnsured) ∧
    moralAndMaterialWellBeingEnsured ∧ considersConditionNeedsFacultiesAndCircumstances

def article260_delegatedCareRelationshipDuties
    (Person : Type) (isTutorOrDelegate : Person → Prop)
    (canMaintainRelation maintainsRelation canInvolve involves canInform informs : Person → Prop) :
    Prop :=
  ∀ person, isTutorOrDelegate person →
    (canMaintainRelation person → maintainsRelation person) ∧
    (canInvolve person → involves person) ∧ (canInform person → informs person)

def article261_publicCuratorMayAct (courtAppointed adultNoLongerHasTutor : Prop) : Prop :=
  courtAppointed ∨ adultNoLongerHasTutor

def article263_curatorCustodyException (noOtherPersonCanAssumeCustody courtEntrustsCustody : Prop) :
    Prop :=
  noOtherPersonCanAssumeCustody ∧ courtEntrustsCustody

def article263_curatorProtectionDuty (protectsAdult : Prop) : Prop := protectsAdult

def article263_custodianMayConsent (entrustedWithCustody careRequired reservedByCurator : Prop) :
    Prop :=
  entrustedWithCustody ∧ careRequired ∧ ¬ reservedByCurator

structure CuratorDelegationCandidate where
  adultTreatedInInstitution : Prop
  confirmedNoEmploymentOrDutiesThere : Prop
  circumstancesWarrantException : Prop
  institutionalEmployeeIsSpouseOrCloseRelative : Prop
  administersMonthlyPersonalAllowanceUnderInstructions : Prop

def article264_candidateEligibility (candidate : CuratorDelegationCandidate) : Prop :=
  candidate.adultTreatedInInstitution →
    candidate.confirmedNoEmploymentOrDutiesThere ∨
      (candidate.circumstancesWarrantException ∧
        (candidate.institutionalEmployeeIsSpouseOrCloseRelative ∨
          candidate.administersMonthlyPersonalAllowanceUnderInstructions))

def article264_delegateMayConsent (authorizedByCurator careRequired reservedByCurator : Prop) :
    Prop :=
  authorizedByCurator ∧ careRequired ∧ ¬ reservedByCurator

def article265_annualCustodyAccountRequired (accountRenderedWithinYear : Prop) : Prop :=
  accountRenderedWithinYear

def article265_delegationRevocationGround (conflictOfInterest otherSeriousReason : Prop) : Prop :=
  conflictOfInterest ∨ otherSeriousReason

def article266_minorTutorshipRuleApplies (isMinorTutorshipRule : Prop) (article : Nat) : Prop :=
  isMinorTutorshipRule ∧ article ≠ 217

def article266_meetingInvitationRequired
    (requiredByArticle226 spouse firstDegreeDescendant : Prop) : Prop :=
  requiredByArticle226 ∨ spouse ∨ firstDegreeDescendant

def article267_courtMayReduceMeetingCount
    (institutionOrReviewApplicant impossibilityOfCallingFiveShown : Prop) : Prop :=
  institutionOrReviewApplicant ∧ impossibilityOfCallingFiveShown

def article267_courtMayExcuseMeeting (institutionOrReviewApplicant sufficientEffortShown
    effortWasInVain : Prop) : Prop :=
  institutionOrReviewApplicant ∧ sufficientEffortShown ∧ effortWasInVain

def article268_institutionCriteria
    (incapableOfSelfCare incapableOfPropertyAdministration needsCivilExerciseRepresentation : Prop) :
    Prop :=
  (incapableOfSelfCare ∨ incapableOfPropertyAdministration) ∧ needsCivilExerciseRepresentation

inductive AdultTutorAppointmentScope where
  | person | property | personAndProperty

inductive AdultTutorshipCourtDisposition where
  | tutorship (appointmentScope : AdultTutorAppointmentScope) (replacementTutorAppointed : Bool)
  | temporaryRepresentation

/-- The disposition can differ from the application. Conditions for temporary representation
are determined under its governing provisions. -/
def article268_courtDispositionGround
    (institutionCriteria establishedTemporaryRepresentationCriteria : Prop) :
    AdultTutorshipCourtDisposition → Prop
  | .tutorship _ _ => institutionCriteria
  | .temporaryRepresentation => establishedTemporaryRepresentationCriteria

def article268_1_twoPersonalTutorsPermitted (areAdultsFatherAndMother : Prop) : Prop :=
  areAdultsFatherAndMother

def article268_1_interparentalMandatePermitted
    (bothParentsAppointed mandateForTutorshipActs : Prop) : Prop :=
  bothParentsAppointed ∧ mandateForTutorshipActs

def article268_1_interparentalMandatePresumed
    (bothParentsAppointed concernsTutorshipActs thirdPartyInGoodFaith : Prop) : Prop :=
  bothParentsAppointed ∧ concernsTutorshipActs ∧ thirdPartyInGoodFaith

inductive AdultTutorshipApplicant where
  | adult | spouse | closeRelative | closeConnectionByMarriageOrCivilUnion
  | personShowingSpecialInterest | otherInterestedPerson | designatedMandatary | publicCurator
  | ineligible

def article269_applicantHasStanding : AdultTutorshipApplicant → Prop
  | .ineligible => False
  | _ => True

def article270_institutionReportDuty
    (receivesInstitutionalCareOrServices needsCivilExerciseRepresentation competentUnderGoverningAct
      isolationGround incapacityDurationGround affairsNatureOrStateGround
      noAdequateDesignatedMandataryGround reportToCurator copyToAdult informsClosePerson : Prop) :
    Prop :=
  (receivesInstitutionalCareOrServices ∧ needsCivilExerciseRepresentation ∧
    competentUnderGoverningAct ∧ (isolationGround ∨ incapacityDurationGround ∨
      affairsNatureOrStateGround ∨ noAdequateDesignatedMandataryGround)) →
    reportToCurator ∧ copyToAdult ∧ informsClosePerson

inductive InstitutionReportTopic where
  | medicalAssessmentFromExamination | psychosocialAssessmentFromExamination
  | natureOfIncapacity | faculties | environment | extentOfNeeds | otherCircumstances
  | advisabilityOfTutorship | medicalReassessmentDeadline | psychosocialReassessmentDeadline

def article270_reportContents (Person : Type) (coversTopic : InstitutionReportTopic → Prop)
    (knownQualifiedApplicant named : Person → Prop) : Prop :=
  (∀ topic, coversTopic topic) ∧ (∀ person, knownQualifiedApplicant person → named person)

end QuebecLaw.Persons
