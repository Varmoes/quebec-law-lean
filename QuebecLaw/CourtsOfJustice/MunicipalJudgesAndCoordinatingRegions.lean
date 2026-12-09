namespace QuebecLaw.CourtsOfJustice.MunicipalJudgesAndCoordinatingRegions

/-- Section 181. Government schedule amendment and special 15-day publication procedure. -/
def justiceOfPeaceScheduleAmendmentAvailable
    (governmentRegulation modifiesScheduleIVOrV draftPublished waitingPeriodExpired : Prop) :
    Prop :=
  governmentRegulation ∧ modifiesScheduleIVOrV ∧ draftPublished ∧ waitingPeriodExpired

/-- Section 182. Ex officio clerk powers and deputies in court and local municipal settings. -/
def justiceOfPeaceClerkAuthorized
    (courtOfQuebecClerkOrDeputy justiceFunctionsWithinCourt municipalClerkOrDeputy
    localMunicipalityServed : Prop) : Prop :=
  (courtOfQuebecClerkOrDeputy ∧ justiceFunctionsWithinCourt) ∨ (municipalClerkOrDeputy ∧
    localMunicipalityServed)

/-- Section 183. Government commission during good behaviour, adapted appointment provisions and chief municipal judge substitution. -/
def municipalJudicialAppointmentComplies
    (governmentAppointment greatSealCommission goodBehaviour adaptedProvisionsComplied : Prop) :
    Prop :=
  governmentAppointment ∧ greatSealCommission ∧ goodBehaviour ∧ adaptedProvisionsComplied

/-- Section 184. Schedule II oath before chief municipal judge and taking office. -/
def municipalOathComplies
    (scheduleIIOath beforeTakingOffice beforeChiefMunicipalJudge : Prop) : Prop :=
  scheduleIIOath ∧ beforeTakingOffice ∧ beforeChiefMunicipalJudge

/-- Section 185. Province-wide jurisdiction irrespective of main assignment and separate federal justice-of-peace rule. -/
def municipalJudgeHasJurisdiction
    (municipalCourtMatter matterInQuebec : Prop) : Prop :=
  municipalCourtMatter ∧ matterInQuebec

/-- Section 186. Notice states primary court and residence. -/
def municipalAppointmentNoticeComplies
    (mainMunicipalCourtSpecified placeOfResidenceSpecified : Prop) : Prop :=
  mainMunicipalCourtSpecified ∧ placeOfResidenceSpecified

/-- Section 187. Government may change notice only after recommendation and expiry without appeal or confirmation on appeal. -/
def assignmentOrResidenceChangeAvailable
    (chiefMunicipalJudgeRecommended appealFiled deadlineExpired recommendationConfirmed : Prop)
    : Prop :=
  chiefMunicipalJudgeRecommended ∧ ((¬ appealFiled ∧ deadlineExpired) ∨ (appealFiled ∧
    recommendationConfirmed))

/-- Section 188. Consent or circumstances warrant plus hearing opportunity. -/
def appointmentChangeRecommendationAvailable
    (judgeConsents chiefConsidersCircumstancesRequire opportunityToPresentViews : Prop) : Prop
    :=
  judgeConsents ∨ (chiefConsidersCircumstancesRequire ∧ opportunityToPresentViews)

/-- Section 189. Chief municipal judge gives notice and judge may appeal in 15 days to confirm or quash. -/
def appointmentChangeAppealTimely
    (recommendationNotified appealToJudicialCouncil : Prop) (daysAfterNotification : Nat) : Prop
    :=
  recommendationNotified ∧ appealToJudicialCouncil ∧ daysAfterNotification ≤ 15

/-- Section 190. Chief municipal judge appointed from municipal judges, who are under chief's authority. -/
def chiefMunicipalJudgeAppointmentComplies
    (governmentAppointed fromMunicipalJudges underGreatSeal : Prop) : Prop :=
  governmentAppointed ∧ fromMunicipalJudges ∧ underGreatSeal

/-- Section 191. Five-year nonrenewable term, holdover and separate three-month leave rule. -/
def chiefMunicipalJudgeTermComplies
    (renewed : Prop) (years : Nat) : Prop :=
  years = 5 ∧ ¬ renewed

