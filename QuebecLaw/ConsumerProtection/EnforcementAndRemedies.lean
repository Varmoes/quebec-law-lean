import Std.Internal.Rat

namespace QuebecLaw.ConsumerProtection.EnforcementAndRemedies

open Std.Internal (Rat mkRat)

/-- Section 260.16. Appointment is discretionary on any of the five classified grounds. -/
def provisionalAppointmentAuthorized (merchantOperatesWithoutPermit noLongerMeetsRequirements
    permitCancelledSuspendedOrNotRenewed reasonableGroundsOfListedNoncompliance
    presidentConsidersConsumerRightsAtRisk : Prop) : Prop :=
  merchantOperatesWithoutPermit ∨ noLongerMeetsRequirements ∨
    permitCancelledSuspendedOrNotRenewed ∨ reasonableGroundsOfListedNoncompliance ∨
    presidentConsidersConsumerRightsAtRisk

/-- Section 260.17. An urgent appointment before observations requires at least ten days. -/
def appointmentObservationRequirementsMet (priorOpportunity urgent laterOpportunity : Prop)
    (daysAllowed : Nat) : Prop :=
  priorOpportunity ∨ (urgent ∧ laterOpportunity ∧ 10 ≤ daysAllowed)

/-- Section 260.19. Appointing decision must give reasons and be notified in writing. -/
def appointmentNotificationConforms (decisionGivesReasons presidentNotifiedMerchantInWriting :
    Prop) : Prop :=
  decisionGivesReasons ∧ presidentNotifiedMerchantInWriting

inductive AdministratorActivity where
  | takePossessionOfFunds | commitFundsOrContract | identifyWarrantyHolders
  | disposeOfWarrantyContracts | valueWarrantiesOrPlanDistribution | settleConsumerClaim
  | sueWithinMandate
  deriving DecidableEq

/-- Section 260.20. Enumerated powers remain subject to mandate restrictions. -/
def administratorActivityAuthorized (validAppointment withinMandateRestrictions : Prop)
    (_activity : AdministratorActivity) : Prop :=
  validAppointment ∧ withinMandateRestrictions

def administratorProtectedFromSuit (actsInPerformanceOfDuties goodFaith : Prop) : Prop :=
  actsInPerformanceOfDuties ∧ goodFaith

/-- Section 260.21. Handover and access are legal duties on a qualifying request. -/
def businessMaterialsHandoverAndAccessRequired (administratorAppointed relatesToMerchantBusiness
    holderOfMaterials qualifyingAdministratorRequest : Prop) : Prop :=
  administratorAppointed ∧ relatesToMerchantBusiness ∧ holderOfMaterials ∧
    qualifyingAdministratorRequest

/-- Section 260.22. The depositary rule begins after receipt of notice. -/
def merchantFundPaymentProhibited (depositaryReceivedNotice proposedWithdrawalOrPayment
    administratorAuthorizedInWriting : Prop) : Prop :=
  depositaryReceivedNotice ∧ proposedWithdrawalOrPayment ∧ ¬ administratorAuthorizedInWriting

def merchantFundsMustBeHandedOver (depositaryHoldsMerchantFunds
    administratorRequestedPossession : Prop) : Prop :=
  depositaryHoldsMerchantFunds ∧ administratorRequestedPossession

/-- Section 260.23. Approved expenses are paid from security first on qualifying nonpayment. -/
def administrationCostsPayable (presidentApprovedCostsAndFees : Prop) : Prop :=
  presidentApprovedCostsAndFees

def preferredCollectionRouteAvailable (approvedAccount thirtyDayPaymentPeriodExpired
    remainsUnpaid : Prop) : Prop :=
  approvedAccount ∧ thirtyDayPaymentPeriodExpired ∧ remainsUnpaid

def administrationCostAllocations (unpaidCosts availableSecurity availableReserve : Nat) :
    Nat × Nat :=
  let fromSecurity := min unpaidCosts availableSecurity
  (fromSecurity, min (unpaidCosts - fromSecurity) availableReserve)

def consumerReserveClaimApplied (reserveAmount consumerClaim totalClaims : Nat) : Option Rat :=
  if 0 < totalClaims ∧ consumerClaim ≤ totalClaims then
    some (mkRat (Int.ofNat (reserveAmount * consumerClaim)) totalClaims)
  else none

/-- Section 260.24. Annual Government determination and regulated apportionment. -/
def permitHolderAdministrationCostConforms (holderOfPermit annuallyDeterminedByGovernment
    regulatoryApportionmentAndTerms : Prop) : Prop :=
  holderOfPermit ∧ annuallyDeterminedByGovernment ∧ regulatoryApportionmentAndTerms

/-- Sections 260.25–260.26. The statutory classifications are activity-based. -/
def roadVehicleDealer (merchant acquiresRoadVehiclesForTrading : Prop) : Prop :=
  merchant ∧ acquiresRoadVehiclesForTrading

