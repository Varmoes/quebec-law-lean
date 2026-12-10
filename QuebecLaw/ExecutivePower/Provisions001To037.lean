namespace QuebecLaw.ExecutivePower.Provisions001To037

/-- Verification covers the applicable archived version and the specific exercise of authority. -/
structure Applicability where
  verified : Prop

/-- E-18, s. 4. Numbered paragraphs present and not marked repealed in both archives. -/
def listedOfficeParagraphs : List Nat :=
  [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 12, 13, 14, 16, 17, 18, 23, 24, 27, 31, 32, 33, 37, 38, 39, 40, 41]

/-- E-18, s. 1. -/
def vestedExecutiveAuthority (scope : Applicability)
    (matterWithinQuebecJurisdiction equivalentHistoricalGovernorPower quebecLegislatureCompetent royalPrerogativeRespected : Prop) : Prop :=
  scope.verified ∧ (matterWithinQuebecJurisdiction ∧ equivalentHistoricalGovernorPower ∧ quebecLegislatureCompetent ∧ royalPrerogativeRespected)

/-- E-18, s. 2. -/
def sentenceCommutationOrRemission (scope : Applicability)
    (section1AuthorityApplies offenceAgainstQuebecLaw provincialLegislativeAuthorityExtendsToOffence : Prop) : Prop :=
  scope.verified ∧ (section1AuthorityApplies ∧ (offenceAgainstQuebecLaw ∨ provincialLegislativeAuthorityExtendsToOffence))

/-- E-18, s. 2.1. -/
def lieutenantGovernorStaffAppointment (scope : Applicability)
    (appointedByLieutenantGovernor executiveSecretaryOrNecessaryOfficeStaff : Prop) : Prop :=
  scope.verified ∧ (appointedByLieutenantGovernor ∧ executiveSecretaryOrNecessaryOfficeStaff)

/-- E-18, s. 2.2. -/
def lieutenantGovernorOfficeEmploymentTerms (scope : Applicability)
    (subjectIsExecutiveSecretaryOrOfficeStaff termsFixedByConseilDuTresor : Prop) : Prop :=
  scope.verified ∧ (subjectIsExecutiveSecretaryOrOfficeStaff ∧ termsFixedByConseilDuTresor)

/-- E-18, s. 3. -/
def executiveCouncilMembership (scope : Applicability)
    (appointedByLieutenantGovernor : Prop) : Prop :=
  scope.verified ∧ (appointedByLieutenantGovernor)

/-- E-18, s. 4. -/
def listedExecutiveAppointment (scope : Applicability)
    (councilMember appointedByLieutenantGovernor underGreatSeal : Prop) (numberedOffice : Nat) : Prop :=
  scope.verified ∧ (councilMember ∧ appointedByLieutenantGovernor ∧ underGreatSeal ∧ numberedOffice ∈ listedOfficeParagraphs)

/-- E-18, s. 6. -/
def primeMinisterPresides (scope : Applicability)
    (holdsOfficeOfPrimeMinister : Prop) : Prop :=
  scope.verified ∧ (holdsOfficeOfPrimeMinister)

/-- E-18, s. 7. -/
def executiveAnnualIndemnity (scope : Applicability)
    (coveredMember : Prop) (isPrimeMinister : Bool) (statutoryBase annualAddition : Nat) : Prop :=
  scope.verified ∧ (coveredMember ∧ 100 * annualAddition = (if isPrimeMinister then 105 else 75) * statutoryBase)

/-- E-18, s. 8. -/
def executiveIndemnitiesFundedFromRevenue (scope : Applicability)
    (amountUnderSection7 paidFromConsolidatedRevenueFund : Prop) : Prop :=
  scope.verified ∧ (amountUnderSection7 → paidFromConsolidatedRevenueFund)

/-- E-18, s. 9. -/
def executiveOrderInForce (scope : Applicability)
    (orderUnderSection9 : Prop) (orderDay relevantDay : Nat) : Prop :=
  scope.verified ∧ (orderUnderSection9 ∧ orderDay ≤ relevantDay)

