namespace QuebecLaw.JamesBayDevelopment.Provisions022To042

-- Sections 15–15.6
def remoteDirectorAttendanceDeemed (allDirectorsAgree immediateCommunication : Prop) : Prop :=
  allDirectorsAgree ∧ immediateCommunication

def boardNoticeWaived (explicitWaiver attends attendsToContestCallingLegality : Prop) : Prop :=
  explicitWaiver ∨ (attends ∧ ¬ attendsToContestCallingLegality)

def writtenResolutionEquivalent (written allEligibleVotersSigned : Prop) : Prop :=
  written ∧ allEligibleVotersSigned

def writtenResolutionCopyKept (copyWithMinutesOrEquivalentRecord : Prop) : Prop :=
  copyWithMinutesOrEquivalentRecord

def corporateDocumentSignatureGate (signedByCEOChairViceChairOrSecretary otherEmployeeSigned
    employeeAuthorityUnderInternalBylaw : Prop) : Prop :=
  signedByCEOChairViceChairOrSecretary ∨
    (otherEmployeeSigned ∧ employeeAuthorityUnderInternalBylaw)

inductive NonmanualSignature
  | automaticDevice | electronic | facsimile
  deriving DecidableEq

def nonmanualSignatureComplies (mode : NonmanualSignature)
    (bylawAuthorizesDocumentAndConditions authorizedCountersignature : Prop) : Prop :=
  bylawAuthorizesDocumentAndConditions ∧ (mode = .facsimile → authorizedCountersignature)

def corporateMinutesAuthentic (boardApproved chairCEOOrSecretaryCertified : Prop) : Prop :=
  boardApproved ∧ chairCEOOrSecretaryCertified

def corporateRecordAuthentic (emanatesFromCorporationOrFormsPartOfRecords
    chairCEOOrSecretaryCertified : Prop) : Prop :=
  emanatesFromCorporationOrFormsPartOfRecords ∧ chairCEOOrSecretaryCertified

def storedDataTranscriptionEvidence (intelligible relatesToStoredCorporateDecisionOrData
    chairCEOOrSecretaryCertified : Prop) : Prop :=
  intelligible ∧ relatesToStoredCorporateDecisionOrData ∧ chairCEOOrSecretaryCertified

-- Sections 15.7–15.9
def thirdPartyDirectorCivilDefenceDuty (thirdPartyProceeding actInDirectorFunctions
    grossFault separablePersonalFault : Prop) : Prop :=
  thirdPartyProceeding ∧ actInDirectorFunctions ∧ ¬ (grossFault ∨ separablePersonalFault)

def penalDirectorExpenseCondition (reasonableGroundsToBelieveLawful discharged acquitted : Prop) :
    Prop :=
  reasonableGroundsToBelieveLawful ∨ discharged ∨ acquitted

def ownProceedingDirectorExpensesDue (corporationProsecuted actInDirectorFunctions
    corporationLost courtDirects : Prop) : Prop :=
  corporationProsecuted ∧ actInDirectorFunctions ∧ corporationLost ∧ courtDirects

def ownProceedingPartialExpenseAwardAvailable (corporationProsecuted actInDirectorFunctions
    corporationWonOnlyInPart : Prop) : Prop :=
  corporationProsecuted ∧ actInDirectorFunctions ∧ corporationWonOnlyInPart

def otherEntityDirectorCoverage (actsAsDirectorAtCorporationRequest
    corporationShareholderOrCreditor : Prop) : Prop :=
  actsAsDirectorAtCorporationRequest ∧ corporationShareholderOrCreditor

-- Sections 24–25.1
def authorizedShareCount : Nat := 10000000

def parValueDollars : Nat := 10

def authorizedShareCapitalDollars : Nat := authorizedShareCount * parValueDollars

def stateShareAttributionComplies (sharesPartOfStateDomain allottedToFinanceMinister : Prop) : Prop :=
  sharesPartOfStateDomain ∧ allottedToFinanceMinister

def initialSharePaymentComplies (dollars shares : Nat)
    (governmentAuthorizedEachInstalment consolidatedRevenueFund fullyPaid certificatesIssued : Prop) :
    Prop :=
  dollars = authorizedShareCapitalDollars ∧ shares = authorizedShareCount ∧
    governmentAuthorizedEachInstalment ∧ consolidatedRevenueFund ∧ fullyPaid ∧ certificatesIssued

def postReductionSubscriptionGate (amount repaidCapital : Nat)
    (qualifyingCapitalReductionAndEquivalentRepayment governmentAuthorized conditionsMet
      consolidatedRevenueFund : Prop) : Prop :=
  qualifyingCapitalReductionAndEquivalentRepayment ∧ governmentAuthorized ∧ conditionsMet ∧
    consolidatedRevenueFund ∧ amount ≤ repaidCapital

def postReductionCertificateIssuanceDue (sharesFullyPaid : Prop) : Prop := sharesFullyPaid

end QuebecLaw.JamesBayDevelopment.Provisions022To042
