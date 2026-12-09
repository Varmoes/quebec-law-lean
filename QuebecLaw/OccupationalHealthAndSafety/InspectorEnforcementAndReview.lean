namespace QuebecLaw.OccupationalHealthAndSafety

/-- Section 177. The inspector is an officer of the Commission. -/
def occupationalSafetyInspectorAppointmentMeetsSection177
    (appointedUnderPublicServiceAct officerOfCommission : Bool) : Bool :=
  appointedUnderPublicServiceAct && officerOfCommission

/-- Section 178. -/
def commissionOfficerSections160And161ApplyToInspector (appointedUnderSection177 : Bool) :
    Bool :=
  appointedUnderSection177

/-- Sections 179 and 179.1. Entry is in the course of duties and at a reasonable
    hour. The dwelling telework rule additionally requires consent or a valid order. -/
def occupationalSafetyInspectorMayEnterAndInspect
    (performingDuties reasonableHour coveredActivity teleworkInDwelling
      workerConsented validCourtOrderAuthorizesEntry : Bool) : Bool :=
  performingDuties && reasonableHour && coveredActivity &&
    (!teleworkInDwelling || workerConsented || validCourtOrderAuthorizesEntry)

def recordsCustodianMustCommunicateAndFacilitateInspection
    (inspectorActsUnderSection179 booksRegistersOrRecordsOfCoveredPerson
      personHasCustodyPossessionOrControl : Bool) : Bool :=
  inspectorActsUnderSection179 && booksRegistersOrRecordsOfCoveredPerson &&
    personHasCustodyPossessionOrControl

def occupationalSafetyInspectorMustShowCertificate (requested : Bool) : Bool := requested

/-- Section 179.1. Reasonable grounds must concern danger to the worker or a person
    present or nearby, of the type described in the provision. -/
def courtMayAuthorizeTeleworkDwellingInspection
    (quebecCourtJudgeOrPresidingJusticeOfPeace hasLocalJurisdiction
      satisfiedOfReasonableGroundsOfCoveredDanger : Bool) : Bool :=
  quebecCourtJudgeOrPresidingJusticeOfPeace && hasLocalJurisdiction &&
    satisfiedOfReasonableGroundsOfCoveredDanger

inductive OccupationalInspectorPower where
  | investigateCompetentMatter
  | requireInstallationAndEquipmentLayoutPlan
  | takeAnalysisSamplesWithoutCharge
  | testPhotographOrRecordAtWorkplace
  | requireSolidityAttestation
  | installOrRequireWorkplaceMeasurementAndData
  | beAccompaniedInPerformanceOfDuties

/-- Section 180. This identifies enumerated powers as exercised within their own conditions. -/
def inspectorMayExerciseSection180Power
    (_power : OccupationalInspectorPower) (conditionsOfPowerMet : Bool) : Bool :=
  conditionsOfPowerMet

def inspectorSampleHandlingMeetsSection180
    (employerInformed returnAfterAnalysisPossible sampleReturned : Bool) : Bool :=
  employerInformed && (!returnAfterAnalysisPossible || sampleReturned)

def inspectorMayPlaceMeasuringDeviceOnWorker (workerConsentedInWriting : Bool) : Bool :=
  workerConsentedInWriting

/-- Section 181. Ordinary recipients are employer, certified association and
    safety representative. Site recipients are principal contractor, coordinator
    and representative. -/
def inspectorArrivalNoticeMeetsSection181
    (constructionSite ordinaryReasonableNoticeSteps siteRecipientsAdvised : Bool) : Bool :=
  if constructionSite then siteRecipientsAdvised else ordinaryReasonableNoticeSteps

/-- Section 182. -/
def inspectorMayIssueComplianceOrder (considersRemedialOrderAdvisable : Bool) : Bool :=
  considersRemedialOrderAdvisable

inductive OccupationalInspectionFindingsRecipient where
  | employer
  | certifiedAssociation
  | constructionRepresentativeAssociationWithAffiliatedWorkersOnSite
  | jobSiteCommittee
  | healthAndSafetyCommittee
  | coordinator
  | principalContractor
  | representative
  | publicHealthDirector

/-- Section 183. A copy of any remedial order accompanies the findings duty. -/
def inspectorMustCommunicateFindingsAndAnyOrder
    (_recipient : OccupationalInspectionFindingsRecipient) (recipientApplicable : Bool) :
    Bool :=
  recipientApplicable

