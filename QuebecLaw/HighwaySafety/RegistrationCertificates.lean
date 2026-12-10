/-! Partial Highway Safety Code sections 18 through 38. -/
namespace QuebecLaw.HighwaySafety.RegistrationCertificates

/-- Sections 21 and 31.1. Value-based annual surcharge before regulatory timing
and calculation details. The fraction is (numerator, denominator) in cents. -/
def annualValueDuty (ageYears valueCents : Nat) (eligibleClass : Bool) : Nat × Nat :=
  if eligibleClass && ageYears ≤ 7 then (valueCents - 4000000, 100) else (0, 100)

def unpaidAmountsCanTriggerOperationBan (paragraph3AmountsUnpaid debtOfSpecifiedKind : Prop) :
    Prop := paragraph3AmountsUnpaid ∨ debtOfSpecifiedKind

def circulationBarredForPaymentsOrHeavyRegister (unpaidSpecifiedAmounts heavyVehicle
    ownerOrOperatorOnHeavyVehicleRegister : Prop) : Prop :=
  unpaidSpecifiedAmounts ∨ (heavyVehicle ∧ ¬ ownerOrOperatorOnHeavyVehicleRegister)

def circulationBarredBySection194 (societeDecisionInForce : Prop) : Prop := societeDecisionInForce

def publicHighwayOperationBarred (ministerProhibits manufacturerOrImporterRestrictsOffRoad
    militaryTypeMeetsRegulatoryConditions : Prop) : Prop :=
  ministerProhibits ∨ (manufacturerOrImporterRestrictsOffRoad ∧
    ¬ militaryTypeMeetsRegulatoryConditions)

def notifiedNonUseWaivesPeriodPayments (timelyNonUseNotice effectivePeriod : Prop) : Prop :=
  timelyNonUseNotice ∧ effectivePeriod

def reactivationBarTriggered (pastDueDate neitherPaidNorNotifiedAutoDebit
    receivedNonUseNotice : Prop) : Prop :=
  (pastDueDate ∧ neitherPaidNorNotifiedAutoDebit) ∨ receivedNonUseNotice

def reactivationApplicationCompliant (requestedWithinPaymentPeriod requiredFeesAndConditionsMet :
    Prop) : Prop := requestedWithinPaymentPeriod ∧ requiredFeesAndConditionsMet

inductive ProhibitedPersonalizedMessage where
  | falsePublicAuthority | carelessAboutRoadSafety | obsceneOrScandalous
  | promotesCriminalOffence | reservedOrForbiddenByLaw | violatesFrenchLanguageCharter
  deriving DecidableEq

def refusalOrInvalidationPermitted (plateNumberNoncompliant : Prop) : Prop :=
  plateNumberNoncompliant

def unpaidManagementFeePermitsInvalidation (feeUnpaid : Prop) : Prop := feeUnpaid

def damagedOrIllegibleCopyMustBeRenewed (registrationCopyDamagedOrIllegible : Prop) :
    Prop := registrationCopyDamagedOrIllegible


/-- Section 18. Trailer leasing exemption at most twelve months and up to 900 kg with specified conditions. -/
def leasedTrailerExemption
    (leaseMonths netMassKg : Nat) (trailerOrSemiTrailer contractOutsideQuebec ownerNoPermitRequired inLesseesPossession : Prop) : Prop :=
  leaseMonths ≤ 12 ∧ netMassKg ≤ 900 ∧ trailerOrSemiTrailer ∧ contractOutsideQuebec ∧ ownerNoPermitRequired ∧ inLesseesPossession

/-- Section 19. Six-month exemption for specified nonresident vehicles and proof upon request. -/
def nonResidentVehicleExemption
    (withinSixConsecutiveMonthsOfArrival nonResidentOwnsEligibleVehicle homeRegistration validHomePlate proofProvidedIfRequested : Prop) : Prop :=
  withinSixConsecutiveMonthsOfArrival ∧ nonResidentOwnsEligibleVehicle ∧ homeRegistration ∧ validHomePlate ∧ proofProvidedIfRequested

/-- Section 20. Foreign student, coopérant or trainee exemption during study or training, conditional on reciprocity. -/
def foreignStudentOrTraineeExemption
    (eligibleForeignPerson acquiredOutsideQuebec stayingDuringStudyOrTraining homeRegistration validPlate proofProvidedIfRequested reciprocalEntitlement : Prop) : Prop :=
  eligibleForeignPerson ∧ acquiredOutsideQuebec ∧ stayingDuringStudyOrTraining ∧ homeRegistration ∧ validPlate ∧ proofProvidedIfRequested ∧ reciprocalEntitlement

