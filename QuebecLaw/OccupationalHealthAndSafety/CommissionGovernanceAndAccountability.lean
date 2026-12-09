namespace QuebecLaw.OccupationalHealthAndSafety

/-- S-2.1, s. 154. -/
def commissionBoardChairDutiesMet (presidedOverMeetings ensuredProperOperation : Bool) : Bool :=
  presidedOverMeetings && ensuredProperOperation

inductive ActingCommissionOffice where
  | boardChair | presidentAndCEO | viceChair | other
  deriving DecidableEq, Repr

/-- S-2.1, s. 155. The replacement lasts only while the officeholder is absent or unable. -/
def ministerMustAppointActingCommissionOfficer (office : ActingCommissionOffice)
    (absentOrUnableToAct : Bool) : Bool :=
  office != .other && absentOrUnableToAct

/-- S-2.1, s. 155.1. -/
def requiredCommissionBoardCommitteesInPlace
    (governanceAndEthics audit humanResources auditChairedByBoardChair
      compositionAndFunctionsFollowBylaws : Bool) : Bool :=
  governanceAndEthics && audit && humanResources && auditChairedByBoardChair &&
    compositionAndFunctionsFollowBylaws

/-- S-2.1, s. 156. Each representative comes from and is designated by the corresponding group. -/
def commissionExecutiveCommitteeCompositionMet
    (boardChair workerBoardRepresentativeDesignatedByWorkerRepresentatives
      employerBoardRepresentativeDesignatedByEmployerRepresentatives : Bool) : Bool :=
  boardChair && workerBoardRepresentativeDesignatedByWorkerRepresentatives &&
    employerBoardRepresentativeDesignatedByEmployerRepresentatives

/-- S-2.1, s. 156.1. -/
def adaptedStateEnterpriseGovernanceRuleApplies
    (section10Or11 section36Through39_3 : Bool) : Bool :=
  section10Or11 || section36Through39_3

/-- S-2.1, s. 157. -/
def commissionOfficerAppointmentCompliant (appointedAsPublicServiceActProvides : Bool) : Bool :=
  appointedAsPublicServiceActProvides

/-- S-2.1, s. 158.1. Copies are to be available at regional offices on request. -/
def commissionMustProvideRegionalResolutionCopy (boardResolution requested : Bool) : Bool :=
  boardResolution && requested

/-- S-2.1, s. 159. -/
def writtenCommissionDecisionEquivalentToOrdinarySitting
    (boardOrExecutiveCommitteeDecision signedByAllMembersOfDecidingBody : Bool) : Bool :=
  boardOrExecutiveCommitteeDecision && signedByAllMembersOfDecidingBody

/-- S-2.1, s. 160. -/
def commissionInquiryAuthorized
    (commissionOrDesignee withinJurisdiction forExerciseOfCommissionPowers : Bool) : Bool :=
  commissionOrDesignee && withinJurisdiction && forExerciseOfCommissionPowers

structure CommissionInquiryPowers where
  publicInquiryPowersAndImmunityExceptImprisonment : Bool
  imprisonmentPower : Bool
  deriving DecidableEq, Repr

def commissionInquiryPowers (authorizedCommissionInquiry : Bool) : CommissionInquiryPowers :=
  ⟨authorizedCommissionInquiry, false⟩

def designatedCommissionInquirerDisclosureProhibited
    (designeeObtainedInInquiry inPerformanceOfDuties authorizedByCommissionOrTribunal
      orderedByCoronerExercisingDuties : Bool) : Bool :=
  designeeObtainedInInquiry &&
    !(inPerformanceOfDuties || authorizedByCommissionOrTribunal || orderedByCoronerExercisingDuties)

/-- S-2.1, s. 161. Protected actors' good-faith official acts are immune from suit. -/
def commissionGoodFaithActImmuneFromSuit
    (commissionCommissionerBoardMemberViceChairOrOfficer inExerciseOfFunctions inGoodFaith : Bool) :
    Bool :=
  commissionCommissionerBoardMemberViceChairOrOfficer && inExerciseOfFunctions && inGoodFaith

def payEquityCommissionerInquiryPowers (forInquiry : Bool) : CommissionInquiryPowers :=
  commissionInquiryPowers forInquiry

/-- S-2.1, s. 161.0.1. The decision-making panel and the sitting quorum are separate. -/
def payEquityIndividualDecisionPanelMeetsComposition
    (payEquityViceChair : Bool) (commissioners : Nat) : Bool :=
  payEquityViceChair && (commissioners == 2)

def payEquityCommissionerAppointmentCompliant
    (governmentAppointed consultedBodiesMinisterConsidersRepresentativeOfEmployersEmployeesAndWomen :
      Bool) : Bool :=
  governmentAppointed && consultedBodiesMinisterConsidersRepresentativeOfEmployersEmployeesAndWomen

/-- S-2.1, s. 161.0.2. -/
def payEquityCommissionerTermWithinLimit (years : Nat) : Bool := years ≤ 5

def payEquityCommissionerHoldsOver (termExpired replacementOrReappointment : Bool) : Bool :=
  termExpired && !replacementOrReappointment

/-- S-2.1, ss. 161.0.3–161.0.4. -/
def payEquityCommissionerServiceCompliant (exclusive fullTime : Bool) : Bool :=
  exclusive && fullTime

def payEquityCommissionerEmploymentConditionsSetByGovernment : Bool := true