def employerMustPostRemedialOrderWhenNoCommittee
    (remedialOrderIssued committeeExists : Bool) : Bool :=
  remedialOrderIssued && !committeeExists

/-- Section 184. Intended measures must be communicated promptly to applicable
    statutory recipients, including the inspector. -/
def remedialOrderAddresseeMeetsSection184
    (compliedWithinAppointedTime informedRequiredRecipientsOfSpecificMeasuresPromptly : Bool) :
    Bool :=
  compliedWithinAppointedTime && informedRequiredRecipientsOfSpecificMeasuresPromptly

inductive OccupationalInspectionObstruction where
  | hinderInspectorPerformingDuties
  | misleadOrAttemptByConcealmentOrFalseStatements
  | refuseNameAndAddress
  | neglectToObeyOrderUnderActOrRegulations

/-- Section 185. -/
def occupationalInspectionObstructionProhibited
    (_conduct : OccupationalInspectionObstruction) : Bool :=
  true

/-- Section 186. Seals are available as necessary when the inspector finds danger. -/
def inspectorMaySuspendWorkOrCloseWorkplace
    (considersWorkerHealthSafetyOrPhysicalOrMentalIntegrityEndangered : Bool) : Bool :=
  considersWorkerHealthSafetyOrPhysicalOrMentalIntegrityEndangered

def safetyClosureOrderDocumentationComplies
    (promptWrittenReasons dangerEliminationStepsIndicated
      adaptedSection183CommunicationCompliedWith : Bool) : Bool :=
  promptWrittenReasons && dangerEliminationStepsIndicated &&
    adaptedSection183CommunicationCompliedWith

/-- Section 187. Applies for the duration of suspension or closure. -/
def workersDeemedAtWorkForWagesAndBenefitsDuringSafetyClosure
    (duringWorkSuspensionOrShutdown : Bool) : Bool :=
  duringWorkSuspensionOrShutdown

/-- Section 188. The preservation route concerns an employer, principal contractor
    or owner avoiding destruction or serious deterioration of property. -/
def entryToClosedWorkplaceFitsSection188Exception
    (inspectorAuthorized necessaryWorkToEliminateDanger coveredPreservationActor
      measuresNecessaryToPreventDestructionOrSeriousDeterioration : Bool) : Bool :=
  (inspectorAuthorized && necessaryWorkToEliminateDanger) ||
    (coveredPreservationActor && measuresNecessaryToPreventDestructionOrSeriousDeterioration)

/-- Section 189. Section 183 applies to the authorization with necessary modifications. -/
def closedWorkplaceMayReopenOrSuspendedWorkResume (inspectorAuthorized : Bool) : Bool :=
  inspectorAuthorized

inductive OccupationalProductControlMeasure where
  | ceaseMakingSupplyingSellingLeasingDistributingOrInstalling
  | sealOrConfiscateCoveredObject
  | ceaseActivityThatMayEmitContaminant

/-- Section 190. The order concerns the object or activity implicated in a contravention. -/
def inspectorMayOrderOccupationalProductControl
    (_measure : OccupationalProductControlMeasure) (coveredContravention : Bool) : Bool :=
  coveredContravention

def occupationalProductControlDocumentationComplies
    (writtenReasons applicableConformityStepsIndicated adaptedSection183CommunicationCompliedWith :
      Bool) : Bool :=
  writtenReasons && applicableConformityStepsIndicated && adaptedSection183CommunicationCompliedWith

def prohibitedProductOrContaminantActivityMayResume (inspectorAuthorized : Bool) : Bool :=
  inspectorAuthorized

/-- Section 191. -/
def occupationalSafetyInspectorOrderOrDecisionEffectiveDespiteReview : Bool := true

/-- Section 191.1. The 10-day period runs from notification of the decision. -/
def personMaySeekCommissionReviewOfInspectorOrderOrDecision
    (believesWronged compliesWithIncorporatedReviewRules : Bool) (daysAfterNotification : Nat) :
    Bool :=
  believesWronged && compliesWithIncorporatedReviewRules && decide (daysAfterNotification ≤ 10)

inductive OccupationalInspectorReviewMatter where
  | completeOrPartialWorkplaceClosure
  | exerciseOfRefusalRight
  | other

/-- Section 191.2. -/
def OccupationalInspectorReviewMatter.mustBeReviewedWithPriority :
    OccupationalInspectorReviewMatter → Bool
  | .other => false
  | _ => true

end QuebecLaw.OccupationalHealthAndSafety
