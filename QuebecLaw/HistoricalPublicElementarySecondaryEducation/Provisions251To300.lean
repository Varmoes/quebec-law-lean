namespace QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions251To300

/-- A historical application requires proof of the applicable version and circumstances. -/
structure HistoricalContext where
  applicabilityVerified : Prop

inductive InstructionKind where
  | catholic | protestant | moral
  deriving DecidableEq, Repr

/-- E-8.1, s. 251. Board appointment of a director general. -/
def directorAppointment (context : HistoricalContext) (directorAppointed : Prop) : Prop :=
  context.applicabilityVerified ∧ (directorAppointed)

/-- E-8.1, s. 252. Director general participation if the board appoints an assistant. -/
def assistantSelection (context : HistoricalContext) (assistantAppointed directorParticipated : Prop) : Prop :=
  context.applicabilityVerified ∧ (assistantAppointed → directorParticipated)

/-- E-8.1, s. 253. Assistance and duties delegated in writing. Acting during absence is left open because the English says “may” where the French uses the indicative “exerce”. -/
def assistantDuties (context : HistoricalContext) (assistanceProvided delegatedInWriting delegatedDutyPerformed : Prop) : Prop :=
  context.applicabilityVerified ∧ (assistanceProvided ∧ (delegatedInWriting → delegatedDutyPerformed))

/-- E-8.1, s. 254. Full-time duties and school council membership prohibition within the board's jurisdiction. -/
def directorService (context : HistoricalContext) (fullTime memberOfSchoolCouncilUnderBoard : Prop) : Prop :=
  context.applicabilityVerified ∧ (fullTime ∧ ¬ memberOfSchoolCouncilUnderBoard)

/-- E-8.1, s. 255. Two-thirds affirmative threshold of all commissioners for appointment, dismissal or non-renewal of the director general or full-time assistant. The calling context supplies the covered action and office. -/
def leadershipVoteThreshold (context : HistoricalContext) (affirmativeVotes totalCommissioners : Nat) : Prop :=
  context.applicabilityVerified ∧ (3 * affirmativeVotes ≥ 2 * totalCommissioners)

/-- E-8.1, s. 256. Assistance to council of commissioners and executive committee where applicable. -/
def governingBodyAssistance (context : HistoricalContext) (commissionersAssisted executiveApplies executiveAssisted : Prop) : Prop :=
  context.applicabilityVerified ∧ (commissionersAssisted ∧ (executiveApplies → executiveAssisted))

/-- E-8.1, s. 257. Director's administration, resource management, implementation and assigned duties. Appropriate decision-maker supplied as fact. -/
def directorAdministration (context : HistoricalContext) (dailyAdministration resourcesManaged decisionsImplemented assignedDutiesPerformed : Prop) : Prop :=
  context.applicabilityVerified ∧ (dailyAdministration ∧ resourcesManaged ∧ decisionsImplemented ∧ assignedDutiesPerformed)

/-- E-8.1, s. 258. Account of administration to the applicable governing body. -/
def directorAccountability (context : HistoricalContext) (applicableGoverningBodyReceivedAccount : Prop) : Prop :=
  context.applicabilityVerified ∧ (applicableGoverningBodyReceivedAccount)

/-- E-8.1, s. 259. Territorial service entitlement including eligible people in custody or placement under the named statutes. The placement branch assumes underlying service entitlement. -/
def educationalServiceDuty (context : HistoricalContext) (territorialPopulationEntitled qualifyingPlacementInTerritory entitledServicesProvided : Prop) : Prop :=
  context.applicabilityVerified ∧ ((territorialPopulationEntitled ∨ qualifyingPlacementInTerritory) → entitledServicesProvided)

/-- E-8.1, s. 260. Three-year plan, by-law criteria, list and deeds, public notice and school-year start. -/
def immovablePlanning (context : HistoricalContext) (triennialPlan meetsBylawCriteria schoolListAndDeedsFollowPlan publicNotice deedsEffectiveAtSchoolYearStart : Prop) : Prop :=
  context.applicabilityVerified ∧ (triennialPlan ∧ meetsBylawCriteria ∧ schoolListAndDeedsFollowPlan ∧ publicNotice ∧ deedsEffectiveAtSchoolYearStart)

