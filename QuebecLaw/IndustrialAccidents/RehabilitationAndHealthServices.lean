namespace QuebecLaw.IndustrialAccidents.RehabilitationAndHealthServices

/-- Section 184. The first three powers are the purposes of the mandatory committee. -/
inductive RehabilitationPower where
  | supportAndCooperate | evaluatePrograms | conductResearch | reintegrateSurvivingSpouse
  | lessenInjuryConsequences
  deriving DecidableEq

def multidisciplinaryCommitteePurpose : RehabilitationPower → Bool
  | .supportAndCooperate | .evaluatePrograms | .conductResearch => true
  | .reintegrateSurvivingSpouse | .lessenInjuryConsequences => false

/-- Section 185. Replacement entitlement must flow from exercise of the preventive right. -/
def preventiveRehabilitationMeasureAvailable (replacementEntitlementFromPreventiveRight
    aimedAtPreventingRecurrenceRelapseOrAggravation : Bool) : Bool :=
  replacementEntitlementFromPreventiveRight && aimedAtPreventingRecurrenceRelapseOrAggravation

/-- Section 186. Amounts are in dollars and the count covers qualifying permanent jobs. -/
def permanentEmploymentSubsidyLimit (qualifyingJobs : Nat) (isRenewal : Bool) : Nat :=
  if isRenewal then 0 else 4000 * qualifyingJobs

def permanentEmploymentSupportAvailable (permanentJobsReservedForWorkersWithPermanentImpairment
    impairmentFromEmploymentInjury : Bool) : Bool :=
  permanentJobsReservedForWorkersWithPermanentImpairment && impairmentFromEmploymentInjury

/-- Section 187. Recovery is limited to the portion not used for the approved purpose. -/
def subsidyRecoveryAmount (amountPaid amountUsedForApprovedPurpose : Nat) : Nat :=
  amountPaid - amountUsedForApprovedPurpose

inductive HealthService where
  | insured (isAdaptedEquipmentUnderSection198_1 : Bool)
  | serviceOfCoveredInstitution
  | pharmaceutical (prescribedConditionsMet : Bool)
  | physicalRehabilitation (prescribedConditionsMet : Bool)
  | other (prescribedConditionsMet : Bool)

/-- Section 189. Entitlement applies regardless of consolidation. -/
def healthServiceEntitlement (requiredByConditionResultingFromEmploymentInjury : Bool)
    (service : HealthService) : Bool :=
  requiredByConditionResultingFromEmploymentInjury &&
    match service with
    | .insured adaptedEquipment => !adaptedEquipment
    | .serviceOfCoveredInstitution => true
    | .pharmaceutical conditions | .physicalRehabilitation conditions | .other conditions =>
      conditions

inductive FirstAidResponsibleParty where
  | employer | principalContractor
  deriving DecidableEq

/-- Section 190. The principal contractor substitution concerns the immediate duty.
Transport cost is for the employer. -/
def immediateFirstAidParty (employmentInjuryAtEstablishment onConstructionSite : Bool) :
    Option FirstAidResponsibleParty :=
  if employmentInjuryAtEstablishment then
    some (if onConstructionSite then .principalContractor else .employer)
  else none

def employerMustPayTransport (employmentInjuryAtEstablishment transportRequiredByCondition :
    Bool) : Bool :=
  employmentInjuryAtEstablishment && transportRequiredByCondition

/-- Section 191. In prescribed cases the responsible party maintains the services,
staff, equipment, premises and register at its expense. -/
def firstAidServiceParty (onConstructionSite prescribedCase : Bool) :
    Option FirstAidResponsibleParty :=
  immediateFirstAidParty prescribedCase onConstructionSite

/-- Section 192. The worker chooses the health professional. -/
def chosenHealthProfessionalEntitlement (chosenByWorker : Bool) : Bool := chosenByWorker

def chosenInstitutionEntitlement (chosenByWorker coveredByDesignatedAct : Bool) : Bool :=
  chosenByWorker && coveredByDesignatedAct

/-- Section 193. A different covered institution requires the delay, interest and agreement gates. -/
def alternativeInstitutionAvailable (commissionFindsChosenInstitutionTooSlow workerInterest
    treatingProfessionalAgrees : Bool) : Bool :=
  commissionFindsChosenInstitutionTooSlow && workerInterest && treatingProfessionalAgrees

inductive ServiceCostRoute where
  | commissionPays | workerPaysProfessional | workerPaysThenTariffReimbursement
  deriving DecidableEq

/-- Section 194. Assumes entitlement to the service resulting from the employment injury. -/
def serviceCostRoute (nonparticipatingProfessional insuredService : Bool) : ServiceCostRoute :=
  if nonparticipatingProfessional then
    if insuredService then .workerPaysThenTariffReimbursement else .workerPaysProfessional
  else .commissionPays

/-- Section 195. The statutory service agreements are distinguished by counterpart. -/
inductive HealthAgreementCounterpart where
  | santeQuebec | healthMinister | nunavikRegionalBoard | inuitPartIV3Institution | creeBoard
  deriving DecidableEq

inductive HealthAgreementKind where
  | careAndTreatment | standard | specificImplementation
  deriving DecidableEq

def healthAgreementKind : HealthAgreementCounterpart → HealthAgreementKind
  | .santeQuebec => .careAndTreatment
  | .healthMinister => .standard
  | .nunavikRegionalBoard | .inuitPartIV3Institution | .creeBoard => .specificImplementation

def effectiveHealthAgreementRefusal (noticeToCommission noticeToApplicableHealthAuthority
    withinAgreementTime boardResolution : Bool) : Bool :=
  noticeToCommission && noticeToApplicableHealthAuthority && withinAgreementTime && boardResolution

def institutionDeemedToAccept (coveredPrivateInstitution coveredInuitNaskapiOutsidePartIV3
    effectiveRefusal : Bool) : Bool :=
  (coveredPrivateInstitution || coveredInuitNaskapiOutsidePartIV3) && !effectiveRefusal

end QuebecLaw.IndustrialAccidents.RehabilitationAndHealthServices
