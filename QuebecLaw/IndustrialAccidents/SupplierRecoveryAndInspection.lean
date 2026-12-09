namespace QuebecLaw.IndustrialAccidents.SupplierRecoveryAndInspection

/-- Section 280.11 applies to the decisions under its own division. -/
def decisionFinalUnderSection280_11 (decisionUnderItsDivision : Bool) : Bool :=
  decisionUnderItsDivision

/-- Section 280.12 excludes suppliers paid by the RAMQ under section 196. -/
def supplierForRecovery (providedCoveredGoodsOrServices paidByRamqUnderSection196 : Bool) :
    Bool :=
  providedCoveredGoodsOrServices && !paidByRamqUnderSection196

/-- Section 280.13. False description independently prohibits demand or receipt. -/
def commissionPaymentProhibited (beneficiaryEntitled supplied compliedWithTariffsAndConditions
    falselyDescribed : Bool) : Bool :=
  beneficiaryEntitled && (!supplied || !compliedWithTariffsAndConditions || falselyDescribed)

/-- Section 280.14. The written notice must state possible reimbursement terms and
grant this time for observations. -/
def supplierObservationPeriodDays : Nat := 10

def supplierRecoveryPrescriptionYears : Nat := 5

def supplierCourtContestPeriodDays : Nat := 30

def recoveryDecisionProcedureComplies (writtenNotice reimbursementTermsProvided
    fullObservationPeriodGranted periodExpired notifiedWrittenDecision reasonsGiven : Bool) :
    Bool :=
  writtenNotice && reimbursementTermsProvided && fullObservationPeriodGranted &&
    periodExpired && notifiedWrittenDecision && reasonsGiven

def recoverableSupplierDebt (paymentContraryToAct : Bool) (amountReceived : Nat) : Nat :=
  if paymentContraryToAct then amountReceived else 0

def supplierCourtContestAvailable (daysSinceNotification : Nat) : Bool :=
  daysSinceNotification ≤ supplierCourtContestPeriodDays

def enterpriseSetoffAvailable (enterpriseReceivedPayment supplierPractisesThere
    enterpriseManagesSupplierBusiness : Bool) : Bool :=
  enterpriseReceivedPayment && (supplierPractisesThere || enterpriseManagesSupplierBusiness)

def supplierRecoveryCertificateAvailable (contestPeriodExpired supplierContested
    canRecoverBySetoff : Bool) : Bool :=
  contestPeriodExpired && !supplierContested && !canRecoverBySetoff

def supplierDecisionEnforceableAsJudgment (validCertificate filedAtCompetentCourt : Bool) :
    Bool :=
  validCertificate && filedAtCompetentCourt

/-- Section 280.15. Return the beneficiary's payment unless the Commission gave
the specified notice of noncompliance. -/
def beneficiaryReimbursementAmount (paymentReceivedFromBeneficiaryOfKindInSection280_13
    commissionInformedBeneficiaryOfNoncompliance : Bool) (amountPaid : Nat) : Nat :=
  if paymentReceivedFromBeneficiaryOfKindInSection280_13 &&
      !commissionInformedBeneficiaryOfNoncompliance then amountPaid else 0

/-- Section 280.16 includes covered contractors and has no RAMQ payment exclusion. -/
def supplierForInspection (providedCoveredGoodsOrServices : Bool) : Bool :=
  providedCoveredGoodsOrServices

/-- Section 280.17. The Commission may authorize a person to verify compliance. -/
def authorizedSupplierInspector (commissionAuthorized : Bool) : Bool := commissionAuthorized

inductive SupplierInspectionActivity where
  | enterPremises (coveredActivity reasonableTime : Bool)
  | demandInformationOrRelatedDocument (relatesToSupplierCompliance : Bool)
  | representOrReproducePremisesOrProperty (coveredPremisesOrProperty : Bool)

/-- Section 280.18. Entry, demands and reproduction have different conditions. -/
def inspectionActivityPermitted (authorizedInspector actingInDuties : Bool)
    (activity : SupplierInspectionActivity) : Bool :=
  authorizedInspector && actingInDuties &&
    match activity with
    | .enterPremises covered reasonable => covered && reasonable
    | .demandInformationOrRelatedDocument related => related
    | .representOrReproducePremisesOrProperty covered => covered

/-- Section 280.19. On request the inspector must identify themself and show the certificate. -/
def inspectorCredentialDutySatisfied (requested identified producedCommissionCertificate : Bool) :
    Bool :=
  !requested || (identified && producedCommissionCertificate)

/-- Section 280.20. The duty covers beneficiary records and financial supplier records. -/
def disclosureToCommissionRequired (withinInspection inBeneficiaryRecord
    financialAndConcernsSupplierActivities : Bool) : Bool :=
  withinInspection && (inBeneficiaryRecord || financialAndConcernsSupplierActivities)

/-- Section 280.21. Recommendations are discretionary, but this referral is mandatory. -/
def reportToContractMonitorRequired (contractorCoveredBySection1 possibleContractRuleFailure :
    Bool) : Bool :=
  contractorCoveredBySection1 && possibleContractRuleFailure

/-- Section 280.22. Immunity applies to good-faith acts and omissions in inspection duties. -/
def inspectorImmuneFromProceedings (inInspectionDuties actedInGoodFaith : Bool) : Bool :=
  inInspectionDuties && actedInGoodFaith

end QuebecLaw.IndustrialAccidents.SupplierRecoveryAndInspection
