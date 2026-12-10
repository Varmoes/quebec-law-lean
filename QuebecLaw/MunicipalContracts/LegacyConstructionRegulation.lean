namespace QuebecLaw.MunicipalContracts.LegacyConstructionRegulation

/-- C-65.01, s. 263. Applies to post-transition reliance on an archived rule. -/
structure ContinuedApplicability where
  transitionApplies : Prop
  consistentWithAct : Prop
  repealedOrReplacedUnderAct : Prop

def ArchivedRuleContinues (scope : ContinuedApplicability) : Prop :=
  scope.transitionApplies ∧ scope.consistentWithAct ∧ ¬ scope.repealedOrReplacedUnderAct

/-- C-19, r. 3, s. 1. Named and deemed municipal bodies. -/
def ConstructionRegulationMunicipalBody
    (isMetropolitanCommunity isMunicipality isIntermunicipalBoard
      isPublicTransitAuthority deemedMunicipalityOrMunicipalBody : Prop) : Prop :=
  isMetropolitanCommunity ∨ isMunicipality ∨ isIntermunicipalBoard ∨
    isPublicTransitAuthority ∨ deemedMunicipalityOrMunicipalBody

/-- C-19, r. 3, s. 9. Exceptions to section 2 only. -/
def ConstructionCertificateSection2Exception
    (hasQualifyingQuebecEstablishment emergencyRequiresContractToProtectPersonsOrProperty : Prop) :
    Prop :=
  ¬ hasQualifyingQuebecEstablishment ∨ emergencyRequiresContractToProtectPersonsOrProperty

/-- C-19, r. 3, ss. 2 and 9. Contract expenditure is expressed in whole dollars. -/
def ContinuedConstructionCertificateRequired (scope : ContinuedApplicability)
    (contractorSeeksMunicipalConstructionContract hasQualifyingQuebecEstablishment
      emergencyRequiresContractToProtectPersonsOrProperty : Prop) (expenditure : Nat) : Prop :=
  ArchivedRuleContinues scope ∧ contractorSeeksMunicipalConstructionContract ∧
    25000 ≤ expenditure ∧
    ¬ ConstructionCertificateSection2Exception hasQualifyingQuebecEstablishment
      emergencyRequiresContractToProtectPersonsOrProperty

/-- C-19, r. 3, s. 3. Accept the statutory debt condition after source-specific legal review. -/
def ConstructionCertificateIssuanceConditions
    (requiredFiscalReturnsAndReportsFiled statutoryTaxDebtConditionSatisfied : Prop) : Prop :=
  requiredFiscalReturnsAndReportsFiled ∧ statutoryTaxDebtConditionSatisfied

/-- C-19, r. 3, s. 4. Months are consecutive calendar-month indices. -/
def ConstructionCertificateDateConditions
    (issueMonth evaluationMonth : Nat) (issuedByApplicableTenderCloseOrContractDate : Prop) : Prop :=
  issueMonth ≤ evaluationMonth ∧ evaluationMonth ≤ issueMonth + 3 ∧
    issuedByApplicableTenderCloseOrContractDate

/-- C-19, r. 3, s. 7. The contractor's statutory classification is supplied by the caller. -/
def ConstructionCertificateMisconduct
    (contractorReferredToInSection2 falseOrInaccurateCertificate
      thirdPartyCertificateAsOwn falseDeclarationOfNoRequiredCertificate : Prop) : Prop :=
  contractorReferredToInSection2 ∧ (falseOrInaccurateCertificate ∨
    thirdPartyCertificateAsOwn ∨ falseDeclarationOfNoRequiredCertificate)

/-- C-19, r. 3, s. 8. Assistance or inducement of conduct contravening section 7. -/
def ConstructionCertificateParticipationMisconduct
    (assistsByActOrOmission inducesByListedMeans contravenesSection7 : Prop) : Prop :=
  (assistsByActOrOmission ∨ inducesByListedMeans) ∧ contravenesSection7

/-- C-19, r. 3, s. 10. Offence under a continuing provision. -/
def ContinuedConstructionCertificateOffence (scope : ContinuedApplicability)
    (contravenesSection7 contravenesSection8 : Prop) : Prop :=
  ArchivedRuleContinues scope ∧ (contravenesSection7 ∨ contravenesSection8)

/-- C-19, r. 3, s. 11. Provisions assigned to the Minister of Revenue. -/
def constructionCertificateMinisterRevenueSections : List Nat := [3, 7, 8, 10]

/-- C-19, r. 3, s. 12. Dates are validated YYYYMMDD keys. -/
def HistoricalConstructionCertificateWarningDue
    (historicalVersionVerified violationOfListedHistoricalProvision : Prop) (violationDate : Nat) :
    Prop :=
  historicalVersionVerified ∧ violationOfListedHistoricalProvision ∧
    20120101 ≤ violationDate ∧ violationDate ≤ 20120630

/-- C-19, r. 3, s. 13. Trigger is issue of call or conclusion of mutual agreement. -/
def ConstructionRegulationOriginalDateThreshold
    (coveredCallIssuedOrMutualAgreementConcluded : Prop) (triggerDate : Nat) : Prop :=
  coveredCallIssuedOrMutualAgreementConcluded ∧ 20120101 ≤ triggerDate

end QuebecLaw.MunicipalContracts.LegacyConstructionRegulation