/-- E-18, s. 10. -/
def secretaryDelegation (scope : Applicability)
    (responsibilityVestedUnderSection10 delegatedOrSubdelegatedBySecretaryGeneral inWriting specifiedConditionsScopeAndTermRespected : Prop) : Prop :=
  scope.verified ∧ (responsibilityVestedUnderSection10 ∧ delegatedOrSubdelegatedBySecretaryGeneral ∧ inWriting ∧ specifiedConditionsScopeAndTermRespected)

/-- E-18, s. 10.1. -/
def primeMinisterSecretaryRank (scope : Applicability)
    (holdsExecutiveSecretaryToPrimeMinisterOffice : Prop) : Prop :=
  scope.verified ∧ (holdsExecutiveSecretaryToPrimeMinisterOffice)

/-- E-18, s. 11. -/
def temporaryExecutiveAuthority (scope : Applicability)
    (temporaryByOrderInCouncil appointedCouncilMemberUnderSection3 isOrBecomesAssemblyMember : Prop) : Prop :=
  scope.verified ∧ (temporaryByOrderInCouncil ∧ appointedCouncilMemberUnderSection3 ∧ isOrBecomesAssemblyMember)

/-- E-18, s. 11.0.1. -/
def formerPremierAdministrativeSupportLimits (scope : Applicability)
    (formerPrimeMinister verifiedServicePeriod payrollAndGovernmentStandardsRespected : Prop) (officeSquareMetres chosenStaffCount combinedAnnualPay politicalAttacheMax : Nat) : Prop :=
  scope.verified ∧ (formerPrimeMinister ∧ verifiedServicePeriod ∧ payrollAndGovernmentStandardsRespected ∧ officeSquareMetres ≤ 100 ∧ chosenStaffCount ≤ 2 ∧ combinedAnnualPay ≤ politicalAttacheMax)

/-- E-18, s. 11.0.2. -/
def formerPremierSupportUseAllowed (scope : Applicability)
    (transitionOrFormerOfficeRequest personalUse professionalUse partisanUse : Prop) : Prop :=
  scope.verified ∧ (transitionOrFormerOfficeRequest ∧ ¬ personalUse ∧ ¬ professionalUse ∧ ¬ partisanUse)

/-- E-18, s. 11.0.3. -/
def extendedFormerPremierProtectionEligibility (scope : Applicability)
    (serviceInParagraph1Or3 verifiedMinisterialThreatAssessmentWarrantsExtension : Prop) : Prop :=
  scope.verified ∧ (serviceInParagraph1Or3 ∧ verifiedMinisterialThreatAssessmentWarrantsExtension)

/-- E-18, s. 11.0.4. -/
def formerPremierMissionSupportEligibility (scope : Applicability)
    (formerPrimeMinister missionOutsideQuebec governmentMission sittingPrimeMinisterRequested eligibleDestination resourcesAvailable : Prop) : Prop :=
  scope.verified ∧ (formerPrimeMinister ∧ missionOutsideQuebec ∧ (governmentMission ∨ sittingPrimeMinisterRequested) ∧ eligibleDestination ∧ resourcesAvailable)

/-- E-18, s. 11.1. -/
def orderPublicationComplies (scope : Applicability)
    (gazettePublished validDeferralForPublicInterestStatedInOrder : Prop) (daysAfterOrder : Nat) : Prop :=
  scope.verified ∧ ((gazettePublished ∧ daysAfterOrder ≤ 30) ∨ validDeferralForPublicInterestStatedInOrder)

/-- E-18, s. 11.2. -/
def orderNoticeSubstitution (scope : Applicability)
    (regulationPrescribesCase titleSupportsAccess dateNumberAndPageCountStated : Prop) : Prop :=
  scope.verified ∧ (regulationPrescribesCase ∧ titleSupportsAccess ∧ dateNumberAndPageCountStated)

/-- E-18, s. 11.3. -/
def noticeRegulationProcedure (scope : Applicability)
    (informationCommissionAdviceObtained secretaryGeneralPublishedDraftAndNotice : Prop) (noticeWaitingDays : Nat) : Prop :=
  scope.verified ∧ (informationCommissionAdviceObtained ∧ secretaryGeneralPublishedDraftAndNotice ∧ 45 ≤ noticeWaitingDays)

