namespace QuebecLaw.HistoricalTruckTransport.Provisions001To044

/-- The instrument-level archive identifies repeal effective 21 July 1998. -/
def historicalScope (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableVersion ∧ dateYYYYMMDD < 19980721

/-- C-5.1, s. 1. -/
def paidTrailerDrawingWithinActScope (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (remuneratedTrailerOrSemiTrailerDrawing : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (remuneratedTrailerOrSemiTrailerDrawing)

/-- C-5.1, s. 2. -/
def truckLeaseWritingAndDurationGate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (writtenContract specifiesStartAndTerminationConditions : Prop) (termDays : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (writtenContract ∧ specifiesStartAndTerminationConditions ∧ 30 ≤ termDays)

/-- C-5.1, s. 3. -/
def licenceEvidencesCommissionPrivilege
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (commissionDecisionConfersPrivilege licenceDocumentsPrivilege : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (commissionDecisionConfersPrivilege ∧ licenceDocumentsPrivilege)

/-- C-5.1, s. 4. -/
def truckingLicenceTransferProhibited (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (truckingLicenceTransfer : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (truckingLicenceTransfer)

/-- C-5.1, s. 5. -/
def licenceIdentityAndIssueDetails (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (licenseeName address dateOfIssue : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (licenseeName ∧ address ∧ dateOfIssue)

/-- C-5.1, s. 6. -/
def licenceAuthenticationGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (commissionMark qualifyingOfficialSignature : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (commissionMark ∨ qualifyingOfficialSignature)

/-- C-5.1, s. 7. -/
def newLicenceOnPrivilegeAmendment (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (commissionAmendedPrivilege : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (commissionAmendedPrivilege)

/-- C-5.1, s. 8. -/
def replacementApplicationDue (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (illegibleLicence damagedLicence : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (illegibleLicence ∨ damagedLicence)

/-- C-5.1, s. 9. -/
def replacementByCommissionGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (qualifyingConditionDeclared feePaid : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (qualifyingConditionDeclared ∧ feePaid)

/-- C-5.1, s. 10. -/
def licenceIssuanceRequired
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (requirementsMet qualificationsMet : Prop) (objectorProvedLikelyPublicInterestDetriment : Bool) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (requirementsMet ∧ qualificationsMet ∧ objectorProvedLikelyPublicInterestDetriment = false)

/-- C-5.1, s. 11. -/
def licenceApplicantIneligible
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (holdsSuspendedLicence previouslyHeldLicenceCancelledWithinLastTwoYears : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (holdsSuspendedLicence ∨ previouslyHeldLicenceCancelledWithinLastTwoYears)

/-- C-5.1, s. 12. -/
def qualificationDemonstrationOnPrescribedForm
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (prescribedForm requiredQualificationInformation : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (prescribedForm ∧ requiredQualificationInformation)

/-- C-5.1, s. 13. -/
def substitutedApplicationDocumentAllowed
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (substitutionPrescribedByGovernmentRegulation : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (substitutionPrescribedByGovernmentRegulation)

/-- C-5.1, s. 14. -/
def publicHearingMandatoryOnServiceImpact
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (interestedObjector commissionSatisfiedOfImpactOnLicensedServices likelyPublicInterestDetriment : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (interestedObjector ∧
    commissionSatisfiedOfImpactOnLicensedServices ∧ likelyPublicInterestDetriment)

/-- C-5.1, s. 15. -/
def userInterestsReceivePrimaryEmphasis (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (commissionAssessingPublicInterestInObjection : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (commissionAssessingPublicInterestInObjection)

/-- C-5.1, s. 16. -/
def outsideQuebecApplicantEvidenceException
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (domicileOrHeadOfficeOutsideQuebec qualifyingCertificateProducedWithApplication : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (domicileOrHeadOfficeOutsideQuebec ∧ qualifyingCertificateProducedWithApplication)

/-- C-5.1, s. 17. -/
def emergencyTemporaryLicencePower (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (emergency governmentConditionsMet timeLimited : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (emergency ∧ governmentConditionsMet ∧ timeLimited)

/-- C-5.1, s. 18. -/
def subcontractApplicationExemptFromSectionFifteen
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (servicesUnderQualifyingSubcontract regulationsSatisfied : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (servicesUnderQualifyingSubcontract ∧ regulationsSatisfied)

/-- C-5.1, s. 19. -/
def tractorOperatorExemptFromSectionFifteen
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (naturalPerson drawingConsignorTrailerWithOwnTractor : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (naturalPerson ∧ drawingConsignorTrailerWithOwnTractor)

/-- C-5.1, s. 20. -/
def livestockCarriageExemptFromSectionFifteen (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (carriesLivestock : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (carriesLivestock)

/-- C-5.1, s. 21. -/
def corporateApplicantRefusalGround
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (corporateApplicant directorOrOfficerFailsRequirements : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (corporateApplicant ∧ directorOrOfficerFailsRequirements)

/-- C-5.1, s. 22. -/
def priorOffenceRefusalTiming (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (qualifyingConvictionOrPlea : Prop) (fullYearsElapsed : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (qualifyingConvictionOrPlea ∧ fullYearsElapsed < 5)

/-- C-5.1, s. 23. -/
def licenceValidForRightfulHolder (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (rightfulHolder : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (rightfulHolder)

/-- C-5.1, s. 24. -/
def temporaryAuthorizationAfterAssetSaleApplicationGate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (qualifyingConditionalAssetSale requiredDocumentsAndDutiesProvided : Prop) (daysAfterSigning : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (qualifyingConditionalAssetSale ∧ requiredDocumentsAndDutiesProvided ∧ daysAfterSigning ≤ 60)

/-- C-5.1, s. 25. -/
def temporaryOperatorDeemedLicenceHolder (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (authorizedTemporarilyUnderLicence : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (authorizedTemporarilyUnderLicence)

/-- C-5.1, s. 26. -/
def licensedActivityConformity
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (carriesOnAuthorizedActivity compliesWithLicenceContents : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (carriesOnAuthorizedActivity ∧ compliesWithLicenceContents)

/-- C-5.1, s. 27. -/
def licenceMustBeReturnedWhenActivityCeases (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (holderCeasedActivities : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (holderCeasedActivities)

/-- C-5.1, s. 28. -/
def woodTransportWithinQuebecAuthorized
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (truckingLicenceHolder qualifyingWood transportedWithinQuebec : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (truckingLicenceHolder ∧ qualifyingWood ∧ transportedWithinQuebec)

/-- C-5.1, s. 29. -/
def vehicleAndDriverCompliance
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (vehiclesMeetHighwaySafetyCode driversHoldAppropriateLicence : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (vehiclesMeetHighwaySafetyCode ∧ driversHoldAppropriateLicence)

/-- C-5.1, s. 30. -/
def licenseeMustFurnishRequestedInformation
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (commissionRequested considersNecessaryForDuties : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (commissionRequested ∧ considersNecessaryForDuties)

/-- C-5.1, s. 31. -/
def saaqMustNotifyRegistrationCancellation
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (qualifyingRoadVehicle usedByLicensee registrationCancelled : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (qualifyingRoadVehicle ∧ usedByLicensee ∧ registrationCancelled)

/-- C-5.1, s. 32. -/
def commissionMayRequireOperationReport (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (receivedSectionThirtyOneNotice : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (receivedSectionThirtyOneNotice)

/-- C-5.1, s. 33. -/
def attorneyDesignationRequired (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (noQuebecDomicileOrEstablishment : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (noQuebecDomicileOrEstablishment)

/-- C-5.1, s. 34. -/
def licenseeMustSatisfyAdditionalRegulation
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (obligationPrescribedByGovernmentRegulation : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (obligationPrescribedByGovernmentRegulation)

/-- C-5.1, s. 35. -/
def commissionMayInitiateLicenceReview
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (ownInitiative attorneyGeneralRequest interestedPersonRequest : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (ownInitiative ∨ attorneyGeneralRequest ∨ interestedPersonRequest)

/-- C-5.1, s. 36. -/
def falseRepresentationsSuspensionOrRevocationGround
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (commissionOfOpinionLicenceObtainedByFalseRepresentations : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (commissionOfOpinionLicenceObtainedByFalseRepresentations)

/-- C-5.1, s. 37. -/
def correctiveMeasuresAlternativeGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (groundUnderSectionThirtySixTwoOrThree : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (groundUnderSectionThirtySixTwoOrThree)

/-- C-5.1, s. 38. -/
def licenseeObservationMinimumWindow (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (daysAllowed : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (10 ≤ daysAllowed)

/-- C-5.1, s. 39. -/
def failureToComplySanctionGround (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (failedCorrectiveOrder failedPersonalUndertaking : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (failedCorrectiveOrder ∨ failedPersonalUndertaking)

/-- C-5.1, s. 40. -/
def saaqPenaltyNoticeSuspensionGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (notifiedBySaaq qualifyingPenaltyImposed : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (notifiedBySaaq ∧ qualifyingPenaltyImposed)

/-- C-5.1, s. 41. -/
def saaqUndischargedPenaltyRevocationGate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (notifiedBySaaq qualifyingUndischargedPenalty : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (notifiedBySaaq ∧ qualifyingUndischargedPenalty)

/-- C-5.1, s. 42. -/
def operationReportRevocationGround
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (reportNotFiledOnTime reportContainsFalseInformation reportShowsOverSixMonthsOfInactivity : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (reportNotFiledOnTime ∨ reportContainsFalseInformation ∨ reportShowsOverSixMonthsOfInactivity)

/-- C-5.1, s. 43. -/
def suspensionOrRevocationEffectiveDate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (communicationDate : Nat) (laterSpecifiedDate : Option Nat) (date : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (date = laterSpecifiedDate.getD communicationDate ∧ (∀ later, laterSpecifiedDate = some later → communicationDate < later))

/-- C-5.1, s. 44. -/
def commissionMustNotifySaaq (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (licenceSuspensionOrRevocation : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (licenceSuspensionOrRevocation)

end QuebecLaw.HistoricalTruckTransport.Provisions001To044