def roadVehicleRecycler (merchant dismantlesOrSellsQualifyingVehiclesCarcassesOrParts :
    Prop) : Prop :=
  merchant ∧ dismantlesOrSellsQualifyingVehiclesCarcassesOrParts

inductive DealerTransaction where
  | vehicleSale | statutoryLongTermVehicleLease | majorComponentSale | other
  deriving DecidableEq

/-- Section 260.27. The permit-number rule is confined to the three transaction classes. -/
def permitNumberRequiredOnContract (dealerOrRecycler : Prop) : DealerTransaction → Prop
  | .other => False
  | _ => dealerOrRecycler

/-- Sections 260.27.1 and 260.28. Different notices for merchant sales and consumer sales or leases. -/
def seriousDefectDisclosureRequired (sellerDealerOrRecycler buyerDealerOrRecycler
    sellsDeclaredSeriouslyDefectiveAutomobile : Prop) : Prop :=
  sellerDealerOrRecycler ∧ buyerDealerOrRecycler ∧ sellsDeclaredSeriouslyDefectiveAutomobile

def mechanicalInspectionCertificateRequired (dealerOrRecycler consumerSaleOrLongTermLease
    inspectionRequiredBeforeRoadUse : Prop) : Prop :=
  dealerOrRecycler ∧ consumerSaleOrLongTermLease ∧ inspectionRequiredBeforeRoadUse

/-- Sections 260.29 and 260.29.1. Premises restriction and prohibition on certain conditions. -/
def saleOrLeaseOutsideEstablishmentProhibited (dealerOrRecyclerPermitHolder qualifyingSaleOrLease
    outsideBusinessEstablishment : Prop) : Prop :=
  dealerOrRecyclerPermitHolder ∧ qualifyingSaleOrLease ∧ outsideBusinessEstablishment

inductive PurchaseCondition where
  | creditContract | longTermLease | otherGoodsOrServices
  | requiredCreditOrLeaseInsurance | other
  deriving DecidableEq

def vehicleAcquisitionConditionProhibited (merchantMakesConsumerAcquisitionConditional :
    Prop) : PurchaseCondition → Prop
  | .creditContract | .longTermLease | .otherGoodsOrServices =>
    merchantMakesConsumerAcquisitionConditional
  | _ => False

/-- Sections 260.30 and 260.31. Public posting and intermediary coverage. -/
def permitPostingDuty (holdsDealerOrRecyclerPermit : Prop) : Prop :=
  holdsDealerOrRecyclerPermit

def intermediaryDealerDutiesApply (intermediatesBetweenConsumers vehicleSale
    actsForConsideration : Prop) : Prop :=
  intermediatesBetweenConsumers ∧ vehicleSale ∧ actsForConsideration

/-- Sections 261–262. Private derogation and waiver are distinct. -/
def privateDerogationProhibited (privateAgreementDerogatesFromAct : Prop) : Prop :=
  privateAgreementDerogatesFromAct

def consumerWaiverProhibited (waivesRightUnderAct statutoryWaiverException : Prop) : Prop :=
  waivesRightUnderAct ∧ ¬ statutoryWaiverException

/-- Sections 263–265. Testimony and documentary authentication. -/
def testimonyToProveNonComplianceAllowed (consumerExercisingRightUnderAct
    offeredToEstablishNonCompliance : Prop) : Prop :=
  consumerExercisingRightUnderAct ∧ offeredToEstablishNonCompliance

def certifiedCopyHasOriginalEvidentiaryValue (certifiedTrueByPresidentOrAuthorizedInvestigator :
    Prop) : Prop :=
  certifiedTrueByPresidentOrAuthorizedInvestigator

def officeRecordAuthentic (meetingMinutesCertifiedByPresident
    otherOfficeDocumentOrCopySignedByPresident : Prop) : Prop :=
  meetingMinutesCertifiedByPresident ∨ otherOfficeDocumentOrCopySignedByPresident

inductive InjunctionApplicant where
  | attorneyGeneral | president | bodyUnder316 | other

/-- Sections 266–267. Listed applicants need no injunction security; local contempt forum. -/
def injunctionSecurityExemption : InjunctionApplicant → Bool
  | .other => false
  | _ => true

def localContemptApplicationAvailable (injunctionGrantedUnderAct disobeyed
    courtAtPlaceOfContempt : Prop) : Prop :=
  injunctionGrantedUnderAct ∧ disobeyed ∧ courtAtPlaceOfContempt

/-- Section 268. Merchant notice must be in the language of its referenced contract. -/
def noticeLanguageConforms (contractLanguage noticeLanguage : String) : Prop :=
  contractLanguage = noticeLanguage

end QuebecLaw.ConsumerProtection.EnforcementAndRemedies