/-- Section 192. Seven management and oversight heads and separate municipal judges' obligations. -/
def chiefMunicipalJudgeDirectionsComply
    (coordinatesAllocatesAndSupervises considersMunicipalNeeds setsAndEnsuresPolicies
    supervisesRegulations ensuresEthics promotesDevelopmentWithCouncil
    supportsOperationalImprovement : Prop) : Prop :=
  coordinatesAllocatesAndSupervises ∧ considersMunicipalNeeds ∧ setsAndEnsuresPolicies ∧
    supervisesRegulations ∧ ensuresEthics ∧ promotesDevelopmentWithCouncil ∧
    supportsOperationalImprovement

/-- Section 193. Four Schedule VI regions and separate ministerial amendment authority. -/
def coordinatingRegionSchemeComplies
    (usesScheduleVI : Prop) (regions : Nat) : Prop :=
  usesScheduleVI ∧ regions = 4

/-- Section 194. Appointment, three-year term and six-year renewal cap, holdover, temporary replacement and sitting arrangements. -/
def coordinatingJudgeTermComplies
    (appointedByGovernment consultedChief selectedMunicipalJudge : Prop) (termYears totalYears :
    Nat) : Prop :=
  appointedByGovernment ∧ consultedChief ∧ selectedMunicipalJudge ∧ termYears ≤ 3 ∧ totalYears ≤
    6

/-- Section 195. Applicable case scheduling, assignments, support, other functions and continued judging. -/
def coordinatingJudgeFunctionsComply
    (multipleJudgesAssigned allotsCasesAndSchedules assignsJudges supportsChief
    performsOtherChiefAssignedFunctions continuesPuisneSittings : Prop) : Prop :=
  (multipleJudgesAssigned → allotsCasesAndSchedules) ∧ assignsJudges ∧ supportsChief ∧
    performsOtherChiefAssignedFunctions ∧ continuesPuisneSittings

/-- Section 196. At least two reports yearly, specified monthly statistics, and further prompt dispatch to Minister. -/
def coordinatingRegionReportComplies
    (reportedMonthlyBasis toChief completeStatutoryStatistics : Prop) (submissionsPerYear : Nat)
    : Prop :=
  reportedMonthlyBasis ∧ toChief ∧ completeStatutoryStatistics ∧ 2 ≤ submissionsPerYear

/-- Section 197. Discretionary associate role, prescribed term limits, assigned functions and continued judicial sittings. -/
def associateCoordinatingJudgeDesignationComplies
    (governmentDesignated consultedChief selectedMunicipalJudge chiefDeterminesFunctions
    continuesPuisneSittings : Prop) (termYears totalYears : Nat) : Prop :=
  governmentDesignated ∧ consultedChief ∧ selectedMunicipalJudge ∧ chiefDeterminesFunctions ∧
    continuesPuisneSittings ∧ termYears ≤ 3 ∧ totalYears ≤ 6

/-- Section 198. Government appoints municipal judge for absence or inability until resumption or replacement. -/
def coordinatorReplacementRequired
    (coordinatorOrAssociate absentOrUnable resumedOrReplaced : Prop) : Prop :=
  coordinatorOrAssociate ∧ absentOrUnable ∧ ¬ resumedOrReplaced

/-- Section 199. Government order setting salaries, additions and benefits. -/
def municipalRemunerationOrderComplies
    (governmentOrder fixesSalary fixesAdditionalChiefAndCoordinatorPay fixesSocialBenefits :
    Prop) : Prop :=
  governmentOrder ∧ fixesSalary ∧ fixesAdditionalChiefAndCoordinatorPay ∧ fixesSocialBenefits

/-- Section 200. Part VI.4 prerequisite and publication-based commencement with possible earlier or later date. -/
def municipalRemunerationOrderPrerequisite
    (partVI_4Complied : Prop) : Prop :=
  partVI_4Complied

