namespace QuebecLaw.HealthSystemGovernance.Provisions191To278

/-- Establish the applicable edition, amendments and commencement independently. -/
def inApplicableEdition (editionVerified scopedRule : Prop) : Prop :=
  editionVerified ∧ scopedRule

/-- G-1.021, s. 190. Equal representation across the four professional councils. -/
def section190 (first second third fourth : Nat) : Prop :=
  first = second ∧ second = third ∧ third = fourth

/-- G-1.021, s. 191. Consult at least one user whose experience the council considers relevant. -/
def section191 (relevantUsersConsulted : Nat) : Prop :=
  1 ≤ relevantUsersConsulted

/-- G-1.021, s. 192. Executive committee drawn from chairs of the referenced councils’ executive committees. -/
def section192 (membersAreChairsOfReferencedCouncils : Prop) : Prop :=
  membersAreChairsOfReferencedCouncils

/-- G-1.021, s. 193. Two expressly permitted topics of interdisciplinary council by-laws. -/
def section193 (bylawConcernsInternalManagement bylawConcernsAdditionalCommittees : Prop) : Prop :=
  bylawConcernsInternalManagement ∨ bylawConcernsAdditionalCommittees

/-- G-1.021, s. 194. Annual accountability to both institution leadership and board. -/
def section194 (annualReportToExecutiveDirector annualReportToInstitutionBoard : Prop) : Prop :=
  annualReportToExecutiveDirector ∧ annualReportToInstitutionBoard

/-- G-1.021, s. 195. Appointment authority and physician qualification for the medical and professional services director. -/
def section195 (appointmentByInstitutionExecutiveDirector appointeePhysician : Prop) : Prop :=
  appointmentByInstitutionExecutiveDirector ∧ appointeePhysician

/-- G-1.021, s. 196. Coordination role under the immediate authority of the institution executive director. -/
def section196 (underExecutiveDirectorAuthority coordinatesCoveredActivities : Prop) : Prop :=
  underExecutiveDirectorAuthority ∧ coordinatesCoveredActivities

/-- G-1.021, s. 197. Resource-use rules must provide for administrative penalties imposed by the director. -/
def section197 (resourceUseRules provideAdministrativePenaltiesImposedByDirector : Prop) : Prop :=
  resourceUseRules → provideAdministrativePenaltiesImposedByDirector

/-- G-1.021, s. 198. Ordinary prohibition on reserving beds via resource-use rules. -/
def section198 (rulesReserveBedsForProfessionalsUsers : Prop) : Prop :=
  ¬ rulesReserveBedsForProfessionalsUsers

/-- G-1.021, s. 199. Sixty days to contest the administrative penalty at the Administrative Tribunal of Québec. -/
def section199 (daysFromNotification : Nat) : Prop :=
  daysFromNotification ≤ 60

/-- G-1.021, s. 200. Prompt notice gateway for designated donation coordination organizations. -/
def section200 (imminentOrRecentDeath potentialDonor directorOrAuthorizedDesignate : Prop) : Prop :=
  imminentOrRecentDeath ∧ potentialDonor ∧ directorOrAuthorizedDesignate

/-- G-1.021, s. 201. Delegated powers within deed limits and profession-specific restrictions. -/
def section201 (assistantAppointedByExecutiveDirector functionRemovedOrRestricted restrictedToPhysician assistantIsPhysician : Prop) : Prop :=
  assistantAppointedByExecutiveDirector ∧ ¬ functionRemovedOrRestricted ∧ (restrictedToPhysician → assistantIsPhysician)

/-- G-1.021, s. 202. Physician assistant may exercise the specified powers despite deed restrictions in covered circumstances. -/
def section202 (assistantIsPhysician caseWithinStatutoryOverride : Prop) : Prop :=
  assistantIsPhysician ∧ caseWithinStatutoryOverride

/-- G-1.021, s. 203. Professional council established in each institution. -/
def section203 (institutionHasProfessionalCouncil : Prop) : Prop :=
  institutionHasProfessionalCouncil

