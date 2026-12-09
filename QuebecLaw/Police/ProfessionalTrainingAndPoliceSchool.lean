namespace QuebecLaw.Police

/-- Sections 1–2 distinguish the three fields from the three aspects of training. -/
inductive PoliceWorkField where
  | patrol
  | investigation
  | management
  deriving DecidableEq, Repr

inductive PoliceTrainingAspect where
  | basic
  | advanced
  | inService
  deriving DecidableEq, Repr

def qualifyingProfessionalTraining (specificPreparation isMandatoryForActivity : Prop) : Prop :=
  specificPreparation ∧ isMandatoryForActivity

def coversRequiredPoliceWorkFields (covers : PoliceWorkField → Prop) : Prop :=
  ∀ field, covers field

def policeTrainingAspectSatisfied (aspect : PoliceTrainingAspect)
    (providesBasicSkills upgradesSkills developsSpecialization
      integratesOfficerIntoOwnForce facilitatesWorkWithinForce : Prop) : Prop :=
  match aspect with
  | .basic => providesBasicSkills
  | .advanced => upgradesSkills ∨ developsSpecialization
  | .inService => integratesOfficerIntoOwnForce ∧ facilitatesWorkWithinForce

/-- Sections 3–4. The director is responsible for the plan and its statutory objectives. -/
def policeTrainingPlanEstablished (establishedByForceDirector : Prop) : Prop :=
  establishedByForceDirector

structure PoliceTrainingObjectives where
  updatesKnowledgeAndAssignedSkills : Prop
  proposesCareerPathsBasedOnInterestsAndForceNeeds : Prop
  plansContinuedBasicTrainingForInvestigationAndManagement : Prop
  identifiesSpecializationOrFieldChangeCandidates : Prop
  definesAdvancedAndInServiceNeeds : Prop

def PoliceTrainingObjectives.satisfied (plan : PoliceTrainingObjectives) : Prop :=
  plan.updatesKnowledgeAndAssignedSkills ∧ plan.proposesCareerPathsBasedOnInterestsAndForceNeeds ∧
    plan.plansContinuedBasicTrainingForInvestigationAndManagement ∧
    plan.identifiesSpecializationOrFieldChangeCandidates ∧ plan.definesAdvancedAndInServiceNeeds

/-- Section 6. Supply both dates on the same timeline, with the applicable April 1 date. -/
def policeTrainingPlanAnnualFiling (filed applicableAprilFirst : Nat)
    (updatedAnnually forwardedToSchool usesRequiredForm includesPriorYearResults : Prop) : Prop :=
  filed ≤ applicableAprilFirst ∧ updatedAnnually ∧ forwardedToSchool ∧
    usesRequiredForm ∧ includesPriorYearResults

/-- Sections 7–8. The school is its own legal person and a government mandatary. -/
inductive PoliceSchoolCapacity where
  | legalPerson
  | governmentMandatary
  deriving DecidableEq, Repr

def policeSchoolEstablishedName : String := "École nationale de police du Québec"

def policeSchoolBindsOnlyItself (actsInOwnName : Prop) : Prop :=
  actsInOwnName

def policeSchoolPropertySubjectToExecution (propertyOfSchool enforcingSchoolObligation : Prop) :
    Prop :=
  propertyOfSchool ∧ enforcingSchoolObligation

/-- Section 9. The Gazette notice is also required when the head office moves. -/
def policeSchoolHeadOfficeRequirements (placeDeterminedByGovernment
    locationOrRelocationNoticePublishedInGazette : Prop) : Prop :=
  placeDeterminedByGovernment ∧ locationOrRelocationNoticePublishedInGazette

/-- Section 10. The college police technology exception concerns the basic training
that gives access to the three areas of work. -/
def policeSchoolBasicTrainingExclusive (basicTrainingGivesAccess
    withinCollegeDiplomaOrAttestationInPoliceTechnology : Prop) : Prop :=
  basicTrainingGivesAccess ∧ ¬ withinCollegeDiplomaOrAttestationInPoliceTechnology

def policeSchoolTrainingMission (ensuresRelevanceQualityAndCoherence offersAdvanced conductsResearch
    offersInServiceMeetingForceNeeds universityConsultationAppropriate universitiesConsulted :
    Prop) : Prop :=
  ensuresRelevanceQualityAndCoherence ∧ offersAdvanced ∧ conductsResearch ∧
    offersInServiceMeetingForceNeeds ∧ (universityConsultationAppropriate → universitiesConsulted)

