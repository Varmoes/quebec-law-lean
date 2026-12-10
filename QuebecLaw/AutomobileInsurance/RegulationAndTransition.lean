import Std.Internal.Rat

namespace QuebecLaw.AutomobileInsurance.RegulationAndTransition

open Std.Internal (Rat mkRat)

abbrev FineBounds := Nat × Nat

/-- Section 177. The ten-year limit applies to the insured's driving experience. -/
def drivingExperienceWithinReportingWindow (yearsCovered : Nat) : Prop := yearsCovered ≤ 10

def insurerMustGiveReportingNotice (amfRequiresInsuredDrivingExperience : Prop) : Prop :=
  amfRequiresInsuredDrivingExperience

def reportingNoticeConforms (written explainsPossibleRecipients explainsAccessAndCorrection :
    Prop) : Prop :=
  written ∧ explainsPossibleRecipients ∧ explainsAccessAndCorrection

/-- Section 178. Agency authorization requires its main establishment and records in Québec. -/
def agencyMayBeAuthorized (mainEstablishmentInQuebec recordsAndBooksInQuebec : Prop) : Prop :=
  mainEstablishmentInQuebec ∧ recordsAndBooksInQuebec

def insurerMustSupplyAuthorizedAgency (agencyAuthorized dataDemandInIndicatedForm : Prop) :
    Prop :=
  agencyAuthorized ∧ dataDemandInIndicatedForm

/-- Section 179. Exact proportional allocation before any monetary rounding. -/
def agencyOperatingCostShare (operatingCosts ownQuebecAutoPremiums totalQuebecAutoPremiums :
    Nat) : Option Rat :=
  if 0 < totalQuebecAutoPremiums ∧ ownQuebecAutoPremiums ≤ totalQuebecAutoPremiums then
    some (mkRat (Int.ofNat (operatingCosts * ownQuebecAutoPremiums)) totalQuebecAutoPremiums)
  else none

inductive CommunicableField179_1 where
  | driversLicenceNumber | accidentDate | accidentDescriptionAndCoverage
  | vehicleUseClass | vehicleDescription | indemnitiesPaid | outstandingClaims
  | percentageLiability
  deriving DecidableEq

/-- Section 179.1. Classified information may be released at the intended application or renewal. -/
def insurerDisclosureAuthorized (authorizedInsurerOrDamageInsuranceFirm
    requestsForIssuanceOrRenewal intentionExpressed : Prop) (_field : CommunicableField179_1) :
    Prop :=
  authorizedInsurerOrDamageInsuranceFirm ∧ requestsForIssuanceOrRenewal ∧ intentionExpressed

def informationUsePermitted (riskClassificationOrRateApplication : Prop) : Prop :=
  riskClassificationOrRateApplication

def societeDisclosureAuthorized (requestedBySociete necessaryUnderP30_3Section22 : Prop) :
    Prop :=
  requestedBySociete ∧ necessaryUnderP30_3Section22

def authorizedAgencyDisclosurePermitted (agencyUnder178 amfAuthorized conditionsMet : Prop) :
    Prop :=
  agencyUnder178 ∧ amfAuthorized ∧ conditionsMet

/-- Sections 179.2 and 179.3. Separate notices at policy issue or renewal and after payment. -/
def insurerDataUseNoticeRequired (issuingOrRenewing requestedAndObtainedUnder179_1 : Prop) :
    Prop :=
  issuingOrRenewing ∧ requestedAndObtainedUnder179_1

structure LiabilityNotice where
  written : Prop
  statesAssignedShare : Prop
  separatesLiabilityAndVehicleDamagePayments : Prop
  statesNoObligationToAccept : Prop
  statesRightToContestInCourt : Prop

def directCompensationNoticeConforms (notice : LiabilityNotice) : Prop :=
  notice.written ∧ notice.statesAssignedShare ∧
    notice.separatesLiabilityAndVehicleDamagePayments ∧
    notice.statesNoObligationToAccept ∧ notice.statesRightToContestInCourt

/-- Sections 180–181. File the manual as specified and produce requested proof about it. -/
def rateManualFilingConforms (classifiesRisks statesApplicablePremiums
    filedAtRequiredDates inPrescribedForm : Prop) : Prop :=
  classifiesRisks ∧ statesApplicablePremiums ∧ filedAtRequiredDates ∧ inPrescribedForm

def rateManualProofRequired (authorizedInsurer amfDemandAboutManual : Prop) : Prop :=
  authorizedInsurer ∧ amfDemandAboutManual

def amfAdministrativePenaltyAuthorized (authorizedInsurer establishedFailureUnder180Or181 :
    Prop) (dollars : Nat) : Prop :=
  authorizedInsurer ∧ establishedFailureUnder180Or181 ∧ dollars ≤ 1000

/-- Section 182. Annual report is online and covers the preceding year's data and manuals. -/
def annualAnalysisReportConforms (publicationMonthDay dataAndManualsYear currentYear : Nat)
    (availableOnline coversRequiredAnalysis : Prop) : Prop :=
  publicationMonthDay ≤ 630 ∧ dataAndManualsYear + 1 = currentYear ∧
    availableOnline ∧ coversRequiredAnalysis