/-- G-1.021, s. 204. Professional council accountability to interdisciplinary council in covered matters. -/
def section204 (matterAssignedByBylaws professionalCouncilAccountableToInterdisciplinaryCouncil : Prop) : Prop :=
  matterAssignedByBylaws ∧ professionalCouncilAccountableToInterdisciplinaryCouncil

/-- G-1.021, s. 205. Professional council accountability to the director in covered matters. -/
def section205 (matterAssignedByBylaws accountabilityToMedicalAndProfessionalDirector : Prop) : Prop :=
  matterAssignedByBylaws ∧ accountabilityToMedicalAndProfessionalDirector

/-- G-1.021, s. 206. Scope of specified responsibilities addressed by the section. -/
def section206 (responsibilityWithinFirstThreeSection205Subparagraphs : Prop) : Prop :=
  responsibilityWithinFirstThreeSection205Subparagraphs

/-- G-1.021, s. 207. Three required committee types of the professional council. -/
def section207 (pharmacologyCommittee actEvaluationCommittees disciplineCommittees : Prop) : Prop :=
  pharmacologyCommittee ∧ actEvaluationCommittees ∧ disciplineCommittees

/-- G-1.021, s. 208. Gateway to special committee treatment of a midwife’s record. -/
def section208 (recordUnderActEvaluationOrDiscipline professionalIsMidwife : Prop) : Prop :=
  recordUnderActEvaluationOrDiscipline ∧ professionalIsMidwife

/-- G-1.021, s. 209. At least four physicians on the professional council executive committee. -/
def section209 (physicians : Nat) : Prop :=
  4 ≤ physicians

/-- G-1.021, s. 210. Professional council by-law powers for internal management and additional committees. -/
def section210 (bylawForInternalManagement bylawForAdditionalCommittees : Prop) : Prop :=
  bylawForInternalManagement ∨ bylawForAdditionalCommittees

/-- G-1.021, s. 211. Access to covered professional council records limited to authorized classes. -/
def section211 (statutorilyCoveredRecord authorizedAccessClass : Prop) : Prop :=
  statutorilyCoveredRecord → authorizedAccessClass

/-- G-1.021, s. 212. Professional council reports annually to both director and board. -/
def section212 (annualReportToMedicalDirector annualReportToInstitutionBoard : Prop) : Prop :=
  annualReportToMedicalDirector ∧ annualReportToInstitutionBoard

/-- G-1.021, s. 213. Gateway for exceptional reassignment by Santé Québec’s chief executive officer. -/
def section213 (exceptionalCircumstances serviceQualityDependsOnTransfer : Prop) : Prop :=
  exceptionalCircumstances ∧ serviceQualityDependsOnTransfer

/-- G-1.021, s. 214. Formation of enumerated clinical departments within the institution. -/
def section214 (departmentListedWithinInstitution : Prop) : Prop :=
  departmentListedWithinInstitution

/-- G-1.021, s. 215. Executive director consults professional council before determining responsible department or service. -/
def section215 (selectsResponsibleDepartmentOrService consultedProfessionalCouncil : Prop) : Prop :=
  selectsResponsibleDepartmentOrService → consultedProfessionalCouncil

/-- G-1.021, s. 216. Head required for each clinical department. -/
def section216 (departmentHasHead : Prop) : Prop :=
  departmentHasHead

/-- G-1.021, s. 217. Appointment and two named consultation requirements. -/
def section217 (appointmentByExecutiveDirector consultedProfessionalCouncil consultedMedicalDirector : Prop) : Prop :=
  appointmentByExecutiveDirector ∧ consultedProfessionalCouncil ∧ consultedMedicalDirector

/-- G-1.021, s. 218. Director’s supervisory role over clinical department heads. -/
def section218 (medicalDirectorDirectsCoordinatesAndSupervisesDepartmentHeads : Prop) : Prop :=
  medicalDirectorDirectsCoordinatesAndSupervisesDepartmentHeads