/-- E-18, s. 11.4. -/
def orderNoticeRegulationInForce (scope : Applicability)
    (madeUnderSection112 gazettePublished : Prop) (publicationDay : Nat) (laterFixedDay : Option Nat) (relevantDay : Nat) : Prop :=
  scope.verified ∧ (madeUnderSection112 ∧ gazettePublished ∧ publicationDay ≤ laterFixedDay.getD publicationDay ∧ laterFixedDay.getD publicationDay ≤ relevantDay)

/-- E-18, s. 11.5. -/
def ministerOfficeStaffAppointment (scope : Applicability)
    (appointedByMinister executiveSecretaryOrNecessaryOfficeStaff : Prop) : Prop :=
  scope.verified ∧ (appointedByMinister ∧ executiveSecretaryOrNecessaryOfficeStaff)

/-- E-18, s. 11.6. -/
def ministerOfficeEmploymentTerms (scope : Applicability)
    (executiveSecretaryOrOfficeStaff termsDeterminedByConseilDuTresor : Prop) : Prop :=
  scope.verified ∧ (executiveSecretaryOrOfficeStaff ∧ termsDeterminedByConseilDuTresor)

/-- E-18, s. 11.7. -/
def officeStaffEthicsRegulation (scope : Applicability)
    (commissionerAppointedUnderC231 consultedPremier adoptedByRegulation gazettePublished : Prop) : Prop :=
  scope.verified ∧ (commissionerAppointedUnderC231 ∧ consultedPremier ∧ adoptedByRegulation ∧ gazettePublished)

/-- E-18, s. 11.8. -/
def officeStaffAdvisoryOpinionDuty (scope : Applicability)
    (writtenStaffRequestAboutEthicsObligations writtenReasonedOpinionProvided : Prop) : Prop :=
  scope.verified ∧ (writtenStaffRequestAboutEthicsObligations → writtenReasonedOpinionProvided)

/-- E-18, s. 11.9. -/
def ethicsGuidelinesPublication (scope : Applicability)
    (coversStaffEthicsRules containsPersonalInformation : Prop) : Prop :=
  scope.verified ∧ (coversStaffEthicsRules ∧ ¬ containsPersonalInformation)

/-- E-18, s. 11.10. -/
def ethicsInquiryAndReporting (scope : Applicability)
    (premierWrittenRequest responsibleMinisterWrittenRequest commissionerOwnInitiative inquiryCompleted sentToStaffMinisterPremier requesterNotificationApplicable requesterInformedOfFindings : Prop) : Prop :=
  scope.verified ∧ ((premierWrittenRequest ∨ responsibleMinisterWrittenRequest ∨ commissionerOwnInitiative) ∧ (inquiryCompleted → sentToStaffMinisterPremier ∧ (requesterNotificationApplicable → requesterInformedOfFindings)))

/-- E-18, s. 17. -/
def publicHealthAgreementAuthority (scope : Applicability)
    (governmentAuthorizesHealthMinister eligibleGovernmentOrMunicipalCounterparty conformsToQuebecInterestsAndConstitutionalRights jointPublicHealthProject : Prop) : Prop :=
  scope.verified ∧ (governmentAuthorizesHealthMinister ∧ eligibleGovernmentOrMunicipalCounterparty ∧ conformsToQuebecInterestsAndConstitutionalRights ∧ jointPublicHealthProject)

/-- E-18, s. 18. -/
def municipalAgreementImplementation (scope : Applicability)
    (municipalityPartyToDivisionAgreement councilResolution implementationActsOrExpenditureRequired : Prop) : Prop :=
  scope.verified ∧ (municipalityPartyToDivisionAgreement ∧ councilResolution ∧ implementationActsOrExpenditureRequired)

/-- E-18, s. 19. -/
def publicHealthAdvanceAndRepayment (scope : Applicability)
    (qualifyingPartyShare advancedFromConsolidatedRevenueFund repayableToFund collected redepositedAsSoonAsCollected : Prop) (share amount : Nat) : Prop :=
  scope.verified ∧ (qualifyingPartyShare ∧ advancedFromConsolidatedRevenueFund ∧ amount ≤ share ∧ repayableToFund ∧ (collected → redepositedAsSoonAsCollected))

