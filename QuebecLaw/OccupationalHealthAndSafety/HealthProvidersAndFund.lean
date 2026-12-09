namespace QuebecLaw.OccupationalHealthAndSafety.HealthProvidersAndFund

inductive HealthRecipient where
  | commission | employer | workers | certifiedAssociation | committee | publicHealthDirector
  deriving DecidableEq

/-- Section 123. The duty applies to providers acting in their duties and other
people offering occupational health services to an employer. -/
def dangerReportingRequired (providerActingInDuties otherServiceProvider
    observedHazard likelyNeedsPrevention : Bool) : Bool :=
  (providerActingInDuties || otherServiceProvider) && observedHazard && likelyNeedsPrevention

def dangerReportRecipients : List HealthRecipient :=
  [.commission, .employer, .workers, .certifiedAssociation, .committee, .publicHealthDirector]

/-- Section 124. The second paragraph is subject to professional obligations. -/
def deteriorationNoticeRequired (providerIsProfessional observedDeterioration
    afterPreventiveMedicalSurveillance : Bool) : Bool :=
  providerIsProfessional && observedDeterioration && afterPreventiveMedicalSurveillance

def workerDangerNoticeRequired (observedExposureToDanger : Bool) : Bool :=
  observedExposureToDanger

/-- Section 125. Recipients of an activity report when requested. -/
def activityReportRecipients (requested : Bool) : List HealthRecipient :=
  if requested then [.employer, .workers, .certifiedAssociation, .committee, .publicHealthDirector]
  else []

/-- Section 126. Access prerequisites within the section 109.1 service offer. -/
def workplaceAccessPermitted (withinServiceOffer requiredForDuties reasonableHour : Bool) : Bool :=
  withinServiceOffer && requiredForDuties && reasonableHour

def workplaceInformationPermitted (neededForDuties : Bool) : Bool := neededForDuties

/-- Sections 126 and 128. The access rights also extend to the director and designee. -/
inductive WorkplaceAccessRole where
  | occupationalHealthProvider | publicHealthDirector | directorDesignee | other

def hasSection126Rights : WorkplaceAccessRole → Bool
  | .other => false
  | _ => true

/-- Section 127(5). Inputs are anniversary years expressed on the same scale. -/
def minimumRetentionYear (employmentStartYear employmentEndYear : Nat) : Nat :=
  max (employmentStartYear + 40) (employmentEndYear + 20)

inductive DirectorDuty where
  | implementRegionalContract | ensureProviderCooperation | collaborateOnPhysicianApplications
  | coordinateRegionalResources | ensureRequestedServiceLocation
  | collateWorkerHealthAndRiskData | retainMedicalRecords | conductEpidemiologicalStudies
  | transmitCommissionData | visitRegionalEstablishments
  deriving DecidableEq

def directorDuties (section117Request : Bool) : List DirectorDuty :=
  [.implementRegionalContract, .ensureProviderCooperation, .collaborateOnPhysicianApplications,
    .coordinateRegionalResources, .collateWorkerHealthAndRiskData, .retainMedicalRecords,
    .conductEpidemiologicalStudies, .transmitCommissionData, .visitRegionalEstablishments] ++
    (if section117Request then [.ensureRequestedServiceLocation] else [])

def alternateServiceLocationPermitted (directorFindsNecessary otherPremisesUnavailable : Bool) :
    Bool :=
  directorFindsNecessary && otherPremisesUnavailable

/-- Section 127.1. Evaluation is discretionary and may lead to recommendations. -/
def healthComponentReviewPermitted (directorConsidersAdvisableToProtectWorkers : Bool) : Bool :=
  directorConsidersAdvisableToProtectWorkers

def recommendationRecipients (hasCommittee : Bool) : List HealthRecipient :=
  [.employer, .commission] ++ (if hasCommittee then [.committee] else [])

/-- Section 129. This is the physician's duty on request. -/
def medicalRecordDisclosureRequired (requested toWorker designatedByWorker
    workerAuthorizedInWriting : Bool) : Bool :=
  requested && (toWorker || (designatedByWorker && workerAuthorizedInWriting))

/-- Sections 136.1 and 136.5. Statutory deposits are excluded. -/
def initialFundTransferRequired (heldOnDecember31_2002 statutoryDeposit : Bool) : Bool :=
  heldOnDecember31_2002 && !statutoryDeposit

def ongoingFundTransferRequired (collected statutoryDeposit : Bool) : Bool :=
  collected && !statutoryDeposit

/-- Section 136.2. Purposes of the social trust patrimony. -/
def isFundPurpose (payStatutoryEntitlement pursueOtherStatutoryPurpose : Bool) : Bool :=
  payStatutoryEntitlement || pursueOtherStatutoryPurpose

/-- Section 136.3. The Commission must act in the fund purpose’s best interest. -/
def trusteeActionConforms (inBestInterestOfFundPurpose : Bool) : Bool :=
  inBestInterestOfFundPurpose

/-- Section 136.3. Deemed commencement of the Commission’s trusteeship. -/
def trusteeshipAcceptanceDate : Nat := 20030101

/-- Section 136.4. The applicable provisions from the designated Civil Code titles. -/
def applicableCivilCodeArticles : List Nat :=
  [1260, 1261, 1262, 1264, 1265, 1266, 1270, 1274, 1278, 1280, 1293, 1299,
    1306, 1307, 1308, 1313, 1316]

/-- Sections 136.6 and 136.7. Ordinary deposit and placement of surplus. -/
def transferDepositInstitutionEligible (regulatedBank regulatedCooperative : Bool) : Bool :=
  regulatedBank || regulatedCooperative

def caisseDepositRequired (requiredImmediately : Bool) : Bool := !requiredImmediately

/-- Section 136.8. The statutory-deposit exception qualifies Commission claims. -/
def fundPaysExpense (fundAdministration claimedForAdministeredAct paidFromStatutoryDeposit :
    Bool) : Bool :=
  fundAdministration || (claimedForAdministeredAct && !paidFromStatutoryDeposit)

/-- Sections 136.9–136.13. Withdrawal capacity and the fund’s reporting cycle. -/
def actsAsTrusteeOnWithdrawal (commissionWithdrewFromFund : Bool) : Bool :=
  commissionWithdrewFromFund

def budgetLeadMonths : Nat := 3

def fiscalYearEnd : Nat × Nat := (12, 31)

def activityReportExclusiveDeadline : Nat × Nat := (6, 30)

def tableReportWithinDays : Nat := 15

def tablingTriggerDay (assemblySittingOnReceipt : Bool) (receiptDay resumptionDay : Nat) : Nat :=
  if assemblySittingOnReceipt then receiptDay else resumptionDay

def booksExaminationRequired (annualReview governmentOrder : Bool) : Bool :=
  annualReview || governmentOrder

end QuebecLaw.OccupationalHealthAndSafety.HealthProvidersAndFund