/-- G-1.021, s. 219. Department head’s statutory functions exercised under immediate medical director authority. -/
def section219 (departmentHead exercisesUnderMedicalDirectorAuthority : Prop) : Prop :=
  departmentHead ∧ exercisesUnderMedicalDirectorAuthority

/-- G-1.021, s. 220. Medical director’s fallback duty to draw up departmental operating rules. -/
def section220 (departmentHeadRefusesOperatingRules departmentHeadSlowToAct : Prop) : Prop :=
  departmentHeadRefusesOperatingRules ∨ departmentHeadSlowToAct

/-- G-1.021, s. 221. Covered clinical-head supervision responsibilities subject to institutional by-laws. -/
def section221 (statutorySupervisionResponsibility governedByBylaws : Prop) : Prop :=
  statutorySupervisionResponsibility ∧ governedByBylaws

/-- G-1.021, s. 222. Professional-practice coverage of care and medication rules. -/
def section222 (careOrMedicationRules coveredProfessionalPractice : Prop) : Prop :=
  careOrMedicationRules ∧ coveredProfessionalPractice

/-- G-1.021, s. 223. Midwife care rules approved by a professional council subcommittee. -/
def section223 (midwifeCareRules approvalByProfessionalCouncilSubcommittee : Prop) : Prop :=
  midwifeCareRules → approvalByProfessionalCouncilSubcommittee

/-- G-1.021, s. 224. Confidentiality and statutory access restriction for specified departmental records. -/
def section224 (recordWithinSection221_1Or2 authorizedClass : Prop) : Prop :=
  recordWithinSection221_1Or2 → authorizedClass

/-- G-1.021, s. 225. Clinical biochemist eligibility for head of biochemistry laboratory service. -/
def section225 (clinicalBiochemist biochemistryLaboratoryHead : Prop) : Prop :=
  clinicalBiochemist ∧ biochemistryLaboratoryHead

/-- G-1.021, s. 226. Service head exercises equivalent powers at service level under departmental authority. -/
def section226 (serviceHead operatesUnderDepartmentHead : Prop) : Prop :=
  serviceHead ∧ operatesUnderDepartmentHead

/-- G-1.021, s. 227. Centralized access management required for covered clinical services. -/
def section227 (specializedOrSuperspecializedServices centralizedAccessManagement : Prop) : Prop :=
  specializedOrSuperspecializedServices → centralizedAccessManagement

/-- G-1.021, s. 228. Applicable access-list entry duty. -/
def section228 (coveredPractitioner userRequiresSpecializedService enteredUnderAccessRules : Prop) : Prop :=
  coveredPractitioner ∧ userRequiresSpecializedService → enteredUnderAccessRules

/-- G-1.021, s. 229. Department head ensures access-rule compliance for specialized services. -/
def section229 (departmentOffersSpecializedServices headResponsibleForAccessRuleCompliance : Prop) : Prop :=
  departmentOffersSpecializedServices → headResponsibleForAccessRuleCompliance

/-- G-1.021, s. 230. Officer designated to oversee compliance with access rules. -/
def section230 (executiveDirectorDesignatesComplianceLead : Prop) : Prop :=
  executiveDirectorDesignatesComplianceLead

/-- G-1.021, s. 231. Routine access management reporting at least quarterly. -/
def section231 (monthsBetweenReports : Nat) : Prop :=
  monthsBetweenReports ≤ 3

/-- G-1.021, s. 232. Minister may determine information for uniform access list management. -/
def section232 (informationForUniformManagement ministerDeterminesInformation : Prop) : Prop :=
  informationForUniformManagement ∧ ministerDeterminesInformation

/-- G-1.021, s. 233. Access standards and appropriate consultation precede the chief executive officer’s intervention. -/
def section233 (relevantAccessStandardsConsidered appropriateConsultationsHeld : Prop) : Prop :=
  relevantAccessStandardsConsidered ∧ appropriateConsultationsHeld

