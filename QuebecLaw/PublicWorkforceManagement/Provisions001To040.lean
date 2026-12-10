import Std

namespace QuebecLaw.PublicWorkforceManagement.Provisions001To040

/-- Applicability must be established for the event independently of the archive date. -/
structure Applicability where
  verifiedVersionForEvent : Prop
  verifiedTemporalScope : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedVersionForEvent ∧ a.verifiedTemporalScope

/-- Section 1. Statutory purpose of management and control mechanisms for public-body workforce. -/
def statutoryPurpose (a : Applicability) (strengthensWorkforceManagement providesControlFramework : Prop) : Prop :=
  a.verified ∧ (strengthensWorkforceManagement ∧ providesControlFramework)

/-- Section 2. Government department and covered appointee routes to public body status. -/
def publicBodyDefinitionRoute (a : Applicability) (department governmentOrMinisterAppointee personnelUnderPublicServiceAct : Prop) : Prop :=
  a.verified ∧ (department ∨ (governmentOrMinisterAppointee ∧ personnelUnderPublicServiceAct))

/-- Section 3. Government exemption of a body or class requires Conseil du trésor recommendation. -/
def governmentExemption (a : Applicability) (publicBodyOrClass treasuryBoardRecommendation : Prop) : Prop :=
  a.verified ∧ (publicBodyOrClass ∧ treasuryBoardRecommendation)

/-- Section 4. Ordinary exclusion for specified Assembly and representation institutions, subject to verified special application. -/
def protectedInstitutionScope (a : Applicability) (assembly assemblyAppointeeOrDirectedStaff representationCommission specialApplicationVerified : Prop) : Prop :=
  a.verified ∧ ((assembly ∨ assemblyAppointeeOrDirectedStaff ∨ representationCommission) ∧ ¬ specialApplicationVerified)

/-- Section 5. Periodic staffing level and job-class distribution to responsible minister. -/
def periodicWorkforceReporting (a : Applicability) (coveredBody reportedStaffing reportedByJobClass sentToResponsibleMinister : Prop) : Prop :=
  a.verified ∧ (coveredBody → reportedStaffing ∧ reportedByJobClass ∧ sentToResponsibleMinister)

/-- Section 6. Minister sends report on workforce evolution to Chair of Conseil du trésor. -/
def ministerWorkforceReport (a : Applicability) (responsibleMinister publicBodiesCovered deliveredEvolutionReportToChair : Prop) : Prop :=
  a.verified ∧ (responsibleMinister ∧ publicBodiesCovered → deliveredEvolutionReportToChair)

/-- Section 7. Deferred provision: three-year plan every three years and delivery to minister. -/
def threeYearPlan (a : Applicability) (planLengthYears reportingIntervalYears : Nat) (publiclyCovered planSentToMinister : Prop) (sectionCommencementVerified : Prop) : Prop :=
  a.verified ∧ sectionCommencementVerified ∧ (publiclyCovered ∧ planLengthYears = 3 ∧ reportingIntervalYears = 3 ∧ planSentToMinister)

/-- Section 8. Deferred provision: submit applicable revised plan promptly following Division III measures. -/
def revisedPlanDelivery (a : Applicability) (divisionIIIMeasures planRevisionApplicable promptDeliveryToMinister : Prop) (sectionCommencementVerified : Prop) : Prop :=
  a.verified ∧ sectionCommencementVerified ∧ (divisionIIIMeasures ∧ planRevisionApplicable → promptDeliveryToMinister)

/-- Section 9. Deferred provision: publish workforce plan and any applicable revision. -/
def makePlansPublic (a : Applicability) (ordinaryPlanPublic revisionApplicable revisedPlanPublic : Prop) (sectionCommencementVerified : Prop) : Prop :=
  a.verified ∧ sectionCommencementVerified ∧ (ordinaryPlanPublic ∧ (revisionApplicable → revisedPlanPublic))

/-- Section 10. Deferred provision: Conseil du trésor exemption from sections 7 and 8. -/
def exemptPlanningObligations (a : Applicability) (eligibleBody treasuryBoardExemption : Prop) (sectionCommencementVerified : Prop) : Prop :=
  a.verified ∧ sectionCommencementVerified ∧ (eligibleBody ∧ treasuryBoardExemption)

/-- Section 11. Division III applies in periods determined by Conseil du trésor. -/
def specifiedControlPeriod (a : Applicability) (periodSpecifiedByTreasuryBoard : Prop) : Prop :=
  a.verified ∧ (periodSpecifiedByTreasuryBoard)