/-- Section 11. A qualifying mandate is by agreement and states applicable standards. -/
def policeSchoolCourseMandateAllowed (agreement eligibleInstitutionOrPoliceForce
    developmentOrTeaching validationStandardsApplicable agreementStatesValidationStandards :
    Prop) : Prop :=
  agreement ∧ eligibleInstitutionOrPoliceForce ∧ developmentOrTeaching ∧
    (validationStandardsApplicable → agreementStatesValidationStandards)

def policeSchoolExternalTrainingApprovalAllowed (developedOutsideSchool
    eligibleForProgramIntegrationOrAccreditation : Prop) : Prop :=
  developedOutsideSchool ∧ eligibleForProgramIntegrationOrAccreditation

def policeSchoolMissionAgreementAllowed (eligibleResearchExpertOrInstitution
    considersRelevantToMission : Prop) : Prop :=
  eligibleResearchExpertOrInstitution ∧ considersRelevantToMission

/-- Sections 12–13. The functions and the statutory gate on international agreements
are tracked separately. -/
def policeSchoolAdviceAndResearch (advisesForcesAndRepresentativeAssociations
    encouragesInstitutionalCooperation keepsMinisterInformed conductsOrCommissionsRelevantResearch
    publishesAndDisseminatesResults : Prop) : Prop :=
  advisesForcesAndRepresentativeAssociations ∧ encouragesInstitutionalCooperation ∧
    keepsMinisterInformed ∧ conductsOrCommissionsRelevantResearch ∧ publishesAndDisseminatesResults

def policeSchoolExternalExchangeFunctions (supportsAndPlansExchangesOutsideQuebec
    encouragesQuebecSpecialistParticipation : Prop) : Prop :=
  supportsAndPlansExchangesOutsideQuebec ∧ encouragesQuebecSpecialistParticipation

def policeSchoolExternalAgreementAllowed (eligibleGovernmentDepartmentAgencyOrInternationalBody
    applicableLegislationMet : Prop) : Prop :=
  eligibleGovernmentDepartmentAgencyOrInternationalBody ∧ applicableLegislationMet

/-- Section 14. An approved guideline takes effect on approval; resumption is the
tabling anchor when the National Assembly is not sitting. -/
def policeSchoolMinisterialMandateAllowed (withinSchoolMission : Prop) : Prop :=
  withinSchoolMission

def policeSchoolGuidelineInForce (approvalDay : Option Nat) (currentDay : Nat)
    (boardConsulted : Prop) : Prop :=
  boardConsulted ∧ ∃ day, approvalDay = some day ∧ day ≤ currentDay

def policeSchoolGuidelineTablingDeadline (approvalDay : Nat)
    (resumptionIfAssemblyNotSitting : Option Nat) : Nat :=
  resumptionIfAssemblyNotSitting.getD approvalDay + 15

/-- Section 15. Postsecondary program authorization and request-based training
have distinct gates. -/
def policeSchoolPostsecondaryProgramAllowed (higherEducationMinisterAuthorized
    publicSecurityMinisterAuthorized jointlyAuthorized conditionsMet : Prop) : Prop :=
  higherEducationMinisterAuthorized ∧ publicSecurityMinisterAuthorized ∧ jointlyAuthorized ∧
    conditionsMet

def policeSchoolRequestedTrainingAllowed (withinMission personOrGroupRequested : Prop) : Prop :=
  withinMission ∧ personOrGroupRequested

/-- Section 16. The school must establish standards by by-law and keep registers. -/
structure PoliceSchoolBylawSubjects where
  professionalActivities : Prop
  externalApproval : Prop
  admissions : Prop
  teaching : Prop
  examinations : Prop
  certificatesAndDiplomas : Prop
  equivalences : Prop
  patrolMedicalRequirements : Prop
  patrolPhysicalConditionRequirements : Prop

def PoliceSchoolBylawSubjects.complete (s : PoliceSchoolBylawSubjects) : Prop :=
  s.professionalActivities ∧ s.externalApproval ∧ s.admissions ∧ s.teaching ∧ s.examinations ∧
    s.certificatesAndDiplomas ∧ s.equivalences ∧ s.patrolMedicalRequirements ∧
    s.patrolPhysicalConditionRequirements

def policeSchoolRegistersComply (keptInMannerDeterminedByBylaws : Prop) : Prop :=
  keptInMannerDeterminedByBylaws

/-- Sections 17–18. Lodging is permitted for students. A 15-person board includes
the board chair and executive director. -/
def policeSchoolLodgingAllowed (recipientIsStudent : Prop) : Prop :=
  recipientIsStudent

def policeSchoolBoardComposition (memberCount : Nat)
    (allGovernmentAppointed includesChair includesExecutiveDirector : Prop) : Prop :=
  memberCount = 15 ∧ allGovernmentAppointed ∧ includesChair ∧ includesExecutiveDirector

end QuebecLaw.Police