/-- Sections 183 and 183.1. Public manual inspection and express precedence. -/
def amfMustAllowRateManualExamination (requestToExamineFiledManual : Prop) : Prop :=
  requestToExamineFiledManual

def agencyRulePrevailsOverAccessAct65 (section178Applies : Prop) : Prop :=
  section178Applies

/-- Sections 184 and 185. The same range applies to knowing receipt or assistance. -/
def improperIndemnityReceiptOffence (obtainedIndemnityOrReimbursement notEntitled knew : Prop) :
    Prop :=
  obtainedIndemnityOrReimbursement ∧ notEntitled ∧ knew

def aidingImproperIndemnityOffence (knowinglyAidedOrAbetted offenceUnder184 : Prop) : Prop :=
  knowinglyAidedOrAbetted ∧ offenceUnder184

def sections184And185Fine : FineBounds := (325, 2800)

inductive OwnerInsuranceRole where
  | ordinaryOwner | ownerOrOperatorUnderHighwaySafetyTitleVIII_1
  deriving DecidableEq

/-- Section 186. Compulsory insurance offence and role-specific amount. -/
def compulsoryOwnerInsuranceOffence (ownerOrCoveredOperator usesOrAllowsUse
    compulsoryInsuranceInForce section94Exception : Prop) : Prop :=
  ownerOrCoveredOperator ∧ usesOrAllowsUse ∧ ¬ compulsoryInsuranceInForce ∧ ¬ section94Exception

def compulsoryOwnerInsuranceFine : OwnerInsuranceRole → FineBounds
  | .ordinaryOwner => (325, 2800)
  | .ownerOrOperatorUnderHighwaySafetyTitleVIII_1 => (750, 7300)

/-- Section 187. Good faith and reason to believe insurance was taken out are cumulative. -/
def uninsuredDriverOffence (driver liabilityInsuranceTakenOut goodFaith reasonToBelieveInsured :
    Prop) : Prop :=
  driver ∧ ¬ liabilityInsuranceTakenOut ∧ ¬ (goodFaith ∧ reasonToBelieveInsured)

def uninsuredDriverFine : FineBounds := (325, 2800)

/-- Section 188. Maximum suspension and prior notice or parties’ presence are separate requirements. -/
def judgeMaySuspendPermit (convictionUnder186Or187 priorNotice partiesBeforeJudge
    withinOneYearMaximum : Prop) : Prop :=
  convictionUnder186Or187 ∧ (priorNotice ∨ partiesBeforeJudge) ∧ withinOneYearMaximum

def livelihoodDrivingExceptionMayApply (judgeSatisfiedDrivingNeedForPrincipalLivelihood
    identifiedVehicleOrType drivingOnlyForThatLivelihood : Prop) : Prop :=
  judgeSatisfiedDrivingNeedForPrincipalLivelihood ∧ identifiedVehicleOrType ∧
    drivingOnlyForThatLivelihood

/-- Sections 189.1 and 189.2. Use and disclosure are separately classified offences. -/
def improperClassificationDataUse (insurer usedOrToleratedUseOf179_1Data
    classificationOrRatePurpose : Prop) : Prop :=
  insurer ∧ usedOrToleratedUseOf179_1Data ∧ ¬ classificationOrRatePurpose

def improperClassificationDataDisclosure (dataUnder179_1 knowinglyGaveAccessOrCommunicated
    noLawfulAuthorizationOrCompulsoryOrderEstablished : Prop) : Prop :=
  dataUnder179_1 ∧ knowinglyGaveAccessOrCommunicated ∧
    noLawfulAuthorizationOrCompulsoryOrderEstablished

def section189_1Fine : FineBounds := (575, 5750)
def section189_2Fine : FineBounds := (200, 1000)

/-- Sections 190 and 190.1. The underlying contravention is classified separately. -/
def section190Fine : FineBounds := (700, 7000)
def section190_1Fine : FineBounds := (300, 600)

/-- Sections 191–192. Surrender on demand and use of a certificate after coverage ends. -/
def nonSurrenderOffence (certificateOrDuplicateIssuedUnderAct requiredToSurrender surrendered :
    Prop) : Prop :=
  certificateOrDuplicateIssuedUnderAct ∧ requiredToSurrender ∧ ¬ surrendered

def invalidCertificateUseOffence (usedCertificate insuranceOrCoverageAnnulledCancelledOrExpired
    reasonableExcuseProved : Prop) : Prop :=
  usedCertificate ∧ insuranceOrCoverageAnnulledCancelledOrExpired ∧ ¬ reasonableExcuseProved

def sections191And192Fine : FineBounds := (325, 2800)

/-- Sections 193 and 193.1. Residual penalty and AMF prosecutorial authority. -/
def residualFineApplies (actOrRegulationViolated specificPenaltyProvided : Prop) : Prop :=
  actOrRegulationViolated ∧ ¬ specificPenaltyProvided

def residualFineMaximum : Nat := 1400

def amfMayInstituteProceedings (titleVIIOffence : Prop) : Prop := titleVIIOffence

end QuebecLaw.AutomobileInsurance.RegulationAndTransition