/-- G-1.021, s. 234. Institution medical and dental staffing plan prepared and submitted to Santé Québec. -/
def section234 (institutionExecutiveDrawsUpStaffingPlan submitsToChiefExecutiveOfficer : Prop) : Prop :=
  institutionExecutiveDrawsUpStaffingPlan ∧ submitsToChiefExecutiveOfficer

/-- G-1.021, s. 235. Chief executive officer may approve submitted plan with or without amendment. -/
def section235 (planSubmittedUnder234 chiefExecutiveOfficerApproves : Prop) : Prop :=
  planSubmittedUnder234 ∧ chiefExecutiveOfficerApproves

/-- G-1.021, s. 236. Institution executive director exercises power to appoint these three professions. -/
def section236 (practitionerIsPhysicianDentistOrPharmacist appointedByInstitutionExecutiveDirector : Prop) : Prop :=
  practitionerIsPhysicianDentistOrPharmacist ∧ appointedByInstitutionExecutiveDirector

/-- G-1.021, s. 237. Appointment application submitted to medical and professional services director. -/
def section237 (coveredPractitioner submittedToMedicalDirector : Prop) : Prop :=
  coveredPractitioner ∧ submittedToMedicalDirector

/-- G-1.021, s. 238. Defect in required form or content makes the application inadmissible. -/
def section238 (formCompliant contentCompliant : Prop) : Prop :=
  ¬ formCompliant ∨ ¬ contentCompliant

/-- G-1.021, s. 239. Notice acknowledges receipt and states admissibility. -/
def section239 (acknowledgementSent indicatesAdmissibility : Prop) : Prop :=
  acknowledgementSent ∧ indicatesAdmissibility

/-- G-1.021, s. 240. Clinical department head consulted before notice of admissible application. -/
def section240 (admissibleApplication consultedDepartmentHeadBeforeNotice : Prop) : Prop :=
  admissibleApplication → consultedDepartmentHeadBeforeNotice

/-- G-1.021, s. 241. Director’s transmission duty before executive decision on admissible application. -/
def section241 (admissibleApplication directorTransmittedBeforeRuling : Prop) : Prop :=
  admissibleApplication → directorTransmittedBeforeRuling

/-- G-1.021, s. 242. Distribution among professionals is a decision consideration. -/
def section242 (practitionerDistributionConsideredBeforeRuling : Prop) : Prop :=
  practitionerDistributionConsideredBeforeRuling

/-- G-1.021, s. 243. Statutory grounds constrain refusal of a physician or dentist application. -/
def section243 (applicantPhysicianOrDentist groundsWithinStatutoryScope : Prop) : Prop :=
  applicantPhysicianOrDentist ∧ groundsWithinStatutoryScope

/-- G-1.021, s. 244. Santé Québec chief executive officer authorization before physician or dentist appointment. -/
def section244 (appointingPhysicianOrDentist chiefExecutiveOfficerAuthorized : Prop) : Prop :=
  appointingPhysicianOrDentist → chiefExecutiveOfficerAuthorized

/-- G-1.021, s. 245. Appointment deed states status and privileges. -/
def section245 (appointmentOfPhysicianOrDentist deedSpecifiesStatusAndPrivileges : Prop) : Prop :=
  appointmentOfPhysicianOrDentist → deedSpecifiesStatusAndPrivileges

/-- G-1.021, s. 246. Identifies the professional categories subject to the provision. -/
def section246 (coveredPractitionerOrContractedMidwife : Prop) : Prop :=
  coveredPractitionerOrContractedMidwife

/-- G-1.021, s. 247. Written decision within 90 days of receiving a physician or dentist application. -/
def section247 (daysSinceReceipt : Nat) (decisionInWriting : Prop) : Prop :=
  daysSinceReceipt ≤ 90 ∧ decisionInWriting

/-- G-1.021, s. 248. Practice privileges remain subject to the statutory prerequisites and deed. -/
def section248 (physicianOrDentist exercisesPrivileges meetsStatutoryPracticeConditions : Prop) : Prop :=
  physicianOrDentist ∧ exercisesPrivileges → meetsStatutoryPracticeConditions