/-- Section 201. Additional pay for duration of temporary replacement. -/
def replacementAdditionalPayEntitlement
    (municipalJudgeDesignatedReplacesAbsentOrUnable coveredOffice
    currentlyHoldsReplacementOffice : Prop) : Prop :=
  municipalJudgeDesignatedReplacesAbsentOrUnable ∧ coveredOffice ∧
    currentlyHoldsReplacementOffice

/-- Section 202. Minister assigns necessary staff to covered offices. -/
def municipalJusticeOfficeStaffingComplies
    (ministerAssignsNecessaryStaffToCoveredOffices : Prop) : Prop :=
  ministerAssignsNecessaryStaffToCoveredOffices

/-- Sections 181 and 193. Draft waiting period uses elapsed days since publication. -/
def scheduleAmendmentWaitingPeriodMet (completeDaysSinceDraftPublication : Nat) : Prop :=
  15 ≤ completeDaysSinceDraftPublication

/-- Sections 181 and 193. A specified later date delays commencement. -/
def scheduleAmendmentEffectiveDate (publicationDate : Nat) (specifiedDate : Option Nat) : Nat :=
  max publicationDate (specifiedDate.getD publicationDate)

/-- Section 185. Ex officio justice-of-the-peace capacity for the applicable federal Act. -/
def municipalJudgeJusticeOfPeaceCapacity (municipalJudge federalActConfersJurisdiction : Prop) :
    Prop :=
  municipalJudge ∧ federalActConfersJurisdiction

/-- Section 191. After expiration, the chief remains in office until replaced. -/
def chiefMunicipalJudgeHoldsOver (termExpired replaced : Prop) : Prop :=
  termExpired ∧ ¬ replaced

/-- Section 191. Three months of paid leave after at least five years, for specified purposes. -/
def chiefMunicipalJudgePaidLeaveAvailable (compatibleLegalStudyResearchOrActivity : Prop)
    (yearsInOffice monthsOfLeave : Nat) : Prop :=
  compatibleLegalStudyResearchOrActivity ∧ 5 ≤ yearsInOffice ∧ monthsOfLeave = 3

/-- Section 192(1). Judges comply with directives and consider the listed operational needs. -/
def municipalJudgeDirectionsComply (honoursOrdersAndDirectives meetsPerformanceObjectives
    takesMunicipalAndCourtUserNeedsIntoAccount : Prop) : Prop :=
  honoursOrdersAndDirectives ∧ meetsPerformanceObjectives ∧ takesMunicipalAndCourtUserNeedsIntoAccount

/-- Section 193. The Minister can amend the Schedule VI regional boundaries by regulation. -/
def regionAmendmentAvailable (ministerialRegulation altersScheduleVI statutoryProcedureComplied :
    Prop) : Prop :=
  ministerialRegulation ∧ altersScheduleVI ∧ statutoryProcedureComplied

/-- Section 194. Government designates a coordinator to substitute while the chief cannot act. -/
def coordinatingJudgeMaySubstituteForChief (governmentDesignated chiefAbsentOrUnable
    chiefResumedOrWasReplaced : Prop) : Prop :=
  governmentDesignated ∧ chiefAbsentOrUnable ∧ ¬ chiefResumedOrWasReplaced

/-- Sections 194 and 195. The assignment factors apply across both classes of assignments. -/
def municipalAssignmentFactorsComply (prioritizesMainCourtOrNearby considersJusticeNeeds
    considersEfficientManagementOfPublicFunds : Prop) : Prop :=
  prioritizesMainCourtOrNearby ∧ considersJusticeNeeds ∧ considersEfficientManagementOfPublicFunds

/-- Section 196. Regional activity report particulars. -/
def regionalReportStatisticsComplete (sittingDaysAndMeanDuration judgesAndSittingsByCourt
    casesHeard backlog : Prop) : Prop :=
  sittingDaysAndMeanDuration ∧ judgesAndSittingsByCourt ∧ casesHeard ∧ backlog

/-- Section 200. A specified date may precede or follow the publication date. -/
def remunerationOrderEffectiveDate (publicationDate : Nat) (specifiedDate : Option Nat) :
    Nat :=
  specifiedDate.getD publicationDate

end QuebecLaw.CourtsOfJustice.MunicipalJudgesAndCoordinatingRegions