/-- Section 12. Ordinary staffing allotment bucket for bodies under minister outside section 32 second paragraph. -/
def ministerStaffingAssignment (a : Applicability) (underMinister underSection32SecondParagraph : Prop) : Prop :=
  a.verified ∧ (underMinister ∧ ¬ underSection32SecondParagraph)

/-- Section 13. Distribute all or part of staff assigned by Conseil du trésor and inform Chair. -/
def ministerDistributesStaff (a : Applicability) (assigned distributed : Nat) (chairInformed : Prop) : Prop :=
  a.verified ∧ (distributed ≤ assigned ∧ chairInformed)

/-- Section 14. Manage workforce to maintain services provided to public. -/
def servicesMaintained (a : Applicability) (workforceManaged servicesToPublicMaintained : Prop) : Prop :=
  a.verified ∧ (workforceManaged → servicesToPublicMaintained)

/-- Section 15. Prohibition on service contracts circumventing workforce control. -/
def contractingProhibition (a : Applicability) (publicBody serviceContract circumventsWorkforceControls : Prop) : Prop :=
  a.verified ∧ (publicBody ∧ serviceContract ∧ circumventsWorkforceControls)

/-- Section 16. Authorization rule and both statutory exceptions. Does not determine separate approval compliance. -/
def serviceContractAuthorization (a : Applicability) (authorizedByChiefOrDesignee designatedByTreasuryBoard bodyMadeDirective subjectCovered contractorNaturalPerson proprietor treasuryBoardApprovalRequired : Prop) : Prop :=
  a.verified ∧ (authorizedByChiefOrDesignee ∨ (designatedByTreasuryBoard ∧ bodyMadeDirective ∧ subjectCovered ∧ ¬ contractorNaturalPerson) ∨ (contractorNaturalPerson ∧ ¬ proprietor ∧ treasuryBoardApprovalRequired))

/-- Section 17. Contract directive made public no later than thirty days after making. -/
def publishContractDirective (a : Applicability) (daysElapsed : Nat) (directiveMade madePublic : Prop) : Prop :=
  a.verified ∧ (directiveMade → madePublic ∧ daysElapsed ≤ 30)

/-- Section 18. Notify board at first meeting after contract of at least $25,000, outside paragraphs 3 and 4. -/
def notifyBoardOfServiceContract (a : Applicability) (expenditureCents : Nat) (hasBoard inParagraph3Or4 informedAtFirstMeeting : Prop) : Prop :=
  a.verified ∧ (hasBoard ∧ ¬ inParagraph3Or4 ∧ 2500000 ≤ expenditureCents → informedAtFirstMeeting)

/-- Section 19. Send Chair required service-contract information from reference period upon request. -/
def referencePeriodDisclosure (a : Applicability) (chairRequested duringSpecifiedReferencePeriod sentRequiredInformation : Prop) : Prop :=
  a.verified ∧ (chairRequested ∧ duringSpecifiedReferencePeriod → sentRequiredInformation)

/-- Section 20. Annual report on staffing level and distribution by job class. -/
def annualStaffingReport (a : Applicability) (annualReport staffingLevel jobClassDistribution : Prop) : Prop :=
  a.verified ∧ (annualReport ∧ staffingLevel ∧ jobClassDistribution)

/-- Section 21. Report service contracts of at least $25,000 during designated period, at Chair’s intervals. -/
def controlPeriodContractsReport (a : Applicability) (expenditureCents : Nat) (duringSection11Period reportedAtChairIntervals : Prop) : Prop :=
  a.verified ∧ (duringSection11Period ∧ 2500000 ≤ expenditureCents → reportedAtChairIntervals)

/-- Section 22. Minister supervises compliance outside service-contract measures. -/
def ministerialSupervision (a : Applicability) (publicBodyUnderMinister concernsChapterMeasures concernsServiceContracts : Prop) : Prop :=
  a.verified ∧ (publicBodyUnderMinister ∧ concernsChapterMeasures ∧ ¬ concernsServiceContracts)

/-- Section 23. Make necessary material available or send it at authorized request. -/
def provideAuditMaterials (a : Applicability) (auditOngoing requestedByMinisterOrAuditor necessary availableOrTransmitted : Prop) : Prop :=
  a.verified ∧ (auditOngoing ∧ requestedByMinisterOrAuditor ∧ necessary → availableOrTransmitted)