/-- E-8.1, s. 261. Two organizational routes for adult education and determination of management and operation. -/
def adultEducationAuthority (context : HistoricalContext) (dedicatedSchool existingSection260School managementAndOperationDetermined : Prop) : Prop :=
  context.applicabilityVerified ∧ ((dedicatedSchool ∨ existingSection260School) ∧ managementAndOperationDetermined)

/-- E-8.1, s. 262. Agreement gate for developmental, cognitive learning or instructional services for the territorial population. -/
def educationalServicesAgreement (context : HistoricalContext) (qualifyingSchoolBoardOrPrivateInstitution bylawStandardsMet coveredServicesForTerritorialPopulation : Prop) : Prop :=
  context.applicabilityVerified ∧ (qualifyingSchoolBoardOrPrivateInstitution ∧ bylawStandardsMet ∧ coveredServicesForTerritorialPopulation)

/-- E-8.1, s. 263. Agreement gate for other school purposes, with counterparty eligibility and by-law standards. -/
def otherSchoolPurposeAgreement (context : HistoricalContext) (eligibleCounterparty bylawStandardsMet otherSchoolPurpose : Prop) : Prop :=
  context.applicabilityVerified ∧ (eligibleCounterparty ∧ bylawStandardsMet ∧ otherSchoolPurpose)

/-- E-8.1, s. 264. Fee gate for non-resident attendees or adults in courses that do not lead to a ministerial diploma. -/
def registrationAndTuitionFees (context : HistoricalContext) (ministerialAllocationRulesMet nonResidentAttendingBoardSchool adultInNonDiplomaCourse : Prop) : Prop :=
  context.applicabilityVerified ∧ (ministerialAllocationRulesMet ∧ (nonResidentAttendingBoardSchool ∨ adultInNonDiplomaCourse))

/-- E-8.1, s. 265. Adoption by by-law and commencement on approval by majority of school councils. -/
def consultationProcedureCommencement (context : HistoricalContext) (proceduresAdoptedByBylaw majorityOfSchoolCouncilsApproved : Prop) : Prop :=
  context.applicabilityVerified ∧ (proceduresAdoptedByBylaw ∧ majorityOfSchoolCouncilsApproved)

/-- E-8.1, s. 266. Consultation obligation under either source of topic selection. -/
def consultationOnTopics (context : HistoricalContext) (topicChosenByBoard topicChosenByMajorityOfSchoolCouncils councilsConsulted : Prop) : Prop :=
  context.applicabilityVerified ∧ ((topicChosenByBoard ∨ topicChosenByMajorityOfSchoolCouncils) → councilsConsulted)

/-- E-8.1, s. 267. Information and support for school councils exercising statutory functions. -/
def schoolCouncilSupport (context : HistoricalContext) (informationProvided supportProvided : Prop) : Prop :=
  context.applicabilityVerified ∧ (informationProvided ∧ supportProvided)

/-- E-8.1, s. 268. Written delegation gate with separate majority consent among parents and teachers on the school council. Underlying delegability supplied as fact. -/
def educationalPlanDelegation (context : HistoricalContext) (authorizedFunction delegatedInWriting parentMembersMajority teacherMembersMajority : Prop) : Prop :=
  context.applicabilityVerified ∧ (authorizedFunction ∧ delegatedInWriting ∧ parentMembersMajority ∧ teacherMembersMajority)

/-- E-8.1, s. 269. Notice, then measures following continued noncompliance. Specific substitution decisions remain factual. -/
def remedyCouncilNoncompliance (context : HistoricalContext) (coveredNoncompliance formalNoticeIssued failureToComplyAfterNotice necessaryMeasuresTaken : Prop) : Prop :=
  context.applicabilityVerified ∧ (coveredNoncompliance → formalNoticeIssued ∧ (failureToComplyAfterNotice → necessaryMeasuresTaken))

