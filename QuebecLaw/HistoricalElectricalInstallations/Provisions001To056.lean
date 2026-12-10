namespace QuebecLaw.HistoricalElectricalInstallations.Provisions001To056

/-- The Building Act replaced this chapter on October 1, 2002. A later case needs
    independent verification of both the version and a saving provision. -/
def historicalApplicability (verifiedApplicableVersion verifiedSaving : Prop)
    (dateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableVersion ∧ (dateYYYYMMDD < 20021001 ∨ verifiedSaving)

/-- Section 1. Mine exclusion under M-13.1 section 218. -/
def mineExcludedFromAct (historical mineWithinHistoricalMiningActSection218 : Prop) : Prop :=
  historical ∧ (mineWithinHistoricalMiningActSection218)

/-- Section 2. Expanded public building classification. -/
def publicBuildingDefinition (historical coveredByPublicBuildingsSafetyAct
    coveredWorkplaceOrConstructionSite garageOver600SquareMetres
    coveredTransformerRoomOrInstallation : Prop) : Prop :=
  historical ∧ (coveredByPublicBuildingsSafetyAct ∨ coveredWorkplaceOrConstructionSite ∨
    garageOver600SquareMetres ∨ coveredTransformerRoomOrInstallation)

/-- Section 3. Required plans before work and copy on request. -/
def plansAndSpecificationsDutyComplies (historical regulatedWork holdsRequiredPlansBeforeWork
    plansContainPrescribedInformation regieRequestedCopy copySent : Prop) : Prop :=
  historical ∧ ((regulatedWork → holdsRequiredPlansBeforeWork ∧ plansContainPrescribedInformation) ∧
    (regieRequestedCopy → copySent))

/-- Section 4. Advance declaration, prescribed grouped filings and superior-force exception. -/
def workDeclarationComplies (historical coveredNoConnectionWork timelyDeclaration
    qualifyingSingleDeclaration licenceHolderPreventedBySuperiorForce declaredAsSoonAsPossible :
    Prop) : Prop :=
  historical ∧ (coveredNoConnectionWork → timelyDeclaration ∨ qualifyingSingleDeclaration ∨
    (licenceHolderPreventedBySuperiorForce ∧ declaredAsSoonAsPossible))

/-- Section 5. Prior licence requirement and statutory exceptions. -/
def chiefJourneymanLicenceRequired (historical electricalWorkAsChiefJourneyman statutoryException :
    Prop) : Prop :=
  historical ∧ (electricalWorkAsChiefJourneyman ∧ ¬ statutoryException)

/-- Section 5.1. Licence requirements do not apply to covered lightning protection work. -/
def lightningProtectionLicenceException (historical workForLightningProtection : Prop) : Prop :=
  historical ∧ (workForLightningProtection)

/-- Section 6. Conditional authorization and declaration for network connection. -/
def networkConnectionConditionsMet (historical coveredUtilityConnection regiePermission
    signedLicenceHolderComplianceDeclaration regulatoryException : Prop) : Prop :=
  historical ∧ (coveredUtilityConnection → ((regiePermission ∧
    signedLicenceHolderComplianceDeclaration) ∨ regulatoryException))

/-- Section 7. Authority to inspect electrical installations. -/
def regieInspectionAuthorityApplies (historical electricalInstallation regieInspector : Prop) : Prop
    :=
  historical ∧ (electricalInstallation ∧ regieInspector)

/-- Section 8. Government regulation of licence issue, term, fees, declarations and inspection. -/
def regulationMaySetLicenceTermsOrDeclarationRequirements (historical
    coveredLicenceTermsOrDeclarationOrInspectionMatters : Prop) : Prop :=
  historical ∧ (coveredLicenceTermsOrDeclarationOrInspectionMatters)

/-- Section 8.1. Responsible fee payers. -/
def inspectionFeesPayable (historical inspectionFeesContemplatedUnderSection8
    employerOfChiefJourneyman orLicenceHolderAsApplicable : Prop) : Prop :=
  historical ∧ (inspectionFeesContemplatedUnderSection8 ∧ (employerOfChiefJourneyman ∨
    orLicenceHolderAsApplicable))

/-- Section 8.2. Cross-reference to inspection fee interest and regulation-based early-payment discount. -/
def inspectionFeeInterestRuleApplies (historical inspectionFeesContemplatedUnderSection8 : Prop) :
    Prop :=
  historical ∧ (inspectionFeesContemplatedUnderSection8)

/-- Section 9. Written order for alterations and separately modeled imminent-danger response deadline. -/
def alterationOrderAvailable (historical inspectorIssuesWrittenOrder holderOrOwner
    coveredNecessaryAlterations : Prop) : Prop :=
  historical ∧ (inspectorIssuesWrittenOrder ∧ holderOrOwner ∧ coveredNecessaryAlterations)

/-- Section 10. Regulatory authority over approval, standards and exemptions. -/
def electricalStandardsRegulationWithinScope (historical
    coveredMaterialsApprovalsProceduresOrExemptions : Prop) : Prop :=
  historical ∧ (coveredMaterialsApprovalsProceduresOrExemptions)

/-- Section 10.1. Alternative equipment approval on equal safety finding. -/
def alternativeEquipmentMayBeApproved (historical caseDeterminedByRegulation
    regieFindsEquivalentSafety : Prop) : Prop :=
  historical ∧ (caseDeterminedByRegulation ∧ regieFindsEquivalentSafety)

/-- Section 11. Utility or municipal station work exclusion under control and direction. -/
def utilityStationWorkExcluded (historical coveredUtilityOrMunicipalElectricalStationWork
    byOwnEmployeesUnderUtilityOrMunicipalControl : Prop) : Prop :=
  historical ∧ (coveredUtilityOrMunicipalElectricalStationWork ∧
    byOwnEmployeesUnderUtilityOrMunicipalControl)

/-- Section 13. Partial occupation triggers whole-structure classification. -/
def entireStructureDeemedPublicBuilding (historical buildingOrConstruction
    partlyOccupiedAsDefinedPublicBuilding : Prop) : Prop :=
  historical ∧ (buildingOrConstruction ∧ partlyOccupiedAsDefinedPublicBuilding)

/-- Section 14. Immediate stoppage order on reason to believe contravention. -/
def stopWorkOrderAvailable (historical authorizedInspectorOrPolice reasonableBeliefOfViolation
    coveredWork : Prop) : Prop :=
  historical ∧ (authorizedInspectorOrPolice ∧ reasonableBeliefOfViolation ∧ coveredWork)

/-- Section 15. Compensation subject to Public Service Act. -/
def inspectorCompensationMustFollowPublicServiceAct (historical
    inspectorOrOtherOfficerRequiredToAdministerAct : Prop) : Prop :=
  historical ∧ (inspectorOrOtherOfficerRequiredToAdministerAct)

/-- Section 16. Access at reasonable hours for statutory duties. -/
def reasonableHourAccessAuthorized (historical regieOrAppointedInspector reasonableHour
    forStatutoryDuties : Prop) : Prop :=
  historical ∧ (regieOrAppointedInspector ∧ reasonableHour ∧ forStatutoryDuties)

/-- Section 16.1. Ministerial conferment of inspector powers on other persons. -/
def ministerMayConferInspectorPowers (historical recipientNotInspectorAppointedUnderSection38 :
    Prop) : Prop :=
  historical ∧ (recipientNotInspectorAppointedUnderSection38)

/-- Section 17. Act does not impose covered liability, even after inspection. -/
def actDoesNotImposeDefectLiability (historical coveredRegiePerson
    lossFromCoveredDefectRegulationOrOrder : Prop) : Prop :=
  historical ∧ (coveredRegiePerson ∧ lossFromCoveredDefectRegulationOrOrder)

/-- Section 19. Written and limited delegation to eligible recipient. -/
def regieWrittenDelegationComplies (historical eligibleBoardStaffOrCommittee
    recipientGrantedSpecifiedFunctions inWriting : Prop) : Prop :=
  historical ∧ (eligibleBoardStaffOrCommittee ∧ recipientGrantedSpecifiedFunctions ∧ inWriting)

/-- Section 20. Common A-2/A-3 licensing prerequisites, with valid work scope separately modeled. -/
def chiefJourneymanLicenceEligible (historical chiefJourneyman atLeastTwoYearsJourneymanPractice
    passedPrescribedExams paidFees : Prop) : Prop :=
  historical ∧ (chiefJourneyman ∧ atLeastTwoYearsJourneymanPractice ∧ passedPrescribedExams ∧
    paidFees)

/-- Section 23. Renewal on application, fee and continuing eligibility, with annual April 1 expiration. -/
def licenceRenewalAvailable (historical holderApplied paysPrescribedFees evidenceConditionsStillMet
    : Prop) : Prop :=
  historical ∧ (holderApplied ∧ paysPrescribedFees ∧ evidenceConditionsStillMet)

/-- Section 24. Issue by competent authority under regulation. -/
def regieLicenceIssueComplies (historical issuedByRegie followsPrescribedRegulation : Prop) : Prop
    :=
  historical ∧ (issuedByRegie ∧ followsPrescribedRegulation)

/-- Section 27. Collection and remittance of named fees and fines. -/
def feeCollectionComplies (historical coveredFeeOrFine collectedByRegie remittedToFinanceMinister :
    Prop) : Prop :=
  historical ∧ (coveredFeeOrFine ∧ collectedByRegie ∧ remittedToFinanceMinister)

/-- Section 28. Government apprenticeship rulemaking. -/
def apprenticeshipRulesMayBeSet (historical
    governmentDeterminesMannerAndDurationOfLicencePreparation : Prop) : Prop :=
  historical ∧ (governmentDeterminesMannerAndDurationOfLicencePreparation)

/-- Section 29. Government-approved choice of code for exam programme. -/
def examinationCodeSelectionAuthorized (historical regieSelectsPermissibleCode governmentApproval :
    Prop) : Prop :=
  historical ∧ (regieSelectsPermissibleCode ∧ governmentApproval)

/-- Section 30. Classification examination demonstration authority. -/
def examinationDemonstrationMayBeRequired (historical
    regieRequestsPracticalOrTheoreticalDemonstrationForClassification : Prop) : Prop :=
  historical ∧ (regieRequestsPracticalOrTheoreticalDemonstrationForClassification)

/-- Section 31. Six offence categories. -/
def offenceApplies (historical falseLicenceOrConnectionStatement officialObstructed unlicensedWork
    nonrenewal feeDefault otherViolation : Prop) : Prop :=
  historical ∧ (falseLicenceOrConnectionStatement ∨ officialObstructed ∨ unlicensedWork ∨ nonrenewal
    ∨ feeDefault ∨ otherViolation)

/-- Section 31.1. Default sentencing and person/conviction multipliers modeled separately. -/
def defaultFineRangeApplies (historical section31Offence noOtherSentenceProvided : Prop) : Prop :=
  historical ∧ (section31Offence ∧ noOtherSentenceProvided)

/-- Section 31.2. Daily offence for section 9 order noncompliance. -/
def dailyOrderNoncomplianceOffenceApplies (historical section9Order violatedOrderDuringGivenDay :
    Prop) : Prop :=
  historical ∧ (section9Order ∧ violatedOrderDuringGivenDay)

/-- Section 34. Ground and pre-decision notice, with 30-day contestation and continuation rules separately modeled. -/
def licenceSuspensionOrCancellationProcedureComplies (historical sufficientReason
    writtenNoticePerAdministrativeJusticeAct atLeastTenDaysForObservations : Prop) : Prop :=
  historical ∧ (sufficientReason ∧ writtenNoticePerAdministrativeJusticeAct ∧
    atLeastTenDaysForObservations)

/-- Section 35. Discipline on second paragraph grounds with notice and observations. -/
def chiefJourneymanDisciplineAvailable (historical contraryInstallation
    licenceObtainedByFalseRepresentations noticeAndObservationOpportunity : Prop) : Prop :=
  historical ∧ ((contraryInstallation ∨ licenceObtainedByFalseRepresentations) ∧
    noticeAndObservationOpportunity)

/-- Section 35.1. Reconsideration grounds, no extant contestation and filing by mail within 30 days of receipt. -/
def reconsiderationAvailable (historical qualifyingSection35Decision alreadyContested
    groundNewFactsProceduralOrClerical registeredMailWithin30DaysOfReceipt : Prop) : Prop :=
  historical ∧ (qualifyingSection35Decision ∧ ¬ alreadyContested ∧
    groundNewFactsProceduralOrClerical ∧ registeredMailWithin30DaysOfReceipt)

/-- Section 35.2. Commissioner contestation measured from decision rather than receipt. -/
def commissionerContestationAvailable (historical qualifyingDecision
    chiefJourneymanSuspendedOrCancelled filedWithin30DaysOfDecision noticeContainsPrescribedItems :
    Prop) : Prop :=
  historical ∧ (qualifyingDecision ∧ chiefJourneymanSuspendedOrCancelled ∧
    filedWithin30DaysOfDecision ∧ noticeContainsPrescribedItems)

/-- Section 36. Cumulative one- and five-year limitation periods. -/
def penalCommencementWithinLimit (historical withinOneYearFromProsecutorAwareness
    noMoreThanFiveYearsFromOffence : Prop) : Prop :=
  historical ∧ (withinOneYearFromProsecutorAwareness ∧ noMoreThanFiveYearsFromOffence)

/-- Section 37. Ordinary civil recovery of fees without prejudice to offence proceeding. -/
def ordinaryFeeRecoveryActionAvailable (historical feesExigible attorneyGeneralName
    competentCivilCourt : Prop) : Prop :=
  historical ∧ (feesExigible ∧ attorneyGeneralName ∧ competentCivilCourt)

/-- Section 38. Statutory inspector purpose and scope. -/
def inspectorAppointmentPurposeWithinScope (historical
    enforcementLicenceVerificationInspectionOrReporting : Prop) : Prop :=
  historical ∧ (enforcementLicenceVerificationInspectionOrReporting)

/-- Section 41. Government appointment and industry representation. -/
def advisoryBoardAppointmentAvailable (historical governmentAppoints
    qualifiesAsRepresentativeOfInterestedEntities : Prop) : Prop :=
  historical ∧ (governmentAppoints ∧ qualifiesAsRepresentativeOfInterestedEntities)

/-- Section 43. Draft publication and 45-day objection notice. -/
def draftRegulationProcedureComplies (historical publishedInGazette
    containsFortyFiveDayObjectionNotice : Prop) : Prop :=
  historical ∧ (publishedInGazette ∧ containsFortyFiveDayObjectionNotice)

/-- Section 44. Submission, Government adoption, Gazette notice and separately modeled effective date. -/
def regulationAdoptionComplies (historical submittedAfterRequiredPeriodOrExamination
    governmentAdopted noticeAndAmendmentsPublished : Prop) : Prop :=
  historical ∧ (submittedAfterRequiredPeriodOrExamination ∧ governmentAdopted ∧
    noticeAndAmendmentsPublished)


/-- Section 9. An imminent source of danger makes delay impermissible. -/
def alterationTimingComplies (historical imminentDanger completedWithoutDelay
    completedWithinRegulatedTime : Prop) : Prop :=
  historical ∧ ((imminentDanger → completedWithoutDelay) ∧
    (¬ imminentDanger → completedWithinRegulatedTime))

inductive ChiefJourneymanLicence where
  | a2 | a3
  deriving DecidableEq

/-- Section 20. Both classes require work under the chief journeyman's responsibility. -/
def licensedWorkWithinScope (historical chiefJourneymanResponsible
    workOnPublicBuildingsForSingleOwner workOnThoseOwnerInstallations
    workOnFixedPrefabricatedBuildingsForManufacturer workOnThoseManufacturerInstallations :
    Prop) (licence : ChiefJourneymanLicence) : Prop :=
  historical ∧ chiefJourneymanResponsible ∧
    (match licence with
      | .a2 => workOnPublicBuildingsForSingleOwner ∨ workOnThoseOwnerInstallations
      | .a3 => workOnFixedPrefabricatedBuildingsForManufacturer ∨
        workOnThoseManufacturerInstallations)

def minimumJourneymanPracticeYears : Nat := 2

/-- Section 23. Expiry recurs on April 1 each year. -/
def licenceAnnualExpiryMonthDay : Nat × Nat := (4, 1)

/-- Sections 31.1–31.2. Whole dollar ordinary ranges. -/
def baseFineRangeDollars (legalPerson : Bool) : Nat × Nat :=
  if legalPerson then (700, 1400) else (325, 700)

/-- Section 31.1. Count of prior convictions determines the applicable multiplier. -/
def defaultOffenceFineRangeDollars (legalPerson : Bool) (priorConvictions : Nat) : Nat × Nat :=
  let base := baseFineRangeDollars legalPerson
  let multiplier := min 3 (priorConvictions + 1)
  (base.1 * multiplier, base.2 * multiplier)

/-- Section 34. Ordinary loss of qualification gives three months; death gives six. -/
def allowedContinuationMonths (chiefJourneymanDied : Bool) : Nat :=
  if chiefJourneymanDied then 6 else 3

def section34ContestationTimely (daysAfterReceipt : Nat) : Prop := daysAfterReceipt ≤ 30

/-- Section 44. A regulation takes effect at publication or a later fixed date. -/
def regulationEffectiveDateComplies (publicationDate effectiveDate : Nat)
    (laterDateFixedInRegulation : Prop) : Prop :=
  (¬ laterDateFixedInRegulation ∧ effectiveDate = publicationDate) ∨
    (laterDateFixedInRegulation ∧ publicationDate < effectiveDate)

end QuebecLaw.HistoricalElectricalInstallations.Provisions001To056