/-- G-1.021, s. 249. Staffing overage subject to §250 and noncompliant deed as absolute nullity triggers. -/
def section249 (numberIncreasedBeyondApplicablePlan section250Exception failsSection245 : Prop) : Prop :=
  (numberIncreasedBeyondApplicablePlan ∧ ¬ section250Exception) ∨ failsSection245

/-- G-1.021, s. 250. Exception prevents nullity solely because of an increase in privileges holders. -/
def section250 (deedIncreasesNumber statutoryExceptionEstablished : Prop) : Prop :=
  deedIncreasesNumber ∧ statutoryExceptionEstablished

/-- G-1.021, s. 251. Executive appointee gateway for a pharmacist to practise. -/
def section251 (pharmacist appointedByInstitutionExecutiveDirector : Prop) : Prop :=
  pharmacist ∧ appointedByInstitutionExecutiveDirector

/-- G-1.021, s. 252. Emergency and competent authority prerequisites. -/
def section252 (emergency authorizedDecisionMaker : Prop) : Prop :=
  emergency ∧ authorizedDecisionMaker

/-- G-1.021, s. 253. Covered practitioner must maintain accepted valid liability insurance. -/
def section253 (physicianOrDentist practisingInInstitution validLiabilityInsuranceAccepted : Prop) : Prop :=
  physicianOrDentist ∧ practisingInInstitution → validLiabilityInsuranceAccepted

/-- G-1.021, s. 254. Delegated regulation power for procedure and form. -/
def section254 (governmentRegulation prescribesProcedureOrForm : Prop) : Prop :=
  governmentRegulation ∧ prescribesProcedureOrForm

/-- G-1.021, s. 255. Restriction and prescribed regulation gateway for covered institutional remuneration or benefits. -/
def section255 (physicianWithinInsurancePlan coveredInstitutionActivity benefitAuthorizedByRegulation : Prop) : Prop :=
  physicianWithinInsurancePlan ∧ coveredInstitutionActivity → benefitAuthorizedByRegulation

/-- G-1.021, s. 256. Remuneration provision applies to covered regulated managerial services. -/
def section256 (physicianOrDentist performsRegulatedManagerialFunction : Prop) : Prop :=
  physicianOrDentist ∧ performsRegulatedManagerialFunction

/-- G-1.021, s. 257. At least 60 days’ prior notice under the ordinary cessation rule. -/
def section257 (noticeDays : Nat) : Prop :=
  60 ≤ noticeDays

/-- G-1.021, s. 258. Executive director can authorize no or shorter notice despite §257. -/
def section258 (intendsToCease executiveDirectorAuthorizes : Prop) : Prop :=
  intendsToCease ∧ executiveDirectorAuthorizes

/-- G-1.021, s. 259. Cessation notice failure where statutory authorization is absent. -/
def section259 (noticeDays : Nat) (authorization : Prop) : Prop :=
  noticeDays < 60 ∧ ¬ authorization

/-- G-1.021, s. 260. Executive director’s disciplinary authority for the three regulated professions. -/
def section260 (professionalIsPhysicianDentistOrPharmacist actorIsExecutiveDirector : Prop) : Prop :=
  professionalIsPhysicianDentistOrPharmacist ∧ actorIsExecutiveDirector

/-- G-1.021, s. 261. Advance notice of intended discipline to affected professional. -/
def section261 (intendsDisciplinaryMeasure noticeGivenBeforeMeasure : Prop) : Prop :=
  intendsDisciplinaryMeasure → noticeGivenBeforeMeasure

/-- G-1.021, s. 262. Professional order receives a copy of an imposed disciplinary decision. -/
def section262 (imposesDisciplinaryMeasure communicatesCopyToProfessionalOrder : Prop) : Prop :=
  imposesDisciplinaryMeasure → communicatesCopyToProfessionalOrder