/-- E-8.1, s. 270. Required information for ministerial duties at specified date and in specified form. Optional nominative disclosures left open. -/
def ministerialInformationDuty (context : HistoricalContext) (requestForMinisterialDuties informationGivenOnSpecifiedDateAndInSpecifiedForm : Prop) : Prop :=
  context.applicabilityVerified ∧ (requestForMinisterialDuties → informationGivenOnSpecifiedDateAndInSpecifiedForm)

/-- E-8.1, s. 271. Annual territorial notice of educational and other services. -/
def annualServiceNotice (context : HistoricalContext) (publicInTerritoryInformedAnnually : Prop) : Prop :=
  context.applicabilityVerified ∧ (publicInTerritoryInformedAnnually)

/-- E-8.1, s. 272. Annual activities report with audit summary and public release. -/
def annualActivitiesReport (context : HistoricalContext) (annualReport auditorSummary publicRelease : Prop) : Prop :=
  context.applicabilityVerified ∧ (annualReport ∧ auditorSummary ∧ publicRelease)

/-- E-8.1, s. 273. Implementation of government school policy and ministerial programs. -/
def policyImplementation (context : HistoricalContext) (governmentSchoolPolicyImplemented ministerialStudyProgramsImplemented : Prop) : Prop :=
  context.applicabilityVerified ∧ (governmentSchoolPolicyImplemented ∧ ministerialStudyProgramsImplemented)

/-- E-8.1, s. 274. Principal request plus either humanitarian grounds or avoidance of serious prejudice for discretionary policy exemption. -/
def pupilPolicyExemption (context : HistoricalContext) (principalRequested humanitarianReason avoidanceOfSeriousPrejudice : Prop) : Prop :=
  context.applicabilityVerified ∧ (principalRequested ∧ (humanitarianReason ∨ avoidanceOfSeriousPrejudice))

/-- E-8.1, s. 275. Board determination of each school's educational services. -/
def schoolServiceAllocation (context : HistoricalContext) (servicesDeterminedForEachSchool : Prop) : Prop :=
  context.applicabilityVerified ∧ (servicesDeterminedForEachSchool)

/-- E-8.1, s. 276. Chosen Catholic, Protestant or moral instruction and official program requirements. -/
def chosenInstruction (context : HistoricalContext) (instructionMatchesChoice achievesOfficialObjectivesAndContent : Prop) : Prop :=
  context.applicabilityVerified ∧ (instructionMatchesChoice ∧ achievesOfficialObjectivesAndContent)

/-- E-8.1, s. 277. School provision of the two specified auxiliary services to the relevant pupil groups. -/
def confessionalAuxiliaryServices (context : HistoricalContext) (catholicPastoralServicesOffered protestantGuidanceServicesOffered : Prop) : Prop :=
  context.applicabilityVerified ∧ (catholicPastoralServicesOffered ∧ protestantGuidanceServicesOffered)

/-- E-8.1, s. 278. Instruction and guidance governed by applicable confessional committee rules. -/
def confessionalCommitteeRules (context : HistoricalContext) (applicableConfessionalCommitteeRulesMet : Prop) : Prop :=
  context.applicabilityVerified ∧ (applicableConfessionalCommitteeRulesMet)

/-- E-8.1, s. 279. Other-denomination instruction gate and compulsory program safeguards. -/
def otherDenominationInstruction (context : HistoricalContext) (councilRequested parentsExpressedWish boardConditionsMet compulsoryObjectivesAndContentEnsured : Prop) : Prop :=
  context.applicabilityVerified ∧ (councilRequested ∧ parentsExpressedWish ∧ boardConditionsMet ∧ compulsoryObjectivesAndContentEnsured)

/-- E-8.1, s. 280. Consultation on recognition or withdrawal on council request. -/
def confessionalStatusConsultation (context : HistoricalContext) (councilRequested parentsConsultedUnderMinisterialRules : Prop) : Prop :=
  context.applicabilityVerified ∧ (councilRequested → parentsConsultedUnderMinisterialRules)