/-- S-2.1, s. 161.0.5. A two-person sitting meets quorum; specified statutory powers
may be exercised alone by the vice-chair or the vice-chair's designated commissioner. -/
def payEquitySittingHasQuorum (payEquityViceChair : Bool) (commissionersPresent : Nat) : Bool :=
  payEquityViceChair && (1 ≤ commissionersPresent)

def payEquityViceChairHasCastingVote (tieVote : Bool) : Bool := tieVote

def soloPayEquityPowerAuthorized
    (payEquityViceChairOrDesignatedCommissioner powerUnderDivisionIChapterVI : Bool) : Bool :=
  payEquityViceChairOrDesignatedCommissioner && powerUnderDivisionIChapterVI

/-- S-2.1, ss. 161.0.6–161.0.7. -/
def ministerMayAppointInterimPayEquityCommissioner (commissionerAbsentOrUnable : Bool) : Bool :=
  commissionerAbsentOrUnable

def governmentMayAppointAdditionalPayEquityCommissioner
    (necessaryForDispatchOfBusiness consultedPresidentAndCEOAndViceChair : Bool) : Bool :=
  necessaryForDispatchOfBusiness && consultedPresidentAndCEOAndViceChair

def additionalPayEquityCommissionerTermsSetByGovernment
    (appointmentPeriodSet applicableCompensationAndBenefitsSet : Bool) : Bool :=
  appointmentPeriodSet && applicableCompensationAndBenefitsSet

/-- S-2.1, s. 161.1. -/
def commissionServiceStatementCompliant
    (published levelAndQualityObjectives serviceTimeFrame clearNatureAndAccessibility : Bool) :
    Bool :=
  published && levelAndQualityObjectives && serviceTimeFrame && clearNatureAndAccessibility

/-- S-2.1, s. 161.2. -/
def commissionServiceDeliveryDutiesMet
    (knowsClientExpectations simplifiedAsMuchAsPossible encouragesQualityAndStaffCollaboration :
      Bool) : Bool :=
  knowsClientExpectations && simplifiedAsMuchAsPossible && encouragesQualityAndStaffCollaboration

/-- S-2.1, s. 161.3. -/
def commissionStrategicPlanDurationCompliant (monthsCovered : Nat) : Bool := 12 < monthsCovered

/-- S-2.1, s. 161.4. -/
def commissionStrategicPlanContentsCompliant
    (mission contextAndChallenges directionsObjectivesAndInterventions targetedResults
      performanceIndicators : Bool) : Bool :=
  mission && contextAndChallenges && directionsObjectivesAndInterventions && targetedResults &&
    performanceIndicators

/-- S-2.1, s. 161.5. -/
def commissionStrategicPlanTransmissionCompliant
    (commissionSentToMinister ministerTabledInAssembly : Bool) : Bool :=
  commissionSentToMinister && ministerTabledInAssembly

/-- S-2.1, s. 162. Month and day of the annual fiscal period end. -/
def commissionFiscalPeriodEnds : Nat × Nat := (12, 31)

/-- S-2.1, s. 162.1. -/
def commissionPayEquityForecastSubmissionCompliant
    (ceoSubmittedToMinisterForApproval followingFiscalYear prescribedFormContentAndDate
      maintainsPayEquityActivitiesAndMission : Bool) : Bool :=
  ceoSubmittedToMinisterForApproval && followingFiscalYear && prescribedFormContentAndDate &&
    maintainsPayEquityActivitiesAndMission

/-- S-2.1, s. 163. June 30 itself is outside the deadline. -/
def commissionAnnualReportTimely (beforeJune30 : Bool) : Bool := beforeJune30

def commissionAnnualReportContentsCompliant
    (resultsAgainstStrategicObjectives mandates serviceStatement programs personnelChanges
      ceoReliabilityStatementCoveringInformationAndControls : Bool) : Bool :=
  resultsAgainstStrategicObjectives && mandates && serviceStatement && programs && personnelChanges &&
    ceoReliabilityStatementCoveringInformationAndControls

inductive CommissionReportTablingClock where
  | assemblyInSession (withoutDelay : Bool)
  | nextOpeningOrResumption (daysElapsed : Nat)

def commissionAnnualReportTablingTimely : CommissionReportTablingClock → Bool
  | .assemblyInSession withoutDelay => withoutDelay
  | .nextOpeningOrResumption days => days ≤ 15

/-- S-2.1, s. 163.1. -/
def commissionCEOAccountableToAssemblyForAdministrativeManagement : Bool := true

def annualParliamentaryCommissionManagementHearingDue
    (ministerConsidersHearingAppropriate : Bool) : Bool :=
  ministerConsidersHearingAppropriate

def annualParliamentaryCommissionManagementHearingParticipantsMet
    (ministerHeard ceoHearingApplicable ceoHeard : Bool) : Bool :=
  ministerHeard && (!ceoHearingApplicable || ceoHeard)

inductive CommissionManagementReviewSubject where
  | serviceStatementOrAdministrativeStrategicResults
  | equalAccessProgramOrDisabilityHiringPlanResults
  | administrativeMatterWithinCommissionAuthorityNotedByAuditorGeneralOrPublicProtector
  deriving DecidableEq, Repr

/-- S-2.1, s. 164. -/
def commissionMustFurnishInformationToMinister
    (ministerRequiresInformation section174PrecludesDisclosure : Bool) : Bool :=
  ministerRequiresInformation && !section174PrecludesDisclosure

end QuebecLaw.OccupationalHealthAndSafety