/-- G-1.021, s. 263. Reasoned disciplinary decision limited to statutory grounds. -/
def section263 (decisionGivesReasons groundsEnumerated : Prop) : Prop :=
  decisionGivesReasons ∧ groundsEnumerated

/-- G-1.021, s. 264. Disciplinary officer may submit complaint to the professional council. -/
def section264 (complaintAgainstCoveredPractitioner competentDisciplinaryOfficer : Prop) : Prop :=
  complaintAgainstCoveredPractitioner ∧ competentDisciplinaryOfficer

/-- G-1.021, s. 265. Reprimand and by-law administrative penalty are two listed sanctions. -/
def section265 (reprimand imposedAdministrativePenalty : Prop) : Prop :=
  reprimand ∨ imposedAdministrativePenalty

/-- G-1.021, s. 266. Endpoints of pharmacist disciplinary sanction range. -/
def section266 (reprimand dismissal : Prop) : Prop :=
  reprimand ∨ dismissal

/-- G-1.021, s. 267. Emergency and specified actor prerequisites for emergency discipline action. -/
def section267 (emergency authorizedDecisionMaker : Prop) : Prop :=
  emergency ∧ authorizedDecisionMaker

/-- G-1.021, s. 268. Protection from proceedings for good-faith acts within the specified functions. -/
def section268 (listedActor goodFaith withinStatutoryFunctions : Prop) : Prop :=
  listedActor ∧ goodFaith ∧ withinStatutoryFunctions

/-- G-1.021, s. 269. Application-based renewal excluding privileges based solely on temporary replacement. -/
def section269 (physicianOrDentistApplied soleTemporaryReplacementAppointment : Prop) : Prop :=
  physicianOrDentistApplied ∧ ¬ soleTemporaryReplacementAppointment

/-- G-1.021, s. 270. Director advises executive director of reasons before renewal determination. -/
def section270 (directorInformsExecutiveDirectorOfReasonsBeforeRuling : Prop) : Prop :=
  directorInformsExecutiveDirectorOfReasonsBeforeRuling

/-- G-1.021, s. 271. Renewal refusal requires statutory grounds. -/
def section271 (refusal groundsEnumerated : Prop) : Prop :=
  refusal → groundsEnumerated

/-- G-1.021, s. 272. Renewal period within 12 to 48 months. -/
def section272 (months : Nat) : Prop :=
  12 ≤ months ∧ months ≤ 48

/-- G-1.021, s. 273. Status, privileges or attached obligations may change on renewal. -/
def section273 (atRenewal modifiesStatusPrivilegesOrObligations : Prop) : Prop :=
  atRenewal ∧ modifiesStatusPrivilegesOrObligations

/-- G-1.021, s. 274. Sixty-day Administrative Tribunal deadline for specified notified physician or dentist decisions. -/
def section274 (daysAfterNotice : Nat) (decisionWithinCoveredGrounds : Prop) : Prop :=
  daysAfterNotice ≤ 60 ∧ decisionWithinCoveredGrounds

/-- G-1.021, s. 275. Sixty-day Administrative Tribunal deadline for pharmacist discipline decisions. -/
def section275 (daysAfterNotice : Nat) (disciplinaryDecision : Prop) : Prop :=
  daysAfterNotice ≤ 60 ∧ disciplinaryDecision

/-- G-1.021, s. 276. Institution communication to Santé Québec authorized recipient in the requisite form and intervals. -/
def section276 (communicatedToChiefExecutiveOfficerOrDesignate formAndIntervalCompliant : Prop) : Prop :=
  communicatedToChiefExecutiveOfficerOrDesignate ∧ formAndIntervalCompliant

/-- G-1.021, s. 277. Institution executive director has authority to enter into midwife service contracts. -/
def section277 (midwifeServiceContract madeByInstitutionExecutiveDirector : Prop) : Prop :=
  midwifeServiceContract ∧ madeByInstitutionExecutiveDirector

end QuebecLaw.HealthSystemGovernance.Provisions191To278