/-- E-8.1, s. 281. Capacity/service criteria and 15-day adoption and commencement lead times. Choice at registration remains open. -/
def enrollmentBylawLeadTime (context : HistoricalContext) (adoptionLeadDays commencementLeadDays : Nat) (criteriaReflectCapacityAndServices : Prop) : Prop :=
  context.applicabilityVerified ∧ (criteriaReflectCapacityAndServices ∧ adoptionLeadDays ≥ 15 ∧ commencementLeadDays ≥ 15)

/-- E-8.1, s. 282. Gate for allocating an immovable to a shared educational plan. Enrollment criteria discretion remains open. -/
def sharedEducationalPlan (context : HistoricalContext) (parentsRequest sharedEducationalPlan : Prop) : Prop :=
  context.applicabilityVerified ∧ (parentsRequest ∧ sharedEducationalPlan)

/-- E-8.1, s. 283. Current choice, preceding-year choice, then moral instruction default. Timing and choice-holder obligations remain open. -/
def registrationInstructionDefault (context : HistoricalContext) (chosen previous : Option InstructionKind) (instruction : InstructionKind) : Prop :=
  context.applicabilityVerified ∧ (instruction = (chosen.orElse (fun _ => previous)).getD .moral)

/-- E-8.1, s. 284. Transfer or expulsion decision gate, hearing opportunity and notice if expelled. -/
def transferOrExpulsion (context : HistoricalContext) (principalRequested justAndSufficientCause pupilAndParentsCouldBeHeard expulsion youthProtectionDirectorInformed : Prop) : Prop :=
  context.applicabilityVerified ∧ (principalRequested ∧ justAndSufficientCause ∧ pupilAndParentsCouldBeHeard ∧ (expulsion → youthProtectionDirectorInformed))

/-- E-8.1, s. 285. Guiding principles for enriched objectives and adapted optional official content. -/
def studyProgramAdaptation (context : HistoricalContext) (guidingPrinciplesDetermined : Prop) : Prop :=
  context.applicabilityVerified ∧ (guidingPrinciplesDetermined)

/-- E-8.1, s. 286. The two elective-program paths, with special needs or policy authorization as applicable. -/
def electiveProgramAuthority (context : HistoricalContext) (unestablishedElective servesSpecialNeeds replacementOfOfficialElective allowedBySchoolPolicy : Prop) : Prop :=
  context.applicabilityVerified ∧ ((unestablishedElective ∧ servesSpecialNeeds) ∨ (replacementOfOfficialElective ∧ allowedBySchoolPolicy))

/-- E-8.1, s. 287. By-law form when adopting criteria for covered instructional methods, equipment, supplies or materials. -/
def instructionalCriteriaBylaw (context : HistoricalContext) (adoptsCoveredCriteria bylawUsed : Prop) : Prop :=
  context.applicabilityVerified ∧ (adoptsCoveredCriteria → bylawUsed)

/-- E-8.1, s. 288. Auxiliary program duty and other-minister exception. Agreement powers remain open. -/
def auxiliaryProgramDuty (context : HistoricalContext) (matterUnderOtherMinister programEstablished : Prop) : Prop :=
  context.applicabilityVerified ∧ (¬ matterUnderOtherMinister → programEstablished)

/-- E-8.1, s. 289. Program duty and consultation with pupil, parents and staff before provision. Inputs for all three consultations refer to the pre-service stage. -/
def specialEducationalServices (context : HistoricalContext) (programForEachSpecialService providesSpecialSupport pupilConsulted parentsConsulted staffConsultedBeforeService : Prop) : Prop :=
  context.applicabilityVerified ∧ (programForEachSpecialService ∧ (providesSpecialSupport → pupilConsulted ∧ parentsConsulted ∧ staffConsultedBeforeService))

/-- E-8.1, s. 290. By-law, advisory committee recommendation and required content categories. Assessment details, weighing and amendment discretion remain open. -/
def specialServicesStandards (context : HistoricalContext) (bylawAdopted committeeRecommended evaluationAndReview integrationAndSupport specializedGroups financialResources : Prop) : Prop :=
  context.applicabilityVerified ∧ (bylawAdopted ∧ committeeRecommended ∧ evaluationAndReview ∧ integrationAndSupport ∧ specializedGroups ∧ financialResources)

