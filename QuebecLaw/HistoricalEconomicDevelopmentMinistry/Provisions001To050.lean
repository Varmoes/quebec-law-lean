namespace QuebecLaw.HistoricalEconomicDevelopmentMinistry.Provisions001To050

/-- Independently verify the former provision and its legal applicability to the case. -/
structure HistoricalContext where
  sectionApplies : Nat → Prop

def ministryUnderMinisterDirection (c : HistoricalContext)
    (ministerAppointedUnderExecutivePowerAct : Prop) : Prop :=
  c.sectionApplies 1 ∧ ministerAppointedUnderExecutivePowerAct

def economicDevelopmentMissionMet (c : HistoricalContext)
    (supportsEconomicDevelopmentAndExportTrade encouragesCoordinatedAction : Prop) : Prop :=
  c.sectionApplies 2 ∧ supportsEconomicDevelopmentAndExportTrade ∧ encouragesCoordinatedAction

def economicPolicyResponsibilitiesMet (c : HistoricalContext)
    (formulatesPoliciesWithinAuthority proposesThemToGovernment
     implementsOverseesAndCoordinatesWithConcernedBodies : Prop) : Prop :=
  c.sectionApplies 3 ∧ formulatesPoliciesWithinAuthority ∧ proposesThemToGovernment ∧
    implementsOverseesAndCoordinatesWithConcernedBodies

def assignedMinisterialResponsibilityApplies (c : HistoricalContext)
    (actAssignedOrOtherResponsibilityConferredByGovernment : Prop) : Prop :=
  c.sectionApplies 4 ∧ actAssignedOrOtherResponsibilityConferredByGovernment

def enumeratedDevelopmentFunctionWithinMinisterialScope (c : HistoricalContext)
    (verifiedOperativeFunctionAndApplicableConditions : Prop) : Prop :=
  c.sectionApplies 5 ∧ verifiedOperativeFunctionAndApplicableConditions

inductive MinisterialPower
  | obtainNecessaryInformation
  | enterDomesticAgreement
  | facilitateAgreement
  | enterExternalAgreement
  | conductOrCommissionResearchAndPublishFindings

def ministerialPowerAvailable (c : HistoricalContext) (_power : MinisterialPower)
    (withinMinisterialResponsibilities relevantLegalConditionsMet : Prop) : Prop :=
  c.sectionApplies 6 ∧ withinMinisterialResponsibilities ∧ relevantLegalConditionsMet

def developmentSupportWithinAuthority (c : HistoricalContext)
    (withinMission conditionsSetConsistentlyWithGovernmentGuidelinesAndPolicies
     governmentAuthorizationRequired governmentAuthorized : Prop) : Prop :=
  c.sectionApplies 7 ∧ withinMission ∧ conditionsSetConsistentlyWithGovernmentGuidelinesAndPolicies ∧
    (governmentAuthorizationRequired → governmentAuthorized)

inductive FeeSubject
  | ministerialActOrDocument
  | servicesProvidedByMinister

def ministerMayPrescribeFeeByRegulation (c : HistoricalContext) (_subject : FeeSubject) : Prop :=
  c.sectionApplies 8

inductive ReportTablingTrigger
  | fiscalYearEnd (elapsedMonths : Nat)
  | assemblyResumption (elapsedDays : Nat)

def reportTriggerTimely : ReportTablingTrigger → Prop
  | .fiscalYearEnd months => months ≤ 4
  | .assemblyResumption days => days ≤ 15

def annualManagementReportTabledOnTime (c : HistoricalContext)
    (tabledBeforeNationalAssembly : Prop) (trigger : ReportTablingTrigger) : Prop :=
  c.sectionApplies 9 ∧ tabledBeforeNationalAssembly ∧ reportTriggerTimely trigger

def deputyMinisterAppointmentComplies (c : HistoricalContext)
    (governmentAppointed underPublicServiceAct : Prop) : Prop :=
  c.sectionApplies 10 ∧ governmentAppointed ∧ underPublicServiceAct

def deputyMinisterAdministrationComplies (c : HistoricalContext)
    (administersUnderMinisterDirection carriesOutOtherAssignedFunctions : Prop) : Prop :=
  c.sectionApplies 11 ∧ administersUnderMinisterDirection ∧ carriesOutOtherAssignedFunctions

def deputyMinisterHasMinisterAuthority (c : HistoricalContext)
    (performingDeputyMinisterialFunction : Prop) : Prop :=
  c.sectionApplies 12 ∧ performingDeputyMinisterialFunction

def deputyMinisterDelegationComplies (c : HistoricalContext)
    (inWriting specifiedFunctionUnderAct delegatePublicServantOrPositionHolder : Prop) : Prop :=
  c.sectionApplies 13 ∧ inWriting ∧ specifiedFunctionUnderAct ∧
    delegatePublicServantOrPositionHolder

def deputyMinisterSubdelegationComplies (c : HistoricalContext)
    (instrumentAuthorizesSpecifiedFunctions identifiesPublicServantOrPositionHolder : Prop) :
    Prop :=
  c.sectionApplies 13 ∧ instrumentAuthorizesSpecifiedFunctions ∧
    identifiesPublicServantOrPositionHolder

def departmentalStaffingRequirementsMet (c : HistoricalContext)
    (appointmentsComplyWithPublicServiceAct ministerDeterminesDutiesNotOtherwiseFixed : Prop) :
    Prop :=
  c.sectionApplies 14 ∧ appointmentsComplyWithPublicServiceAct ∧
    ministerDeterminesDutiesNotOtherwiseFixed

def departmentalDocumentGivenAuthority (c : HistoricalContext)
    (emanatesFromDepartment signedByMinisterOrDeputy : Prop) : Prop :=
  c.sectionApplies 15 ∧ emanatesFromDepartment ∧ signedByMinisterOrDeputy

def documentMayBindMinister (c : HistoricalContext)
    (signedByMinisterOrDeputy signedByStaffOrPositionHolder withinGovernmentScope : Prop) : Prop :=
  c.sectionApplies 15 ∧
    (signedByMinisterOrDeputy ∨ (signedByStaffOrPositionHolder ∧ withinGovernmentScope))

def automatedOrElectronicSignaturePermitted (c : HistoricalContext)
    (governmentAllowed governmentConditionsMet : Prop) : Prop :=
  c.sectionApplies 16 ∧ governmentAllowed ∧ governmentConditionsMet

def signatureFacsimileAuthentic (c : HistoricalContext)
    (governmentAllowed governmentConditionsMet ministerAuthorizedCountersignatorySigned : Prop) :
    Prop :=
  c.sectionApplies 16 ∧ governmentAllowed ∧ governmentConditionsMet ∧
    ministerAuthorizedCountersignatorySigned

def documentOrCopyAuthentic (c : HistoricalContext)
    (departmentalProvenanceOrRecord signedOrCertifiedTrueBySection15Person : Prop) : Prop :=
  c.sectionApplies 17 ∧ departmentalProvenanceOrRecord ∧ signedOrCertifiedTrueBySection15Person

def digitalTranscriptionIsProofOfContents (c : HistoricalContext)
    (intelligibleTranscriptionOfDataStoredByDepartment certifiedBySection15Person : Prop) : Prop :=
  c.sectionApplies 18 ∧ intelligibleTranscriptionOfDataStoredByDepartment ∧
    certifiedBySection15Person

end QuebecLaw.HistoricalEconomicDevelopmentMinistry.Provisions001To050
