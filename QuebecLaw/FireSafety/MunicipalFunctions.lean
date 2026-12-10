namespace QuebecLaw.FireSafety.MunicipalFunctions

/-- The archived edition and any transitional limits must be verified for the case. -/
structure Context where
  applicableEditionVerified : Prop

inductive OfficerCertificate where
  | nonUrban | officerI | officerII

def officerCertificateRequired (population : Nat) : OfficerCertificate :=
  if population < 5000 then .nonUrban else if population < 25000 then .officerI else .officerII

def officerQualificationComplies (population monthsInRole : Nat)
    (holds : OfficerCertificate → Prop) (training : Prop) : Prop :=
  holds (officerCertificateRequired population) ∨
    (training ∧ monthsInRole ≤ (if population < 25000 then 48 else 24))

/-- Section 1. Director credential bands and 48- or 24-month training limits. -/
def directorQualificationComplies (c : Context) (population monthsInRole : Nat) (holds : OfficerCertificate → Prop) (training : Prop) : Prop :=
  c.applicableEditionVerified ∧ (officerQualificationComplies population monthsInRole holds training)

/-- Section 2. Listed prevention credential or recognized equivalent. -/
def firePreventionInspectorQualified (c : Context) (holdsListedCredential recognizedEquivalent : Prop) : Prop :=
  c.applicableEditionVerified ∧ (holdsListedCredential ∨ recognizedEquivalent)

/-- Section 3. Response or suppression qualification and supervised apprentice exception, with population thresholds. -/
def responseOrSuppressionQualified (c : Context) (population monthsSinceHiring : Nat) (recognizedDiplomaOrSpecialization pompierI pompierII supervisedByQualifiedFirefighter inTraining : Prop) : Prop :=
  c.applicableEditionVerified ∧ (recognizedDiplomaOrSpecialization ∨ (population < 25000 ∧ pompierI) ∨ (25000 ≤ population ∧ population ≤ 200000 ∧ pompierII) ∨ (population ≤ 200000 ∧ supervisedByQualifiedFirefighter ∧ inTraining ∧ monthsSinceHiring ≤ 48))

/-- Section 4. Credential or statutory vocational exception for pumper operator. -/
def pumperOperatorQualified (c : Context) (schoolOperatorCertificate completedSection3VocationalTraining : Prop) : Prop :=
  c.applicableEditionVerified ∧ (schoolOperatorCertificate ∨ completedSection3VocationalTraining)

/-- Section 5. Credential or statutory vocational exception for elevating-device operator. -/
def elevatingDeviceOperatorQualified (c : Context) (schoolOperatorCertificate completedSection3VocationalTraining : Prop) : Prop :=
  c.applicableEditionVerified ∧ (schoolOperatorCertificate ∨ completedSection3VocationalTraining)

/-- Section 6. Credential or statutory vocational exception for extrication function. -/
def extricationWorkerQualified (c : Context) (schoolExtricationCertificate completedSection3VocationalTraining : Prop) : Prop :=
  c.applicableEditionVerified ∧ (schoolExtricationCertificate ∨ completedSection3VocationalTraining)

/-- Section 7. School certificate for determining causes and circumstances. -/
def fireCauseInvestigatorQualified (c : Context) (holdsSchoolFireCauseInvestigationCertificate : Prop) : Prop :=
  c.applicableEditionVerified ∧ (holdsSchoolFireCauseInvestigationCertificate)

/-- Section 8. Officer qualification with small-service certificate alternative and size-limited training window. -/
def responseManagementOfficerQualified (c : Context) (population monthsInRole : Nat) (officerI officerNonUrban inTraining : Prop) : Prop :=
  c.applicableEditionVerified ∧ (officerI ∨ (population < 5000 ∧ officerNonUrban) ∨ (population ≤ 200000 ∧ inTraining ∧ monthsInRole ≤ 48))

/-- Section 9. Chief officer credential bands and 48- or 24-month training limits. -/
def chiefOfficerQualificationComplies (c : Context) (population monthsInRole : Nat) (holds : OfficerCertificate → Prop) (training : Prop) : Prop :=
  c.applicableEditionVerified ∧ (officerQualificationComplies population monthsInRole holds training)

/-- Section 10. Deemed credential upon qualifying historical study completion by cutoff. -/
def historicalTrainingDeemsCredential (c : Context) (listedCourseQualifiesForCredential completedBy1September2005 : Prop) : Prop :=
  c.applicableEditionVerified ∧ (listedCourseQualifiesForCredential ∧ completedBy1September2005)

/-- Section 11. Grandfathering of continuing functions and deemed employment continuity after reorganization. -/
def legacyWorkerMayContinue (c : Context) (withinListedRoleOrEligibilityCategory sameFunction employmentUnchanged deemedUnchangedAfterServiceReorganization : Prop) : Prop :=
  c.applicableEditionVerified ∧ (withinListedRoleOrEligibilityCategory ∧ sameFunction ∧ (employmentUnchanged ∨ deemedUnchangedAfterServiceReorganization))

/-- Section 12. Role-dependent transitional windows for diploma or certificates. -/
def historicalTrainingWindowComplies (c : Context) (startedDuringQualifyingRoleWindow requiresVocationalRescueDiploma : Bool) (monthsSinceStatutoryReferenceDate : Nat) : Prop :=
  c.applicableEditionVerified ∧ (startedDuringQualifyingRoleWindow = true ∧ monthsSinceStatutoryReferenceDate ≤ (if requiresVocationalRescueDiploma then 24 else 48))

/-- Section 13. Use population of largest municipality served by multi-municipality service. -/
def populationForMultiMunicipalityService (c : Context) (servesMultipleMunicipalities : Prop) (servedPopulation largestMemberPopulation : Nat) : Prop :=
  c.applicableEditionVerified ∧ (servesMultipleMunicipalities ∧ servedPopulation = largestMemberPopulation)

/-- Section 14. Two years from population order to satisfy added training requirements. -/
def populationIncreaseTrainingWindow (c : Context) (increaseTriggersAdditionalRequirements : Prop) (monthsSincePopulationOrder : Nat) : Prop :=
  c.applicableEditionVerified ∧ (increaseTriggersAdditionalRequirements ∧ monthsSincePopulationOrder ≤ 24)

/-- Section 15. Revokes the training regulation made by O.C. 1083-98 of August 21, 1998. -/
def predecessorTrainingRegulationRevoked (c : Context) (orderInCouncil year : Nat) : Prop :=
  c.applicableEditionVerified ∧ (orderInCouncil = 1083 ∧ year = 1998)

end QuebecLaw.FireSafety.MunicipalFunctions