/-- E-18, s. 4, second paragraph. Appointment is in the same manner. -/
def additionalExecutiveAppointment (scope : Applicability)
    (councilMember governmentDesignatesForSection9SecondParagraph underGreatSeal : Prop) : Prop :=
  scope.verified ∧ councilMember ∧ governmentDesignatesForSection9SecondParagraph ∧ underGreatSeal

/-- E-18, s. 7, last paragraph. The other office does not add an indemnity
    or entertainment allowance to those of the Prime Minister. -/
def primeMinisterSeparateOfficeAllowanceBar (scope : Applicability)
    (primeMinisterConcurrentlyHoldsSection4Office : Prop) : Prop :=
  scope.verified ∧ primeMinisterConcurrentlyHoldsSection4Office

/-- E-18, s. 9. Powers and duties follow the transferred branch or entrusted duties. -/
def executiveTransferredAuthority (scope : Applicability)
    (validTransferOrEntrustment inScopeOfBranchOrDuties equivalentToSourceMinisterAuthority : Prop) :
    Prop :=
  scope.verified ∧ validTransferOrEntrustment ∧ inScopeOfBranchOrDuties ∧
    equivalentToSourceMinisterAuthority

/-- E-18, s. 11(2). The acting role is triggered by absence from the capital. -/
def executiveCouncilVicePresidentActs (scope : Applicability)
    (councilMember appointedVicePresidentByOrder presidentAbsentFromCapital : Prop) : Prop :=
  scope.verified ∧ councilMember ∧ appointedVicePresidentByOrder ∧ presidentAbsentFromCapital

/-- E-18, s. 11(3). Appointed functions are exercised gratuitously. -/
def temporaryFunctionsGratuitous (scope : Applicability)
    (appointmentUnderSection11 noCompensationForThoseFunctions : Prop) : Prop :=
  scope.verified ∧ (appointmentUnderSection11 → noCompensationForThoseFunctions)

/-- E-18, s. 11(4). Government power extends to establishing the quorum. -/
def councilQuorumOrderWithinAuthority (scope : Applicability)
    (governmentFixesExecutiveCouncilQuorum : Prop) : Prop :=
  scope.verified ∧ governmentFixesExecutiveCouncilQuorum

/-- E-18, s. 11.0.1. Extension expressed as a numerator in months with
    denominator daysInFractionalServiceYear, subject to independently verified day counts. -/
def formerPremierExtensionNumerator (completeYears fractionDays daysInFractionalServiceYear : Nat) :
    Nat :=
  min (12 * daysInFractionalServiceYear)
    (3 * (completeYears * daysInFractionalServiceYear + fractionDays))

def formerPremierExtensionCalculation (scope : Applicability)
    (completeYears fractionDays daysInFractionalServiceYear extensionNumerator : Nat) : Prop :=
  scope.verified ∧ 0 < daysInFractionalServiceYear ∧ fractionDays < daysInFractionalServiceYear ∧
    extensionNumerator =
      formerPremierExtensionNumerator completeYears fractionDays daysInFractionalServiceYear

/-- E-18, s. 11.0.2. The applicable three-month day and qualifying first
    provision date are established externally, using the correct departure anchor. -/
def administrativeSupportStart (scope : Applicability)
    (threeMonthDay : Nat) (firstSupportDay : Option Nat) (startDay : Nat) : Prop :=
  scope.verified ∧ startDay = min threeMonthDay (firstSupportDay.getD threeMonthDay)

/-- E-18, s. 11.8. Distinguishes opinion publicity from the Commissioner's
    separate inquiry and reporting authority. -/
def advisoryOpinionPublicationAllowed (scope : Applicability)
    (publicationByRequester writtenConsentFromRequester : Prop) : Prop :=
  scope.verified ∧ (publicationByRequester ∨ writtenConsentFromRequester)

end QuebecLaw.ExecutivePower.Provisions001To037