/-- E-8.1, s. 291. Subject time, mandatory program content, confessional instruction time and certification. -/
def subjectTimeAndCertification (context : HistoricalContext) (timeSet objectivesAndContentMet prescribedReligiousTimeRespected certificationRulesMet : Prop) : Prop :=
  context.applicabilityVerified ∧ (timeSet ∧ objectivesAndContentMet ∧ prescribedReligiousTimeRespected ∧ certificationRulesMet)

/-- E-8.1, s. 292. School calendar duty. -/
def schoolCalendars (context : HistoricalContext) (calendarsEstablished : Prop) : Prop :=
  context.applicabilityVerified ∧ (calendarsEstablished)

/-- E-8.1, s. 293. Evaluation by-law and administration of uniform ministerial exams. The board's own examinations remain open. -/
def evaluationAndExaminations (context : HistoricalContext) (evaluationBylaw accountsForPolicy uniformExamsImposed uniformExamsAdministered : Prop) : Prop :=
  context.applicabilityVerified ∧ (evaluationBylaw ∧ accountsForPolicy ∧ (uniformExamsImposed → uniformExamsAdministered))

/-- E-8.1, s. 294. Certificate duty for qualifying knowledge acquired outside the usual prescribed route, subject to ministerial criteria. -/
def equivalencyCertificate (context : HistoricalContext) (knowledgeAcquiredOutsidePolicyRoute ministerialConditionsMet certificateIssued : Prop) : Prop :=
  context.applicabilityVerified ∧ (knowledgeAcquiredOutsidePolicyRoute ∧ ministerialConditionsMet → certificateIssued)

/-- E-8.1, s. 295. Placement and promotion rules by by-law subject to official policy. -/
def placementAndPromotionBylaw (context : HistoricalContext) (rulesEstablishedByBylaw schoolPolicyRespected : Prop) : Prop :=
  context.applicabilityVerified ∧ (rulesEstablishedByBylaw ∧ schoolPolicyRespected)

/-- E-8.1, s. 296. Cooperation in covered ministerial assessments. -/
def ministerialAssessmentCooperation (context : HistoricalContext) (coveredPeriodicAssessment boardCollaborated : Prop) : Prop :=
  context.applicabilityVerified ∧ (coveredPeriodicAssessment → boardCollaborated)

/-- E-8.1, s. 297. Participation within competence and encouragement of community use. Agreement discretion remains open. -/
def communityProjectsAndPremises (context : HistoricalContext) (projectInBoardCompetence boardParticipated communityUseEncouraged : Prop) : Prop :=
  context.applicabilityVerified ∧ ((projectInBoardCompetence → boardParticipated) ∧ communityUseEncouraged)

/-- E-8.1, s. 298. Council request and elementary/preschool branches, including premise availability and statutory conformity as facts. -/
def schoolDayCare (context : HistoricalContext) (councilRequested elementaryPupils preschoolPupils preschoolPremisesAvailable compliantDayCareProvided : Prop) : Prop :=
  context.applicabilityVerified ∧ (councilRequested ∧ (elementaryPupils ∨ (preschoolPupils ∧ preschoolPremisesAvailable)) → compliantDayCareProvided)

/-- E-8.1, s. 299. User-parent contribution gate, without fee amount. -/
def dayCareContribution (context : HistoricalContext) (childrenUseDayCare : Prop) : Prop :=
  context.applicabilityVerified ∧ (childrenUseDayCare)

/-- E-8.1, s. 300. Teaching permit requirement and historical s. 37 exception. Board employer status for staff generally remains open. -/
def teacherEngagement (context : HistoricalContext) (teacherHoldsPermit section37Exception : Prop) : Prop :=
  context.applicabilityVerified ∧ (teacherHoldsPermit ∨ section37Exception)

end QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions251To300
