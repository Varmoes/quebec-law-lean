namespace QuebecLaw.IndustrialAccidents

def section273EmployerAssociationMayExerciseRights
    (employerNamedOnSection272FormDisappeared associationGroupsSimilarEconomicActivities
      concernsClaimForWhichFormCompleted : Bool) : Bool :=
  employerNamedOnSection272FormDisappeared && associationGroupsSimilarEconomicActivities &&
    concernsClaimForWhichFormCompleted

def section274WorkerMustNotifyEmployerWithoutDelay
    (treatingProfessionalInformedOfConsolidationDateAndPresenceOrAbsenceOfLimitations : Bool) : Bool :=
  treatingProfessionalInformedOfConsolidationDateAndPresenceOrAbsenceOfLimitations

def section274WorkerMustAlsoNotifyConstructionCommissionWithoutDelay
    (workerNoticeTriggered coveredByChapterSevenDivisionTwo : Bool) : Bool :=
  workerNoticeTriggered && coveredByChapterSevenDivisionTwo

def section275EmployerMustNotifyCommissionWithoutDelay
    (receivedSection274Information reinstatedWorkerInSameOrEquivalentWork : Bool) : Bool :=
  receivedSection274Information && reinstatedWorkerInSameOrEquivalentWork

def section276WorkerMustNotifyCommissionWithoutDelay
    (reinstatedInSameOrEquivalentWork : Bool) : Bool :=
  reinstatedInSameOrEquivalentWork

inductive ReinstatementNotificationActor where
  | employerUnderSection275
  | workerUnderSection276

def section277AdditionalConstructionCommissionNoticeRequired
    (_actor : ReinstatementNotificationActor)
    (noticeTriggeredUnderApplicableSection workerCoveredByChapterSevenDivisionTwo : Bool) : Bool :=
  noticeTriggeredUnderApplicableSection && workerCoveredByChapterSevenDivisionTwo

def section278BeneficiaryMustNotifyCommissionWithoutDelay
    (beneficiary situationChanged changeCouldAffectStatutoryRightOrIndemnityAmount : Bool) :
    Bool :=
  beneficiary && situationChanged && changeCouldAffectStatutoryRightOrIndemnityAmount

inductive WorkerClaimRepresentationRoute where
  | assistanceWithNotification
  | assistanceWithClaim
  | mandateToGiveNotification
  | mandateToMakeClaim

def section279RepresentativeMayAssistOrAct (_route : WorkerClaimRepresentationRoute)
    (workerRequestedAssistanceOrGaveMandateForChapterProcess : Bool) : Bool :=
  workerRequestedAssistanceOrGaveMandateForChapterProcess

def section280AccidentMustBeEntered
    (workAccidentInEstablishment causesInabilityBeyondDayInjuryAppeared : Bool) : Bool :=
  workAccidentInEstablishment && !causesInabilityBeyondDayInjuryAppeared

def section280EmployerMustPresentRegisterForSignature
    (incidentQualifiesForRegister : Bool) : Bool :=
  incidentQualifiesForRegister

def section280PrescribedFirstAidRegisterMayBeUsed
    (isPrescribedFirstAidAndEmergencyMedicalServiceRegister : Bool) : Bool :=
  isPrescribedFirstAidAndEmergencyMedicalServiceRegister

inductive AccidentRegisterRequest where
  | commissionAccessOrCopy
  | representativeUnionAccessOrCopy
  | workerPersonalExtract
  | workerRepresentativePersonalExtract

def section280EmployerMustProvideRequestedAccessOrCopy (_request : AccidentRegisterRequest)
    (qualifyingRequestReceived : Bool) : Bool :=
  qualifyingRequestReceived

def section280_1SupplierDefinitionSatisfied
    (personOrEnterprise providesCoveredGoodsOrServicesDirectlyOrIndirectlyToBeneficiary
      paidByRamqUnderSection196 commissionPaymentRequiredWhereActProvides : Bool) : Bool :=
  personOrEnterprise && providesCoveredGoodsOrServicesDirectlyOrIndirectlyToBeneficiary &&
    !paidByRamqUnderSection196 && commissionPaymentRequiredWhereActProvides

def section280_2SupplierMustObtainAuthorization (wishesToBeSupplier : Bool) : Bool :=
  wishesToBeSupplier

def section280_2AuthorizationApplicationComplete
    (filedWithCommission onPrescribedForm prescribedInformationAndDocumentsIncluded : Bool) : Bool :=
  filedWithCommission && onPrescribedForm && prescribedInformationAndDocumentsIncluded

def section280_3CommissionMustRefuse (regulatoryConditionsMet : Bool) : Bool :=
  !regulatoryConditionsMet

def section280_4CommissionMayRequestCorrections
    (beforeRefusal necessaryApplicationCorrections deadlineSpecified : Bool) : Bool :=
  beforeRefusal && necessaryApplicationCorrections && deadlineSpecified

/-- Formal validity is separate from temporary exclusion under section 280.6. -/
def section280_5AuthorizationRemainsValid
    (authorizationIssued revoked cancelledAtSuppliersRequest : Bool) : Bool :=
  authorizationIssued && !revoked && !cancelledAtSuppliersRequest

def section280_5CancellationApplicationProper
    (bySupplier filedWithCommission onPrescribedForm : Bool) : Bool :=
  bySupplier && filedWithCommission && onPrescribedForm

def section280_6SuspensionGroundEstablished (failsRegulatoryConditions : Bool) : Bool :=
  failsRegulatoryConditions

def section280_6SuspensionDurationMonths (suspendedInPrecedingFiveYears : Bool) : Nat :=
  if suspendedInPrecedingFiveYears then 12 else 6

def section280_6ExcludedFromAuthorizedList (withinSuspensionPeriod : Bool) : Bool :=
  withinSuspensionPeriod

def section280_6PaymentAndRecoveryBarred
    (goodsOrServicesProvidedDuringSuspension : Bool) : Bool :=
  goodsOrServicesProvidedDuringSuspension

def section280_7RevocationRequired
    (againFailsRegulatoryConditions : Bool) (priorSuspensionsWithinFiveYears : Nat) : Bool :=
  againFailsRegulatoryConditions && decide (2 ≤ priorSuspensionsWithinFiveYears)

def section280_8NewApplicationBarred
    (authorizationRevoked withinFiveYearsFollowingRevocation : Bool) : Bool :=
  authorizationRevoked && withinFiveYearsFollowingRevocation

inductive SupplierAdverseAuthorizationDecision where
  | refusal
  | suspension
  | revocation

def section280_9AdverseDecisionNoticeRequirements
    (_decision : SupplierAdverseAuthorizationDecision)
    (priorWrittenSection5Notice allowsWrittenObservationsOrAdditionalDocuments : Bool)
    (daysAllowed : Nat) : Bool :=
  priorWrittenSection5Notice && allowsWrittenObservationsOrAdditionalDocuments &&
    decide (10 ≤ daysAllowed)

def section280_10DecisionCommunicationRequirements
    (section280_9TimeExpired anyObservationsExamined supplierInformed : Bool) : Bool :=
  section280_9TimeExpired && anyObservationsExamined && supplierInformed

end QuebecLaw.IndustrialAccidents