/-- Section 21. Initial registration requirements, value and engine duty gates, and separate prohibition predicates. -/
def initialRegistrationConditionsMet
    (regulatoryFormalitiesMet basicFeesDutiesAndInsurancePaid applicableContributionsPaid transportAuthorizationProvidedIfRequired valueDutyPaidIfDue engineRelatedDutiesPaidIfDue : Prop) : Prop :=
  regulatoryFormalitiesMet ∧ basicFeesDutiesAndInsurancePaid ∧ applicableContributionsPaid ∧ transportAuthorizationProvidedIfRequired ∧ valueDutyPaidIfDue ∧ engineRelatedDutiesPaidIfDue

/-- Section 22. Partnership vehicle registered in applying partner’s name. -/
def partnershipRegistrationCorrect
    (ownedByPartnership registeredToApplyingPartner : Prop) : Prop :=
  ownedByPartnership → registeredToApplyingPartner

/-- Section 23. Co-owned vehicle registered in applying co-owner’s name. -/
def coOwnedVehicleRegistrationCorrect
    (acquiredInCoOwnership registeredToApplyingCoOwner : Prop) : Prop :=
  acquiredInCoOwnership → registeredToApplyingCoOwner

/-- Section 24. Minor supplies parental authority consent or lawful custodian consent absent such authority, unless proving emancipation or trader status. -/
def minorRegistrationApplicationCompliant
    (provedEmancipationOrTraderStatus parentalAuthorityHolderExists writtenParentalConsent writtenLawfulCustodianConsent : Prop) : Prop :=
  provedEmancipationOrTraderStatus ∨ ((parentalAuthorityHolderExists → writtenParentalConsent) ∧ (¬ parentalAuthorityHolderExists → writtenLawfulCustodianConsent))

/-- Section 26. Mandatory refusal when applicant cannot establish qualifying ownership. -/
def registrationRefusalRequired
    (ownershipOrCoOwnershipOrPartnershipOwnershipProved : Prop) : Prop :=
  ¬ ownershipOrCoOwnershipOrPartnershipOwnershipProved

/-- Section 27. Registrant signs upon receipt, with authority’s mark or authorized signature. -/
def registrationCertificateCompliant
    (registrantSignedOnReceipt societeMark authorizedSignature : Prop) : Prop :=
  registrantSignedOnReceipt ∧ (societeMark ∨ authorizedSignature)

/-- Section 28. Changes reported with payments and within thirty days while registered. -/
def registrationChangeNoticeCompliant
    (daysAfterChange : Nat) (registrationInEffect coveredInformationChanged timelyChangeNoticeDuringRegistration notifiedWhenSection311PaymentMade : Prop) : Prop :=
  (coveredInformationChanged → notifiedWhenSection311PaymentMade) ∧ ((registrationInEffect ∧ coveredInformationChanged) → daysAfterChange ≤ 30 ∧ timelyChangeNoticeDuringRegistration)

/-- Section 29. Temporary certificate at rear-window upper left or prescribed alternate. -/
def temporaryCertificatePlacementCompliant
    (upperLeftRearWindow alternateLocationPrescribed : Prop) : Prop :=
  upperLeftRearWindow ∨ alternateLocationPrescribed

/-- Section 30. Secure plate at rear or regulated alternate, or front and rear when two required. -/
def platePlacementCompliant
    (twoPrescribed firmlyAttached rearOrPrescribedAlternate frontAndRear : Prop) : Prop :=
  firmlyAttached ∧ (twoPrescribed → frontAndRear) ∧ (¬ twoPrescribed → rearOrPrescribedAlternate)

/-- Section 31. Affix stickers on plate at regulated locations. -/
def validationStickerPlacementCompliant
    (atRegulatedPositionOnRegistrationPlate : Prop) : Prop :=
  atRegulatedPositionOnRegistrationPlate

/-- Section 31.1. Periodic payment, waiver for notified non-use, bar on reactivation and renewal/authorization gates. -/
def ongoingRegistrationPaymentsCompliant
    (exemptByRegulation paymentRequirementsMetOnSchedule : Prop) : Prop :=
  exemptByRegulation ∨ paymentRequirementsMetOnSchedule

/-- Section 32. Authorized inscription, unobstructed legibility and lighting for rear plate. -/
def plateVisibilityCompliant
    (onlySocieteAuthorizedInscriptions legibleUnobstructed rearMounted sufficientlyLit : Prop) : Prop :=
  onlySocieteAuthorizedInscriptions ∧ legibleUnobstructed ∧ (rearMounted → sufficientlyLit)