/-- Section 24. Chair may audit compliance with service contract measures. -/
def chairContractAudit (a : Applicability) (publicBodySubjectToDivisionIII contractRules15To19 auditByChair : Prop) : Prop :=
  a.verified ∧ (publicBodySubjectToDivisionIII ∧ contractRules15To19 ∧ auditByChair)

/-- Section 25. Minister informs chief officer of anticipated workforce compliance failure. -/
def anticipatedNoncompliance (a : Applicability) (ministerExpectsDivisionIIIBreach chiefOfficerInformed : Prop) : Prop :=
  a.verified ∧ (ministerExpectsDivisionIIIBreach → chiefOfficerInformed)

/-- Section 26. Selected noncompliance or corrective shortcomings escalation gate. -/
def ministerEscalationCondition (a : Applicability) (workforceNoncompliance excludingServiceContractMeasures unsatisfactoryCorrection : Prop) : Prop :=
  a.verified ∧ ((workforceNoncompliance ∧ excludingServiceContractMeasures) ∨ unsatisfactoryCorrection)

/-- Section 27. Withholding or cancellation for section 26 cases, excluding protected subsidies. -/
def ordinarySubsidyAction (a : Applicability) (caseUnder26 protectedSubsidy : Prop) : Prop :=
  a.verified ∧ (caseUnder26 ∧ ¬ protectedSubsidy)

/-- Section 28. Conseil du trésor may recommend subsidy action of value of contravening service contract. -/
def contractSubsidyRecommendation (a : Applicability) (withholdingOrCancellationCents valueOfContraveningContractCents : Nat) (violationOf15Or16 protectedSubsidy : Prop) : Prop :=
  a.verified ∧ (violationOf15Or16 ∧ ¬ protectedSubsidy ∧ withholdingOrCancellationCents = valueOfContraveningContractCents)

/-- Section 33. Authorized requirements under listed provisions may differ by body. -/
def bodySpecificRequirements (a : Applicability) (withinEnumeratedSections decisionByAuthorizedActor : Prop) : Prop :=
  a.verified ∧ (withinEnumeratedSections ∧ decisionByAuthorizedActor)

/-- Section 34. Sections 14–21 and 24–28 apply with necessary modifications under designated staffing route. -/
def section32Adaptation (a : Applicability) (treasuryBoardStaffingSet underSection32SecondParagraph specifiedControlPeriod verifiedImportedProvision : Prop) : Prop :=
  a.verified ∧ (treasuryBoardStaffingSet ∧ underSection32SecondParagraph ∧ specifiedControlPeriod ∧ verifiedImportedProvision)

/-- Section 35. Special priority of Chapter II and section 38 subject to collective agreements. -/
def statutoryPriority (a : Applicability) (chapterIIOrSection38 contraryInstrument collectiveAgreementControls : Prop) : Prop :=
  a.verified ∧ (chapterIIOrSection38 ∧ contraryInstrument ∧ ¬ collectiveAgreementControls)

/-- Section 36. Initial deemed exemption from Chapter II Division III for specified bodies. -/
def firstApplicationExemption (a : Applicability) (firstSection3Application coveredSchoolBoard antiCorruptionCommissioner paragraph4Body : Prop) : Prop :=
  a.verified ∧ (firstSection3Application ∧ (coveredSchoolBoard ∨ antiCorruptionCommissioner ∨ paragraph4Body))

/-- Section 37. Initial deemed applicability period, using verified Gregorian dates as YYYYMMDD. -/
def firstSpecifiedPeriod (a : Applicability) (dateKey : Nat) : Prop :=
  a.verified ∧ (20150101 ≤ dateKey ∧ dateKey ≤ 20160331)

/-- Section 38. Initial quarter ceiling based on corresponding 2014 period unless otherwise decided. -/
def initialWorkforceCeiling (a : Applicability) (workforce2015 correspondingWorkforce2014 : Nat) (initialQuarter otherwiseDecided coveredBody : Prop) : Prop :=
  a.verified ∧ (initialQuarter ∧ coveredBody ∧ ¬ otherwiseDecided → workforce2015 ≤ correspondingWorkforce2014)

/-- Section 39. Minister chairing Conseil du trésor administers Act. -/
def ministerResponsibleForAct (a : Applicability) (ministerIsTreasuryBoardChair : Prop) : Prop :=
  a.verified ∧ (ministerIsTreasuryBoardChair)

end QuebecLaw.PublicWorkforceManagement.Provisions001To040