/-- Section 32.1. Permitted characters and legibility plus six barred personalized-message categories, including reversed reading. -/
def plateNumberCompliant
    (validCharacters compatibleWithNumberingSystem easyToRead notConfusable personalized : Prop)
    (conveysMessageIncludingReversed : ProhibitedPersonalizedMessage → Prop) : Prop :=
  validCharacters ∧ compatibleWithNumberingSystem ∧ easyToRead ∧ notConfusable ∧
    (personalized → ∀ category, ¬ conveysMessageIncludingReversed category)

/-- Section 32.2. Activation and vehicle association before use, within prescribed terms. -/
def personalizedPlateActivationCompliant
    (activatedBeforeUse linkedToVehicleInRegister deadlineAndConditionsMet : Prop) : Prop :=
  activatedBeforeUse ∧ linkedToVehicleInRegister ∧ deadlineAndConditionsMet

/-- Section 32.3. Periodic fee persists even when plate unused or vehicle transfer or loss of authorization occurs. -/
def personalizedPlateManagementFeeDue
    (personalizedPlateHolder : Prop) : Prop :=
  personalizedPlateHolder

/-- Section 32.4. Request replacement and pay prescribed fees. Refund prior fee in specified invalidation case. -/
def invalidatedPersonalizedPlateReplacementCompliant
    (requestedReplacement paidPrescribedFee invalidatedUnderSection321Paragraph3 reimbursedSection104Fee : Prop) : Prop :=
  requestedReplacement ∧ paidPrescribedFee ∧ (invalidatedUnderSection321Paragraph3 → reimbursedSection104Fee)

/-- Section 32.5. Regulations set reuse conditions for another person with eligible record. -/
def personalizedNumberReusePermitted
    (differentPersonHasRegistrationOrLicenceFile regulatoryConditionsMet : Prop) : Prop :=
  differentPersonHasRegistrationOrLicenceFile ∧ regulatoryConditionsMet

/-- Section 33. Officer may require cleaning of hard-to-read dirty plate, driver must comply. -/
def plateCleaningDutyApplies
    (dirtMakesPlateDifficultToRead peaceOfficerRequestedCleaning : Prop) : Prop :=
  dirtMakesPlateDifficultToRead ∧ peaceOfficerRequestedCleaning

/-- Section 34. Bars confusing plates and stickers subject to statutory exceptions. -/
def similarPlateOrStickerProhibited
    (couldBeConfusedWithOfficialPlateOrSticker requiredByOtherQuebecLaw qualifyingPlateUnderSection618Paragraph19 : Prop) : Prop :=
  couldBeConfusedWithOfficialPlateOrSticker ∧ ¬ requiredByOtherQuebecLaw ∧ ¬ qualifyingPlateUnderSection618Paragraph19

/-- Section 35. Registration document or regulated copy, ten-day exception, proof of insurance, IRP original rule and covered lease or loan documents. -/
def vehicleDocumentsCarriedCompliantly
    (daysSinceRegistration : Nat) (certificateOrRegulatedCopy insuranceAttestation irpIssued irpOriginalOrRegimeException shortLeaseOrDealerLoan leaseOrLoanDocumentation : Prop) : Prop :=
  insuranceAttestation ∧ (10 < daysSinceRegistration → certificateOrRegulatedCopy) ∧ (irpIssued → irpOriginalOrRegimeException) ∧ (shortLeaseOrDealerLoan → leaseOrLoanDocumentation)

/-- Section 36. Documents handed over on request and returned after examination. -/
def vehicleDocumentInspectionCompliant
    (peaceOfficerRequested handedOverForExamination examinationFinished promptlyReturned : Prop) : Prop :=
  (peaceOfficerRequested → handedOverForExamination) ∧ (examinationFinished → promptlyReturned)

/-- Section 37. Required replacement request for illegible, damaged or inaccurate registration item, or fresh copy if copy damaged or illegible. -/
def registrationReplacementRequestRequired
    (registeredPerson illegibleDamagedOrInaccurateOriginalPlateOrSticker : Prop) : Prop :=
  registeredPerson ∧ illegibleDamagedOrInaccurateOriginalPlateOrSticker

/-- Section 38. Replacement on proof of listed defect, destruction, loss, theft or error and payment. -/
def societeMustReplaceRegistrationItem
    (eligibleDefectLossOrTheftProved regulatoryFeePaid : Prop) : Prop :=
  eligibleDefectLossOrTheftProved ∧ regulatoryFeePaid

end QuebecLaw.HighwaySafety.RegistrationCertificates
