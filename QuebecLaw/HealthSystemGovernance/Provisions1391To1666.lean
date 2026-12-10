namespace QuebecLaw.HealthSystemGovernance.Provisions1391To1666

/-- Evidence of enactment, controlling version, and temporal applicability in a concrete case. -/
structure Context where
  sectionApplies : Nat → Prop

/-- Section 1471. Models collective expertise across all seven areas in first appointments, excluding the chair and chief executive officer from this profile rule. -/
def firstBoardCollectiveExpertise (c : Context)
    (firstBoardAppointment coveredMembers healthAndSocialServicesManagement propertyManagement informationResourcesManagement financeAndAccounting humanResourcesAndLabourRelationsDevelopment governanceOrEthics auditPerformanceQualityOrRisk : Prop)
    : Prop :=
  c.sectionApplies 1471 ∧
    (firstBoardAppointment ∧ coveredMembers ∧ healthAndSocialServicesManagement ∧ propertyManagement ∧ informationResourcesManagement ∧ financeAndAccounting ∧ humanResourcesAndLabourRelationsDevelopment ∧ governanceOrEthics ∧ auditPerformanceQualityOrRisk)

/-- Section 1472. Models displacement of the listed state-enterprise governance requirements for the first CEO appointment. -/
def firstChiefExecutiveRecommendationAndProfileDisplaced (c : Context)
    (firstChiefExecutiveAppointment section33RecommendationOrProfileRule : Prop)
    : Prop :=
  c.sectionApplies 1472 ∧
    (firstChiefExecutiveAppointment ∧ section33RecommendationOrProfileRule)

/-- Section 1473. Models temporary exercise of the board’s powers before the board is established. -/
def chiefExecutiveExercisesBoardPowers (c : Context)
    (presidentAndChiefExecutiveOfficer boardNotYetEstablished : Prop)
    : Prop :=
  c.sectionApplies 1473 ∧
    (presidentAndChiefExecutiveOfficer ∧ boardNotYetEstablished)

/-- Section 1474. Models transfer of eligible employees identified before October 1, 2024. -/
def ministryEmployeesTransferredAtAgreedDate (c : Context)
    (ministryEmployee employmentConditionsPermit agreedTransferDate : Prop)
    (identified : Nat)
    : Prop :=
  c.sectionApplies 1474 ∧
    (ministryEmployee ∧ employmentConditionsPermit ∧ agreedTransferDate ∧ identified < 20241001)

/-- Section 1475. Models representation continuity until completion of the relevant bargaining process. -/
def pretransferCertifiedAssociationContinues (c : Context)
    (transferredUnder1474 associationCertifiedAndPreviouslyRepresentingEmployee bargainingProcessNotComplete : Prop)
    : Prop :=
  c.sectionApplies 1475 ∧
    (transferredUnder1474 ∧ associationCertifiedAndPreviouslyRepresentingEmployee ∧ bargainingProcessNotComplete)

/-- Section 1476. Models equivalent network classification substitution. -/
def equivalentNetworkJobTitleReplacesFormerTitle (c : Context)
    (coveredTransferredEmployee equivalentNetworkTitleAndDescriptionExists : Prop)
    : Prop :=
  c.sectionApplies 1476 ∧
    (coveredTransferredEmployee ∧ equivalentNetworkTitleAndDescriptionExists)

/-- Section 1477. Models temporary permission for more than one certified association. -/
def multipleCertifiedAssociationsPermitted (c : Context)
    (coveredPersonnelClass assignedOutsideInstitution withinSection23ToJune252027Window : Prop)
    : Prop :=
  c.sectionApplies 1477 ∧
    (coveredPersonnelClass ∧ assignedOutsideInstitution ∧ withinSection23ToJune252027Window)

/-- Section 1478. Models public service mobility for tenured employees. -/
def tenuredTransferredEmployeePublicServiceMobility (c : Context)
    (transferredUnder1474 permanentTenureAtTransfer transferPositionOrPromotionSelectionUnderPublicServiceAct : Prop)
    : Prop :=
  c.sectionApplies 1478 ∧
    (transferredUnder1474 ∧ permanentTenureAtTransfer ∧ transferPositionOrPromotionSelectionUnderPublicServiceAct)

/-- Section 1479. Models right to request the Chair’s classification opinion. -/
def employeeMayRequestClassificationOpinion (c : Context)
    (eligibleUnder1478 appliedForTransferOrEnteredPromotionSelection : Prop)
    : Prop :=
  c.sectionApplies 1479 ∧
    (eligibleUnder1478 ∧ appliedForTransferOrEnteredPromotionSelection)

/-- Section 1480. Models public service reserve with prior classification. -/
def tenuredEmployeePlacedOnReserve (c : Context)
    (activitiesDiscontinued transferredUnder1474 permanentTenureAtTransfer : Prop)
    : Prop :=
  c.sectionApplies 1480 ∧
    (activitiesDiscontinued ∧ transferredUnder1474 ∧ permanentTenureAtTransfer)

/-- Section 1481. Models temporary assignment pending placement under section 100 of the Public Service Act. -/
def refusingTransferEmployeeTemporarilyAssigned (c : Context)
    (coveredPermanentEmployee refusedTransferUnderEmploymentConditions noChairAssignmentYet : Prop)
    : Prop :=
  c.sectionApplies 1481 ∧
    (coveredPermanentEmployee ∧ refusedTransferUnderEmploymentConditions ∧ noChairAssignmentYet)

/-- Section 1482. Models access to section 33 public service recourse in the tenured branch. -/
def transferredTenuredEmployeeDismissalRecourse (c : Context)
    (transferredUnder1474 dismissed permanentTenureAtTransfer collectiveRemedyRestrictionCleared : Prop)
    : Prop :=
  c.sectionApplies 1482 ∧
    (transferredUnder1474 ∧ dismissed ∧ permanentTenureAtTransfer ∧ collectiveRemedyRestrictionCleared)

/-- Section 1483. Models continued application of the specified employment rules in their pre-amalgamation form. -/
def formerOfficerEmploymentStandardsContinue (c : Context)
    (beforeFirstSection59Regulation applicableLegacyOfficerOrAdministratorRule section1475OverrideCleared : Prop)
    : Prop :=
  c.sectionApplies 1483 ∧
    (beforeFirstSection59Regulation ∧ applicableLegacyOfficerOrAdministratorRule ∧ section1475OverrideCleared)

/-- Section 1484. Models retention of health region and local network boundaries. -/
def preAmalgamationBoundaryContinuity (c : Context)
    (boundaryDeterminedBeforeAmalgamation noChangeUnderSection30Or31 : Prop)
    : Prop :=
  c.sectionApplies 1484 ∧
    (boundaryDeterminedBeforeAmalgamation ∧ noChangeUnderSection30Or31)

/-- Section 1485. Models conversion to the section 431 network. -/
def universityNetworkContinuesAtAmalgamation (c : Context)
    (legacyNetworkUnder4361 atAmalgamation : Prop)
    : Prop :=
  c.sectionApplies 1485 ∧
    (legacyNetworkUnder4361 ∧ atAmalgamation)

/-- Section 1486. Models successor committee status. -/
def universityNetworkManagementCommitteeContinues (c : Context)
    (legacyCommitteeUnder4362 atAmalgamation : Prop)
    : Prop :=
  c.sectionApplies 1486 ∧
    (legacyCommitteeUnder4362 ∧ atAmalgamation)

/-- Section 1487. Models administrative transfer of covered records to Santé Québec. -/
def incidentRegisterInformationTransfer (c : Context)
    (legacyNationalRegisterRecord atAmalgamation outsideExcludedTerritories : Prop)
    : Prop :=
  c.sectionApplies 1487 ∧
    (legacyNationalRegisterRecord ∧ atAmalgamation ∧ outsideExcludedTerritories)

/-- Section 1488. Models the Santé Québec board’s first-committee formation duty. -/
def boardSetsFirstNationalUsersCommitteeTerms (c : Context)
    (boardAct termsUnderSection87Paragraph2 firstNationalUsersCommittee : Prop)
    : Prop :=
  c.sectionApplies 1488 ∧
    (boardAct ∧ termsUnderSection87Paragraph2 ∧ firstNationalUsersCommittee)

/-- Section 1489. Models continuity of existing accident disclosure bylaws pending the replacement rules. -/
def existingAccidentDisclosureBylawContinues (c : Context)
    (amalgamatingInstitution2351Bylaw noSanteQuebecSection91RulesYet : Prop)
    : Prop :=
  c.sectionApplies 1489 ∧
    (amalgamatingInstitution2351Bylaw ∧ noSanteQuebecSection91RulesYet)

/-- Section 1490. Models ordinary report deadline with ordinal days. -/
def interimQuarterlyFinancialReportDeadline (c : Context)
    (beforeSection128Commences reportInPrescribedForm : Prop)
    (quarterEnd delivered : Nat)
    : Prop :=
  c.sectionApplies 1490 ∧
    (beforeSection128Commences ∧ reportInPrescribedForm ∧ quarterEnd ≤ delivered ∧ delivered ≤ quarterEnd + 30)

/-- Section 1491. Models ex officio membership. -/
def deputyMinisterIsTransitionCommitteeMember (c : Context)
    (ministerEstablishesTransitionCommittee isDeputyMinisterOfHealthAndSocialServices : Prop)
    : Prop :=
  c.sectionApplies 1491 ∧
    (ministerEstablishesTransitionCommittee ∧ isDeputyMinisterOfHealthAndSocialServices)

/-- Section 1492. Models an amalgamation route at the verified six-month date. -/
def listedIntegratedInstitutionsAmalgamate (c : Context)
    (coveredInstitutionUnderO72 atStatutorySixMonthDate : Prop)
    : Prop :=
  c.sectionApplies 1492 ∧
    (coveredInstitutionUnderO72 ∧ atStatutorySixMonthDate)

/-- Section 1493. Models the successor institution definition. -/
def amalgamatedInstitutionDefinition (c : Context)
    (partUsesTerm successorIsSanteQuebecInstitutionResultingOnAmalgamationDay : Prop)
    : Prop :=
  c.sectionApplies 1493 ∧
    (partUsesTerm ∧ successorIsSanteQuebecInstitutionResultingOnAmalgamationDay)

/-- Section 1494. Models Santé Québec party succession. -/
def amalgamatingInstitutionProceedingSuccession (c : Context)
    (amalgamation judicialOrAdministrativeProceedingWithPredecessorParty : Prop)
    : Prop :=
  c.sectionApplies 1494 ∧
    (amalgamation ∧ judicialOrAdministrativeProceedingWithPredecessorParty)

/-- Section 1495. Models Government succession to the listed hospital bond loans and associated sinking funds. -/
def listedBondRightsAndObligationsTransferToGovernment (c : Context)
    (bondLoanOfOneOfThreeNamedHospitals coveredRightsOrObligations : Prop)
    : Prop :=
  c.sectionApplies 1495 ∧
    (bondLoanOfOneOfThreeNamedHospitals ∧ coveredRightsOrObligations)

/-- Section 1496. Models Santé Québec’s corresponding deemed loan from the Minister of Finance. -/
def santeQuebecDeemedFinancingFundDebtor (c : Context)
    (bondLoanUnder1495 matchingTermsOfOriginalLoan : Prop)
    : Prop :=
  c.sectionApplies 1496 ∧
    (bondLoanUnder1495 ∧ matchingTermsOfOriginalLoan)

/-- Section 1497. Models interim establishment deed deeming. -/
def permitBecomesInterimEstablishmentDeed (c : Context)
    (legacySection437PermitHeldDayBeforeAmalgamation amalgamationOccurred noReplacementUnder48 : Prop)
    : Prop :=
  c.sectionApplies 1497 ∧
    (legacySection437PermitHeldDayBeforeAmalgamation ∧ amalgamationOccurred ∧ noReplacementUnder48)

/-- Section 1498. Models interim application of former classifications. -/
def legacyCentreClassificationsContinue (c : Context)
    (noFirstSection47BylawProvisionsInForce classificationUnderLegacySections85To87 : Prop)
    : Prop :=
  c.sectionApplies 1498 ∧
    (noFirstSection47BylawProvisionsInForce ∧ classificationUnderLegacySections85To87)

/-- Section 1499. Models interim performance of successor institution board functions. -/
def legacyInstitutionBoardMembersActUntilAppointment (c : Context)
    (memberDayBeforeAmalgamation amalgamationOccurred successorMembersNotAppointedUnder133 : Prop)
    : Prop :=
  c.sectionApplies 1499 ∧
    (memberDayBeforeAmalgamation ∧ amalgamationOccurred ∧ successorMembersNotAppointedUnder133)

/-- Section 1500. Models interim watchdog committee membership. -/
def watchdogCommitteeMembersContinue (c : Context)
    (memberOfLegacyWatchdogCommitteeDayBefore amalgamationOccurred notReappointedOrReplaced : Prop)
    : Prop :=
  c.sectionApplies 1500 ∧
    (memberOfLegacyWatchdogCommitteeDayBefore ∧ amalgamationOccurred ∧ notReappointedOrReplaced)

/-- Section 1501. Models one listed continuity route as a section 179 committee. -/
def legacySection209UsersCommitteeContinues (c : Context)
    (section209UsersCommitteeDayBefore unamalgamatedOrNamedPublicInstitution amalgamationOccurred : Prop)
    : Prop :=
  c.sectionApplies 1501 ∧
    (section209UsersCommitteeDayBefore ∧ unamalgamatedOrNamedPublicInstitution ∧ amalgamationOccurred)

/-- Section 1502. Models succession through section 160. -/
def integratedCentreAdvisoryCommitteeContinues (c : Context)
    (legacySection148AdvisoryCommitteeDayBefore concernsIntegratedCentreFacilities amalgamationOccurred : Prop)
    : Prop :=
  c.sectionApplies 1502 ∧
    (legacySection148AdvisoryCommitteeDayBefore ∧ concernsIntegratedCentreFacilities ∧ amalgamationOccurred)

/-- Section 1503. Models continuity in office. -/
def legacyInstitutionExecutiveContinues (c : Context)
    (appointedUnderO72Section10Or33 inOfficeDayBeforeAmalgamation amalgamationOccurred notReplacedOrReappointed : Prop)
    : Prop :=
  c.sectionApplies 1503 ∧
    (appointedUnderO72Section10Or33 ∧ inOfficeDayBeforeAmalgamation ∧ amalgamationOccurred ∧ notReplacedOrReappointed)

/-- Section 1504. Models temporary Government appointment route. -/
def interimGovernmentInstitutionExecutiveAppointment (c : Context)
    (coveredInstitutionExecutive section59EmploymentRegulationNotInForce : Prop)
    : Prop :=
  c.sectionApplies 1504 ∧
    (coveredInstitutionExecutive ∧ section59EmploymentRegulationNotInForce)

/-- Section 1505. Models appointment deeming when the new employment provisions commence. -/
def existingExecutiveDeemedAppointedAtRegulationCommencement (c : Context)
    (coveredExecutiveInOfficeAtSection59ProvisionsCommencement : Prop)
    : Prop :=
  c.sectionApplies 1505 ∧
    (coveredExecutiveInOfficeAtSection59ProvisionsCommencement)

/-- Section 1506. Models interim borrowing power. -/
def legacyBorrowingAuthorityContinues (c : Context)
    (officerAuthorizedUnderLegacyBorrowingPlanDayBefore amalgamationOccurred withinSameBorrowingPlan noFirstSanteQuebecPlan : Prop)
    : Prop :=
  c.sectionApplies 1506 ∧
    (officerAuthorizedUnderLegacyBorrowingPlanDayBefore ∧ amalgamationOccurred ∧ withinSameBorrowingPlan ∧ noFirstSanteQuebecPlan)

/-- Section 1507. Models geographically bounded amalgamation deeming for resource representation. -/
def regionalResourceAssociationAmalgamationDeeming (c : Context)
    (section30OfR2402Purpose sameHealthRegion twoOrMoreResourceAssociationsRecognized amalgamationUnder1492 : Prop)
    : Prop :=
  c.sectionApplies 1507 ∧
    (section30OfR2402Purpose ∧ sameHealthRegion ∧ twoOrMoreResourceAssociationsRecognized ∧ amalgamationUnder1492)

/-- Section 1508. Models automatic transfer to the local recognized resource association. -/
def outOfRegionResourceRepresentationMoves (c : Context)
    (governedResource memberOfAssociationInDifferentRegion recognizedLocalAssociation amalgamationOccurred : Prop)
    : Prop :=
  c.sectionApplies 1508 ∧
    (governedResource ∧ memberOfAssociationInDifferentRegion ∧ recognizedLocalAssociation ∧ amalgamationOccurred)

/-- Section 1509. Models direct successor appointment. -/
def professionalServicesDirectorBecomesMedicalProfessionalDirector (c : Context)
    (appointedUnderLegacy202 inOfficeDayBeforeWithAmalgamatingInstitution atAmalgamation : Prop)
    : Prop :=
  c.sectionApplies 1509 ∧
    (appointedUnderLegacy202 ∧ inOfficeDayBeforeWithAmalgamatingInstitution ∧ atAmalgamation)

/-- Section 1510. Models successor executive committee status under section 209. -/
def medicalCouncilExecutiveCommitteeContinues (c : Context)
    (coveredLegacyCouncilExecutiveCommittee atAmalgamation : Prop)
    : Prop :=
  c.sectionApplies 1510 ∧
    (coveredLegacyCouncilExecutiveCommittee ∧ atAmalgamation)

/-- Section 1511. Models continued force of the verified plan. -/
def institutionMedicalStaffingPlanContinues (c : Context)
    (legacyInstitutionPlanApproved noApprovedReplacementPlan : Prop)
    : Prop :=
  c.sectionApplies 1511 ∧
    (legacyInstitutionPlanApproved ∧ noApprovedReplacementPlan)

/-- Section 1512. Models limited continuation of professional terms. -/
def legacyPractitionerTermsContinueForSameFacilities (c : Context)
    (legacyAppointmentPrivilegeOrStatus practisingDayBeforeAmalgamation inSameFacilities notReplacedUnderNewAct : Prop)
    : Prop :=
  c.sectionApplies 1512 ∧
    (legacyAppointmentPrivilegeOrStatus ∧ practisingDayBeforeAmalgamation ∧ inSameFacilities ∧ notReplacedUnderNewAct)

/-- Section 1513. Models covered agreement provisions as terms prescribed under section 50 until the board prescribes new terms. -/
def interInstitutionAgreementDeemedBoardTerms (c : Context)
    (legacySection108AgreementBetweenAmalgamatingInstitutions qualifyingProfessionalServicesAgreement noNewTermsPrescribedUnder50 : Prop)
    : Prop :=
  c.sectionApplies 1513 ∧
    (legacySection108AgreementBetweenAmalgamatingInstitutions ∧ qualifyingProfessionalServicesAgreement ∧ noNewTermsPrescribedUnder50)

/-- Section 1514. Models automatic successor appointment to the head of the midwifery department. -/
def midwiferyServiceLeadBecomesDepartmentHead (c : Context)
    (appointedUnderLegacy2081 inOfficeDayBeforeAmalgamation atAmalgamation : Prop)
    : Prop :=
  c.sectionApplies 1514 ∧
    (appointedUnderLegacy2081 ∧ inOfficeDayBeforeAmalgamation ∧ atAmalgamation)

/-- Section 1515. Models council dissolution on amalgamation. -/
def midwivesCouncilDissolvedAtAmalgamation (c : Context)
    (legacySection2251CouncilOfAmalgamatingInstitution atAmalgamation : Prop)
    : Prop :=
  c.sectionApplies 1515 ∧
    (legacySection2251CouncilOfAmalgamatingInstitution ∧ atAmalgamation)

/-- Section 1516. Models the scope of interim exercise of executive functions. -/
def multidisciplinaryCouncilExecutiveFunctionsTransition (c : Context)
    (coveredLegacyExecutiveCommittee coveredFunction transitionPeriod : Prop)
    : Prop :=
  c.sectionApplies 1516 ∧
    (coveredLegacyExecutiveCommittee ∧ coveredFunction ∧ transitionPeriod)

/-- Section 1517. Models the legacy program’s eligibility for continuity. -/
def englishAccessProgramsTransitionScope (c : Context)
    (programDevelopedUnderO72Section76 verifiedApplicableTransitionPeriod : Prop)
    : Prop :=
  c.sectionApplies 1517 ∧
    (programDevelopedUnderO72Section76 ∧ verifiedApplicableTransitionPeriod)

/-- Section 1518. Models continuity of language recognition in its verified scope. -/
def santeQuebecDeemedLanguageRecognitionScope (c : Context)
    (recognizedPredecessorUnderCharter291 coveredSuccessorFacilities : Prop)
    : Prop :=
  c.sectionApplies 1518 ∧
    (recognizedPredecessorUnderCharter291 ∧ coveredSuccessorFacilities)

/-- Section 1519. Models request authority for partial withdrawal. -/
def boardMayRequestPartialRecognitionWithdrawal (c : Context)
    (boardRequest recognitionDeemedUnder1518 statutoryConditionsMet : Prop)
    : Prop :=
  c.sectionApplies 1519 ∧
    (boardRequest ∧ recognitionDeemedUnder1518 ∧ statutoryConditionsMet)

/-- Section 1520. Models the prior designation gate. -/
def formerSection508DesignationTransitionScope (c : Context)
    (legacyGovernmentDesignationUnder508 inPlaceDayBeforeAmalgamation : Prop)
    : Prop :=
  c.sectionApplies 1520 ∧
    (legacyGovernmentDesignationUnder508 ∧ inPlaceDayBeforeAmalgamation)

/-- Section 1521. Models prior operation gate for successor university hospital designation. -/
def universityHospitalCentreDesignationTransition (c : Context)
    (legacyUniversityHospitalDesignation operatingDayBeforeAmalgamation : Prop)
    : Prop :=
  c.sectionApplies 1521 ∧
    (legacyUniversityHospitalDesignation ∧ operatingDayBeforeAmalgamation)

/-- Section 1522. Models prior operation gate for successor affiliated university hospital classification. -/
def affiliatedUniversityHospitalDesignationTransition (c : Context)
    (legacyAffiliatedUniversityHospitalDesignation operatingDayBeforeAmalgamation : Prop)
    : Prop :=
  c.sectionApplies 1522 ∧
    (legacyAffiliatedUniversityHospitalDesignation ∧ operatingDayBeforeAmalgamation)

/-- Section 1523. Models the operation gate for successor university institute designation. -/
def universityInstituteDesignationTransition (c : Context)
    (legacyUniversityInstituteDesignation operatingDayBeforeAmalgamation : Prop)
    : Prop :=
  c.sectionApplies 1523 ∧
    (legacyUniversityInstituteDesignation ∧ operatingDayBeforeAmalgamation)

/-- Section 1524. Models the operation gate for successor affiliated university centre designation. -/
def affiliatedUniversityCentreDesignationTransition (c : Context)
    (legacyAffiliatedUniversityCentreDesignation operatingDayBeforeAmalgamation : Prop)
    : Prop :=
  c.sectionApplies 1524 ∧
    (legacyAffiliatedUniversityCentreDesignation ∧ operatingDayBeforeAmalgamation)

/-- Section 1525. Models re-use of grouped institution powers for the first statutory group. -/
def firstListedGroupedInstitutionPowers (c : Context)
    (institutionListedUnder1525 personInCoveredClass groupedInstitutionPower : Prop)
    : Prop :=
  c.sectionApplies 1525 ∧
    (institutionListedUnder1525 ∧ personInCoveredClass ∧ groupedInstitutionPower)

/-- Section 1526. Models re-use of grouped institution powers for the second statutory group. -/
def secondListedGroupedInstitutionPowers (c : Context)
    (institutionListedUnder1526 personInCoveredClass groupedInstitutionPower : Prop)
    : Prop :=
  c.sectionApplies 1526 ∧
    (institutionListedUnder1526 ∧ personInCoveredClass ∧ groupedInstitutionPower)

/-- Section 1527. Models Santé Québec’s duty to keep and update the membership list. -/
def groupedInstitutionListMaintained (c : Context)
    (institutionUnder1525Or1526 coveredPerson : Prop)
    : Prop :=
  c.sectionApplies 1527 ∧
    (institutionUnder1525Or1526 ∧ coveredPerson)

/-- Section 1528. Models successor territorial department of family medicine status under section 439. -/
def regionalGeneralMedicineDepartmentBecomesTerritorialDepartment (c : Context)
    (legacy4171RegionalDepartment atAmalgamation : Prop)
    : Prop :=
  c.sectionApplies 1528 ∧
    (legacy4171RegionalDepartment ∧ atAmalgamation)

/-- Section 1529. Models continuity of the previous regional plan until a replacement. -/
def regionalMedicalStaffingPlanContinuity (c : Context)
    (ministerialLegacy377RegionalPlan noApprovedReplacement : Prop)
    : Prop :=
  c.sectionApplies 1529 ∧
    (ministerialLegacy377RegionalPlan ∧ noApprovedReplacement)

/-- Section 1530. Models transfer of rights and obligations under listed agreements. -/
def legacyMinisterialAgreementRightsSuccession (c : Context)
    (agreementInForceDayBeforeAmalgamation listedAgreement ministerialRightOrObligation : Prop)
    : Prop :=
  c.sectionApplies 1530 ∧
    (agreementInForceDayBeforeAmalgamation ∧ listedAgreement ∧ ministerialRightOrObligation)

/-- Section 1531. Models temporary use of prior employment standards and scales. -/
def privateInstitutionFormerEmploymentStandardsContinue (c : Context)
    (privateInstitutionUnderAgreement beforeFirstSection487Regulation applicableFormerRegulationAsOfPriorDay : Prop)
    : Prop :=
  c.sectionApplies 1531 ∧
    (privateInstitutionUnderAgreement ∧ beforeFirstSection487Regulation ∧ applicableFormerRegulationAsOfPriorDay)

/-- Section 1532. Models deemed authorization under section 555 or 559. -/
def legacyPrivateOrSpecializedCentrePermitBecomesAuthorization (c : Context)
    (coveredSection437Permit inForceDayBeforeAmalgamation : Prop)
    : Prop :=
  c.sectionApplies 1532 ∧
    (coveredSection437Permit ∧ inForceDayBeforeAmalgamation)

/-- Section 1533. Models deemed accreditation under section 511. -/
def legacyAccreditationDeemedNewAccreditation (c : Context)
    (formerSection457Accreditation inForceDayBeforeAmalgamation amalgamationOccurred : Prop)
    : Prop :=
  c.sectionApplies 1533 ∧
    (formerSection457Accreditation ∧ inForceDayBeforeAmalgamation ∧ amalgamationOccurred)

/-- Section 1534. Models continued application of the prior Act and regulations. -/
def pendingApplicationUsesFormerRules (c : Context)
    (coveredApplication receivedBeforeAmalgamation : Prop)
    : Prop :=
  c.sectionApplies 1534 ∧
    (coveredApplication ∧ receivedBeforeAmalgamation)

/-- Section 1535. Models one former permit route deemed revocation or nonrenewal. -/
def legacyPermitRevocationCountsFor563 (c : Context)
    (purposeSection563FirstParagraph legacyPermitRevokedOrRenewalRefusedUnder446Or4461 : Prop)
    : Prop :=
  c.sectionApplies 1535 ∧
    (purposeSection563FirstParagraph ∧ legacyPermitRevokedOrRenewalRefusedUnder446Or4461)

/-- Section 1536. Models legacy offence treatment for the specified purpose. -/
def legacyOffenceCountsFor563 (c : Context)
    (purposeSection563SecondParagraph offenceUnderLegacyActOrRegulationsAsOfPriorDay : Prop)
    : Prop :=
  c.sectionApplies 1536 ∧
    (purposeSection563SecondParagraph ∧ offenceUnderLegacyActOrRegulationsAsOfPriorDay)

/-- Section 1537. Models transfer of provisional administration to Santé Québec. -/
def provisionalInstitutionAdministrationTransferred (c : Context)
    (ministerAdministeredInstitutionUnderLegacy490DayBefore atAmalgamation : Prop)
    : Prop :=
  c.sectionApplies 1537 ∧
    (ministerAdministeredInstitutionUnderLegacy490DayBefore ∧ atAmalgamation)

/-- Section 1538. Models transfer of provisional administration for the covered resources or residences. -/
def provisionalResourceOrResidenceAdministrationTransferred (c : Context)
    (institutionAdministeredCoveredResourceOrResidenceUnderLegacyRule atAmalgamation : Prop)
    : Prop :=
  c.sectionApplies 1538 ∧
    (institutionAdministeredCoveredResourceOrResidenceUnderLegacyRule ∧ atAmalgamation)

/-- Section 1539. Models interim use of predecessor centre classes and types. -/
def privateCentreUsesLegacyClasses (c : Context)
    (privateInstitutionOperatedCentre firstSection559RegulatoryProvisionsNotInForce : Prop)
    : Prop :=
  c.sectionApplies 1539 ∧
    (privateInstitutionOperatedCentre ∧ firstSection559RegulatoryProvisionsNotInForce)

/-- Section 1540. Models only the transitional authorization gate. -/
def preexistingPrivateDentalAgreementAuthorizationException (c : Context)
    (coveredPrivateFacility qualifyingPublicAgreementAndServicesOnMarch292023 withinAgreementScopeFromDecember132023 : Prop)
    : Prop :=
  c.sectionApplies 1540 ∧
    (coveredPrivateFacility ∧ qualifyingPublicAgreementAndServicesOnMarch292023 ∧ withinAgreementScopeFromDecember132023)

/-- Section 1541. Models grandfathered continued offerings. -/
def privateLongTermCareContinuity (c : Context)
    (privateInstitutionNotUnderAgreement coveredPermitDayBefore section1532AuthorityNotRevoked : Prop)
    : Prop :=
  c.sectionApplies 1541 ∧
    (privateInstitutionNotUnderAgreement ∧ coveredPermitDayBefore ∧ section1532AuthorityNotRevoked)

/-- Section 1542. Models deemed agreement between Santé Québec and the Minister of Public Security under section 645. -/
def publicSecurityFrameworkAgreementSuccession (c : Context)
    (coveredLegacyFrameworkAgreement atAmalgamation : Prop)
    : Prop :=
  c.sectionApplies 1542 ∧
    (coveredLegacyFrameworkAgreement ∧ atAmalgamation)

/-- Section 1543. Models default substitution for regulatory references to the operator. -/
def legacyOperatorReferenceReadAsNewAuthorizationHolder (c : Context)
    (coveredResidenceOrAddictionLodgingRegulation section557Or558AuthorizationHolder noListedException : Prop)
    : Prop :=
  c.sectionApplies 1543 ∧
    (coveredResidenceOrAddictionLodgingRegulation ∧ section557Or558AuthorizationHolder ∧ noListedException)

/-- Section 1544. Models transition without new authorization. -/
def privateFacilityServicesGrandfathered (c : Context)
    (coveredServicesUnderLegacySection108AgreementDayBefore coveredSection445Agreement amalgamationOccurred : Prop)
    : Prop :=
  c.sectionApplies 1544 ∧
    (coveredServicesUnderLegacySection108AgreementDayBefore ∧ coveredSection445Agreement ∧ amalgamationOccurred)

/-- Section 1545. Models deemed successor appointment under section 702. -/
def localComplaintsCommissionerDeemedAppointed (c : Context)
    (legacySection30LocalCommissioner inOfficeDayBefore atAmalgamation : Prop)
    : Prop :=
  c.sectionApplies 1545 ∧
    (legacySection30LocalCommissioner ∧ inOfficeDayBefore ∧ atAmalgamation)

/-- Section 1546. Models deemed successor appointment under section 705. -/
def assistantComplaintsCommissionerDeemedAppointed (c : Context)
    (legacySection30AssistantCommissioner inOfficeDayBefore atAmalgamation : Prop)
    : Prop :=
  c.sectionApplies 1546 ∧
    (legacySection30AssistantCommissioner ∧ inOfficeDayBefore ∧ atAmalgamation)

/-- Section 1547. Models deemed successor designation under section 712. -/
def medicalExaminerDeemedDesignated (c : Context)
    (legacySection42MedicalExaminer inOfficeDayBefore atAmalgamation : Prop)
    : Prop :=
  c.sectionApplies 1547 ∧
    (legacySection42MedicalExaminer ∧ inOfficeDayBefore ∧ atAmalgamation)

/-- Section 1548. Models interim jurisdiction. -/
def existingComplaintsJurisdictionContinues (c : Context)
    (coveredCommissionerExaminerOrReviewCommittee previouslyCoveredMatter boardHasNotEstablishedSuccessorJurisdiction : Prop)
    : Prop :=
  c.sectionApplies 1548 ∧
    (coveredCommissionerExaminerOrReviewCommittee ∧ previouslyCoveredMatter ∧ boardHasNotEstablishedSuccessorJurisdiction)

/-- Section 1549. Models deemed successor assistance and support functions under section 726. -/
def communityUserSupportOrganizationContinues (c : Context)
    (legacySection766MandateDayBefore atAmalgamation : Prop)
    : Prop :=
  c.sectionApplies 1549 ∧
    (legacySection766MandateDayBefore ∧ atAmalgamation)

/-- Section 1550. Models successor Santé Québec authorization or designation for covered personnel. -/
def legacyHealthInspectorAppointmentContinues (c : Context)
    (legacyMinisterialInspectionOrInvestigationAuthorityDayBefore atAmalgamation : Prop)
    : Prop :=
  c.sectionApplies 1550 ∧
    (legacyMinisterialInspectionOrInvestigationAuthorityDayBefore ∧ atAmalgamation)

/-- Section 1551. Models transfer of the administrative appointment only. -/
def assistedProcreationInspectorAppointmentContinues (c : Context)
    (legacySection25Or261AuthorityOnPriorDay section878Paragraph8InForce : Prop)
    : Prop :=
  c.sectionApplies 1551 ∧
    (legacySection25Or261AuthorityOnPriorDay ∧ section878Paragraph8InForce)

/-- Section 1552. Models continuation of covered inspection or investigation appointment. -/
def funeralInspectorAppointmentContinues (c : Context)
    (legacySection83Or85AuthorityOnPriorDay section882Paragraph25InForce : Prop)
    : Prop :=
  c.sectionApplies 1552 ∧
    (legacySection83Or85AuthorityOnPriorDay ∧ section882Paragraph25InForce)

/-- Section 1553. Models continuation of the inspection appointment. -/
def tanningInspectorAppointmentContinues (c : Context)
    (legacySection10InspectionAuthorityOnPriorDay section937InForce : Prop)
    : Prop :=
  c.sectionApplies 1553 ∧
    (legacySection10InspectionAuthorityOnPriorDay ∧ section937InForce)

/-- Section 1554. Models deemed continuity of inspection, investigation and analyst authority for the same purposes. -/
def cannabisOversightAppointmentContinues (c : Context)
    (coveredMinisterialAuthorityOrClassOnPriorDay section943InForce samePurpose : Prop)
    : Prop :=
  c.sectionApplies 1554 ∧
    (coveredMinisterialAuthorityOrClassOnPriorDay ∧ section943InForce ∧ samePurpose)

/-- Section 1555. Models transfer of administrative inspection or investigation appointment. -/
def hemaQuebecOversightAppointmentContinues (c : Context)
    (legacySection311Or312AuthorityOnPriorDay section1041InForce : Prop)
    : Prop :=
  c.sectionApplies 1555 ∧
    (legacySection311Or312AuthorityOnPriorDay ∧ section1041InForce)

/-- Section 1556. Models continuation of the administrative inspection appointment. -/
def medicalLaboratoryInspectorAppointmentContinues (c : Context)
    (legacySection65InspectionAuthorityOnPriorDay section1088InForce : Prop)
    : Prop :=
  c.sectionApplies 1556 ∧
    (legacySection65InspectionAuthorityOnPriorDay ∧ section1088InForce)

/-- Section 1557. Models continuity of appointments, classes or investigation designation within the same purpose. -/
def tobaccoOversightAppointmentContinues (c : Context)
    (coveredPriorSection32Or3801Authority section1102InForce samePurpose : Prop)
    : Prop :=
  c.sectionApplies 1557 ∧
    (coveredPriorSection32Or3801Authority ∧ section1102InForce ∧ samePurpose)

/-- Section 1558. Models succession of inspection or investigation appointment. -/
def maltreatmentOversightAppointmentContinues (c : Context)
    (legacySection224Or226AuthorityOnPriorDay section1118InForce : Prop)
    : Prop :=
  c.sectionApplies 1558 ∧
    (legacySection224Or226AuthorityOnPriorDay ∧ section1118InForce)

/-- Section 1559. Models successor authorization under section 18.1 with verified trigger timing. -/
def endOfLifeInspectorAppointmentContinues (c : Context)
    (legacySection21InspectionAuthorityBeforeSection1411 section1408InForce : Prop)
    : Prop :=
  c.sectionApplies 1559 ∧
    (legacySection21InspectionAuthorityBeforeSection1411 ∧ section1408InForce)

/-- Section 1560. Models temporary use of former sections 17–28. -/
def legacyUserRecordRulesContinue (c : Context)
    (santeQuebecUserRecord section238OfR221NotInForce : Prop)
    : Prop :=
  c.sectionApplies 1560 ∧
    (santeQuebecUserRecord ∧ section238OfR221NotInForce)

/-- Section 1561. Models temporary substitution for a designated organization reference. -/
def designatedOrganDonationOrganizationReferenceTransition (c : Context)
    (section200Reference section1034OfM192NotInForce qualifyingOrganization : Prop)
    : Prop :=
  c.sectionApplies 1561 ∧
    (section200Reference ∧ section1034OfM192NotInForce ∧ qualifyingOrganization)

/-- Section 1563. Models the legal registry gate for an advance request in the transition window. -/
def advanceRequestRegistryTransitionScope (c : Context)
    (section20Of2023Chapter15InForce section1424NotYetInForce coveredAdvanceRequestRecordedUnderTemporaryRule : Prop)
    : Prop :=
  c.sectionApplies 1563 ∧
    (section20Of2023Chapter15InForce ∧ section1424NotYetInForce ∧ coveredAdvanceRequestRecordedUnderTemporaryRule)

/-- Section 1566. Models the request-based RAMQ confirmation scope. -/
def interimHealthCoverageConfirmationScope (c : Context)
    (beforeR221Section203AndSection7627 requestByCoveredInstitutionOrSanteQuebec forQualifiedUserGuidance : Prop)
    : Prop :=
  c.sectionApplies 1566 ∧
    (beforeR221Section203AndSection7627 ∧ requestByCoveredInstitutionOrSanteQuebec ∧ forQualifiedUserGuidance)

/-- Section 1569. Models the legal disclosure gate for legacy user registry information. -/
def interimUserRegistryDisclosureScope (c : Context)
    (beforeSection7811 requestBySanteQuebecOrMinister coveredOrganizationPurpose : Prop)
    : Prop :=
  c.sectionApplies 1569 ∧
    (beforeSection7811 ∧ requestBySanteQuebecOrMinister ∧ coveredOrganizationPurpose)

/-- Section 1574. Models the administrative access gate for complaint records. -/
def interimComplaintRecordApplication (c : Context)
    (beforeR221Section17 requestByCoveredPerson accessUnderApplicableTransitionalConditions : Prop)
    : Prop :=
  c.sectionApplies 1574 ∧
    (beforeR221Section17 ∧ requestByCoveredPerson ∧ accessUnderApplicableTransitionalConditions)

/-- Section 1575. Models succession to the rights and obligations of transferred functions. -/
def santeQuebecSucceedsTransferredMinisterFunctions (c : Context)
    (ministerPreviouslyExercisedFunction functionAssignedToSanteQuebecByAct : Prop)
    : Prop :=
  c.sectionApplies 1575 ∧
    (ministerPreviouslyExercisedFunction ∧ functionAssignedToSanteQuebecByAct)

/-- Section 1576. Models automatic succession as a party without continuance of suit. -/
def santeQuebecSubstitutedInMinisterProceedings (c : Context)
    (ministerWasParty proceedingConcernsRightsOrObligationsUnder1575 : Prop)
    : Prop :=
  c.sectionApplies 1576 ∧
    (ministerWasParty ∧ proceedingConcernsRightsOrObligationsUnder1575)

/-- Section 1577. Models attribution of covered predecision notice to Santé Québec. -/
def ministerPriorNoticeDeemedSanteQuebecNotice (c : Context)
    (ministerNotifiedPriorNoticeUnderJ3Section5 rightsOrObligationsUnder1575 : Prop)
    : Prop :=
  c.sectionApplies 1577 ∧
    (ministerNotifiedPriorNoticeUnderJ3Section5 ∧ rightsOrObligationsUnder1575)

/-- Section 1578. Models transitional reference update to Inuit and Naskapi and G-1.021 health legislation. -/
def assistedProcreationLegacyCrossReferenceTransition (c : Context)
    (beforeR221Section192 interpretingA501Section44FirstSubparagraph : Prop)
    : Prop :=
  c.sectionApplies 1578 ∧
    (beforeR221Section192 ∧ interpretingA501Section44FirstSubparagraph)

/-- Section 1579. Models the RAMQ’s transitional forwarding permission under A-2.1. -/
def interimRamqInformationForwarding (c : Context)
    (beforeR221Section200 a21ConditionsSatisfied santeQuebecNeedsInformationForCoveredFunctions : Prop)
    : Prop :=
  c.sectionApplies 1579 ∧
    (beforeR221Section200 ∧ a21ConditionsSatisfied ∧ santeQuebecNeedsInformationForCoveredFunctions)

/-- Section 1580. Models limited RAMQ disclosure to Santé Québec. -/
def interimInsuredServicesInformationDisclosure (c : Context)
    (beforeR221Section203 insuredServicesBrokenDownByCoveredCategory noProfessionalNameOrAddress : Prop)
    : Prop :=
  c.sectionApplies 1580 ∧
    (beforeR221Section203 ∧ insuredServicesBrokenDownByCoveredCategory ∧ noProfessionalNameOrAddress)

/-- Section 1581. Models reading the reference as the former general Health Services and Social Services Act. -/
def coronersLegacyHealthActReference (c : Context)
    (beforeAmalgamation interpretingCoronersAct481ReferenceToInuitAndNaskapiHealthAct : Prop)
    : Prop :=
  c.sectionApplies 1581 ∧
    (beforeAmalgamation ∧ interpretingCoronersAct481ReferenceToInuitAndNaskapiHealthAct)

/-- Section 1582. Models temporary replacement of the M-19.2 section 10.3.4 reference by R-5 section 2.0.11. -/
def publicProtectorInterimOrganOrganizationReference (c : Context)
    (beforeR221Section217 interpretingP32Section15Paragraph63 : Prop)
    : Prop :=
  c.sectionApplies 1582 ∧
    (beforeR221Section217 ∧ interpretingP32Section15Paragraph63)

/-- Section 1583. Models the legal scope of transitional disclosure from covered RAMQ systems. -/
def interimRamqSystemsMinisterialDisclosureScope (c : Context)
    (beforeR221Section231Paragraph3 systemUnderR5Section2Paragraph6 informationWithinMinisterialDisclosureRule : Prop)
    : Prop :=
  c.sectionApplies 1583 ∧
    (beforeR221Section231Paragraph3 ∧ systemUnderR5Section2Paragraph6 ∧ informationWithinMinisterialDisclosureRule)

/-- Section 1584. Models one temporary substitution in the workers’ compensation regime. -/
def interimWorkersCompensationHealthReference (c : Context)
    (beforeR221Section238 interpretingA3Section55ThirdParagraph : Prop)
    : Prop :=
  c.sectionApplies 1584 ∧
    (beforeR221Section238 ∧ interpretingA3Section55ThirdParagraph)

/-- Section 1585. Models the temporary health-institution reference substitution in the third paragraph. -/
def interimIndustrialAccidentInstitutionReference (c : Context)
    (before2021Chapter27Section30 interpretingA3001Section150ThirdParagraph : Prop)
    : Prop :=
  c.sectionApplies 1585 ∧
    (before2021Chapter27Section30 ∧ interpretingA3001Section150ThirdParagraph)

/-- Section 1586. Models temporary updated health-system references for section 189. -/
def interimOccupationalDiseaseCareReference (c : Context)
    (before2021Chapter27Section55 interpretingA3001Section189Paragraph2 : Prop)
    : Prop :=
  c.sectionApplies 1586 ∧
    (before2021Chapter27Section55 ∧ interpretingA3001Section189Paragraph2)

/-- Section 1587. Models temporary omission of the agency definition. -/
def interimOhsAgencyDefinitionRemoved (c : Context)
    (before2021Chapter27Section122Paragraphs1To3 interpretingS21Section1AgencyDefinition : Prop)
    : Prop :=
  c.sectionApplies 1587 ∧
    (before2021Chapter27Section122Paragraphs1To3 ∧ interpretingS21Section1AgencyDefinition)

/-- Section 1588. Models replacement by Santé Québec or the applicable Nunavik or Cree board. -/
def interimEmployerProvisionAgencyReference (c : Context)
    (before2021Chapter27Section139Paragraph2 interpretingS21Section51FirstParagraphSubparagraph10 : Prop)
    : Prop :=
  c.sectionApplies 1588 ∧
    (before2021Chapter27Section139Paragraph2 ∧ interpretingS21Section51FirstParagraphSubparagraph10)

/-- Section 1589. Models replacement by Santé Québec or the applicable Nunavik or Cree board. -/
def interimHealthSafetyCommitteeAgencyReference (c : Context)
    (before2021Chapter27Section154Paragraph10 interpretingS21Section78Paragraph12 : Prop)
    : Prop :=
  c.sectionApplies 1589 ∧
    (before2021Chapter27Section154Paragraph10 ∧ interpretingS21Section78Paragraph12)

/-- Section 1590. Models temporary reference replacement to Santé Québec and the named regional boards. -/
def interimOhs107AgencyReference (c : Context)
    (beforeReplacementS21Section107 interpretingFormerS21Section107FirstParagraphSubparagraph2 : Prop)
    : Prop :=
  c.sectionApplies 1590 ∧
    (beforeReplacementS21Section107 ∧ interpretingFormerS21Section107FirstParagraphSubparagraph2)

/-- Section 1591. Models the interim special contract-content route. -/
def interimOhsHealthContractTerms (c : Context)
    (beforeReplacementS21Section109 contractWithSanteQuebecUnderFormer109 : Prop)
    : Prop :=
  c.sectionApplies 1591 ∧
    (beforeReplacementS21Section109 ∧ contractWithSanteQuebecUnderFormer109)

/-- Section 1592. Models replacement of agency references by Santé Québec and named regional boards. -/
def interimOhs110AgencyReference (c : Context)
    (before2021Chapter27Section173 interpretingS21Section110FirstParagraph : Prop)
    : Prop :=
  c.sectionApplies 1592 ∧
    (before2021Chapter27Section173 ∧ interpretingS21Section110FirstParagraph)

/-- Section 1593. Models the temporary replacement of the facility reference with the specified centre reference. -/
def interimOhs115CentreReference (c : Context)
    (before2021Chapter27Section175 interpretingS21Section115SecondParagraph : Prop)
    : Prop :=
  c.sectionApplies 1593 ∧
    (before2021Chapter27Section175 ∧ interpretingS21Section115SecondParagraph)

/-- Section 1594. Models temporary updated health statute and centre references. -/
def interimOhs117HealthActReference (c : Context)
    (before2021Chapter27Section177 interpretingS21Section117 : Prop)
    : Prop :=
  c.sectionApplies 1594 ∧
    (before2021Chapter27Section177 ∧ interpretingS21Section117)

/-- Section 1595. Models temporary substitution in the route for a physician’s nonacceptance or nonrenewal. -/
def interimOhs120PhysicianApplicationReference (c : Context)
    (before2021Chapter27Section180 interpretingS21Section120 : Prop)
    : Prop :=
  c.sectionApplies 1595 ∧
    (before2021Chapter27Section180 ∧ interpretingS21Section120)

/-- Section 1596. Models replacing agency by health region. -/
def interimOhs127HealthRegionReference (c : Context)
    (before2021Chapter27Section183 interpretingS21Section127IntroductoryClause : Prop)
    : Prop :=
  c.sectionApplies 1596 ∧
    (before2021Chapter27Section183 ∧ interpretingS21Section127IntroductoryClause)

/-- Section 1597. Models temporary reference to Santé Québec or the relevant regional board. -/
def interimOhs130AgencyReference (c : Context)
    (before2021Chapter27Section185 interpretingS21Section130SecondParagraph : Prop)
    : Prop :=
  c.sectionApplies 1597 ∧
    (before2021Chapter27Section185 ∧ interpretingS21Section130SecondParagraph)

/-- Section 1598. Models Santé Québec responsibility and deemed establishment, issuance or maintenance. -/
def prehospitalAdministrativeInstrumentSuccession (c : Context)
    (listedPrehospitalInstrumentFromMinister underLegacyActAsOfPriorDay : Prop)
    : Prop :=
  c.sectionApplies 1598 ∧
    (listedPrehospitalInstrumentFromMinister ∧ underLegacyActAsOfPriorDay)

/-- Section 1599. Models only attribution of legal responsibility to the national medical director. -/
def prehospitalProtocolAuthorshipDeemed (c : Context)
    (legacyProtocolMinisteriallyDevelopedAndApprovedUnderS62Section3 : Prop)
    : Prop :=
  c.sectionApplies 1599 ∧
    (legacyProtocolMinisteriallyDevelopedAndApprovedUnderS62Section3)

/-- Section 1600. Models continued authorization during original permit validity. -/
def existingAmbulancePermitContinues (c : Context)
    (ambulanceServicePermitInForceDayBeforeAmalgamation stillWithinOriginalValidityPeriod : Prop)
    : Prop :=
  c.sectionApplies 1600 ∧
    (ambulanceServicePermitInForceDayBeforeAmalgamation ∧ stillWithinOriginalValidityPeriod)

/-- Section 1601. Models deemed party substitution for covered service contracts. -/
def prehospitalContractDeemedWithSanteQuebec (c : Context)
    (integratedCentreContractBeforeAmalgamation underS62Section9Or251Or38 amalgamationOccurred : Prop)
    : Prop :=
  c.sectionApplies 1601 ∧
    (integratedCentreContractBeforeAmalgamation ∧ underS62Section9Or251Or38 ∧ amalgamationOccurred)

/-- Section 1602. Models deemed successor design or grant from amalgamation. -/
def prehospitalCertificationOrSystemContinuity (c : Context)
    (coveredSystemOrCertificationCreatedByIntegratedCentreBeforeAmalgamation assignedToSanteQuebecUnderAct : Prop)
    : Prop :=
  c.sectionApplies 1602 ∧
    (coveredSystemOrCertificationCreatedByIntegratedCentreBeforeAmalgamation ∧ assignedToSanteQuebecUnderAct)

/-- Section 1603. Models termination of directors’ terms on the amalgamation day. -/
def communicationsCentreBoardTermEnds (c : Context)
    (boardMemberOfHealthCommunicationCentre atAmalgamation : Prop)
    : Prop :=
  c.sectionApplies 1603 ∧
    (boardMemberOfHealthCommunicationCentre ∧ atAmalgamation)

/-- Section 1604. Models updating the reference to Urgences-santé. -/
def urgencesSanteDocumentReferenceUpdated (c : Context)
    (documentRefersToCorporationUrgencesSante contextDoesNotIndicateOtherwise : Prop)
    : Prop :=
  c.sectionApplies 1604 ∧
    (documentRefersToCorporationUrgencesSante ∧ contextDoesNotIndicateOtherwise)

/-- Section 1605. Models validity until successor provision or issuance. -/
def tanningSignOrTobaccoCertificationRetained (c : Context)
    (coveredLegacySignOrNotice notYetProvidedOrIssuedBySanteQuebec : Prop)
    : Prop :=
  c.sectionApplies 1605 ∧
    (coveredLegacySignOrNotice ∧ notYetProvidedOrIssuedBySanteQuebec)

/-- Section 1606. Models validity of the legacy directive until replacement. -/
def legacyYouthProtectionDirectiveContinues (c : Context)
    (madeUnderLegacy728Paragraph5BeforeAmalgamation noReplacementBySanteQuebec : Prop)
    : Prop :=
  c.sectionApplies 1606 ∧
    (madeUnderLegacy728Paragraph5BeforeAmalgamation ∧ noReplacementBySanteQuebec)

/-- Section 1607. Models continuity of caregivers’ committee and observatory terms. -/
def caregiverCommitteeOrObservatoryTermsContinued (c : Context)
    (coveredLegacyCommitteeOrObservatoryMember notReappointedOrReplaced : Prop)
    : Prop :=
  c.sectionApplies 1607 ∧
    (coveredLegacyCommitteeOrObservatoryMember ∧ notReappointedOrReplaced)

/-- Section 1608. Models deemed successor designation under Santé Québec. -/
def funeralOperationsInstitutionDesignationContinues (c : Context)
    (ministerialDesignationUnderA502Section73OnPriorDay section882InForce : Prop)
    : Prop :=
  c.sectionApplies 1608 ∧
    (ministerialDesignationUnderA502Section73OnPriorDay ∧ section882InForce)

/-- Section 1609. Models successor issuance or renewal for covered licences and permits. -/
def legacyPermitOrLicenceDeemedFromSanteQuebec (c : Context)
    (issuedOrRenewedByMinisterBefore872Commencement underListedAct : Prop)
    : Prop :=
  c.sectionApplies 1609 ∧
    (issuedOrRenewedByMinisterBefore872Commencement ∧ underListedAct)

/-- Section 1610. Models the June 25, 2027 effect date for the defined part of Santé Québec. -/
def bargainingTransitionOutsideListedAdministrativeUnits (c : Context)
    (outsideSection42AdministrativeUnit coveredU01Sections72To90 : Prop)
    (onDate : Nat)
    : Prop :=
  c.sectionApplies 1610 ∧
    (outsideSection42AdministrativeUnit ∧ coveredU01Sections72To90 ∧ onDate = 20270625)

/-- Section 1614. Models the interim insertion of Santé Québec in the definition. -/
def interimNegotiationDefinitionsIncludeSanteQuebec (c : Context)
    (afterFirstChiefExecutiveAppointment beforeAmalgamation interpretingR82Section1FourthParagraph : Prop)
    : Prop :=
  c.sectionApplies 1614 ∧
    (afterFirstChiefExecutiveAppointment ∧ beforeAmalgamation ∧ interpretingR82Section1FourthParagraph)

/-- Section 1615. Models prior representation continuity for covered specialist candidates and related classes. -/
def existingSpecialistApplicantRepresentationContinues (c : Context)
    (coveredHospitalInsuranceActClass certifiedAssociationRepresentedOnJune122024 remainingContinuityConditions : Prop)
    : Prop :=
  c.sectionApplies 1615 ∧
    (coveredHospitalInsuranceActClass ∧ certifiedAssociationRepresentedOnJune122024 ∧ remainingContinuityConditions)

/-- Section 1616. Models validity of predecessor language directive until replacement. -/
def legacyFrenchLanguageDirectiveContinues (c : Context)
    (preAmalgamationDirectiveUnderCharter2916 notReplacedBySanteQuebec : Prop)
    : Prop :=
  c.sectionApplies 1616 ∧
    (preAmalgamationDirectiveUnderCharter2916 ∧ notReplacedBySanteQuebec)

/-- Section 1617. Models the temporary replacement paragraph’s scope. -/
def privateInstitutionAgreementNegotiationReading (c : Context)
    (beforeSixMonthStatutoryTrigger interpretingR82Section28SecondParagraph : Prop)
    : Prop :=
  c.sectionApplies 1617 ∧
    (beforeSixMonthStatutoryTrigger ∧ interpretingR82Section28SecondParagraph)

/-- Section 1618. Models application of 2021 chapter 27 section 309 from first chief executive appointment to December 31, 2024. -/
def transitionalOhs309Application (c : Context)
    (forSanteQuebec : Prop)
    (firstAppointment relevantDay : Nat)
    : Prop :=
  c.sectionApplies 1618 ∧
    (forSanteQuebec ∧ firstAppointment ≤ relevantDay ∧ relevantDay ≤ 20241231)

/-- Section 1619. Models continued application of former section 107.1. -/
def formerInstitutionQualityRuleContinues (c : Context)
    (section380Institution noSection74NationalQualityProgramDeveloped : Prop)
    : Prop :=
  c.sectionApplies 1619 ∧
    (section380Institution ∧ noSection74NationalQualityProgramDeveloped)

/-- Section 1620. Models continued application of former section 333.4. -/
def formerSpecializedCentreQualityRuleContinues (c : Context)
    (section587SpecializedMedicalCentreOperator noSection74NationalQualityProgramDeveloped : Prop)
    : Prop :=
  c.sectionApplies 1620 ∧
    (section587SpecializedMedicalCentreOperator ∧ noSection74NationalQualityProgramDeveloped)

/-- Section 1621. Models successor selection for the continuing administrative information role. -/
def priorHealthInformationProviderDeemedSelected (c : Context)
    (ministerRetainedProviderUnderLegacy520301BeforeAmalgamation amalgamationOccurred : Prop)
    : Prop :=
  c.sectionApplies 1621 ∧
    (ministerRetainedProviderUnderLegacy520301BeforeAmalgamation ∧ amalgamationOccurred)

/-- Section 1622. Models the interim eligibility gate. -/
def temporaryHospitalInsuranceStatusScope (c : Context)
    (coveredCardlessResidentOrQualifyingNonresident statutoryTemporalAndOtherConditions : Prop)
    : Prop :=
  c.sectionApplies 1622 ∧
    (coveredCardlessResidentOrQualifyingNonresident ∧ statutoryTemporalAndOtherConditions)

/-- Section 1623. Models continuation of compatible predecessor provisions subject to replacement. -/
def compatibleCreeHealthRegulationsContinue (c : Context)
    (ruleInListedS5Regulations compatibleWithAct subjectGovernedByAct noSimilarRegulationMadeUnderAct : Prop)
    : Prop :=
  c.sectionApplies 1623 ∧
    (ruleInListedS5Regulations ∧ compatibleWithAct ∧ subjectGovernedByAct ∧ noSimilarRegulationMadeUnderAct)

/-- Section 1624. Models continuation of compatible predecessor rules. -/
def compatibleFormerHealthRegulationsContinue (c : Context)
    (legacyS42RegulatoryProvision compatibleWithAct subjectGovernedByAct noSimilarRegulationMadeUnderAct : Prop)
    : Prop :=
  c.sectionApplies 1624 ∧
    (legacyS42RegulatoryProvision ∧ compatibleWithAct ∧ subjectGovernedByAct ∧ noSimilarRegulationMadeUnderAct)

/-- Section 1625. Models the nine-member size for Saint Brigid’s–Jeffery Hale Hospital. -/
def saintBrigidsAdvisoryCommitteeComposition (c : Context)
    (coveredAdvisoryCommittee : Prop)
    (memberCount : Nat)
    : Prop :=
  c.sectionApplies 1625 ∧
    (coveredAdvisoryCommittee ∧ memberCount = 9)

/-- Section 1626. Models the mandatory consultation route. -/
def saintBrigidsDirectorAppointmentConsultation (c : Context)
    (appointmentBySanteQuebecBoard consultedMembersUnderParagraphs2To8 : Prop)
    : Prop :=
  c.sectionApplies 1626 ∧
    (appointmentBySanteQuebecBoard ∧ consultedMembersUnderParagraphs2To8)

/-- Section 1627. Models the specific advisory role toward the board. -/
def saintBrigidsCommitteeInformsBoardOfEnglishCommunityNeeds (c : Context)
    (committeeUnder1625 concernsGroupedInstitutionFacilities englishCommunityHealthOrSocialNeeds : Prop)
    : Prop :=
  c.sectionApplies 1627 ∧
    (committeeUnder1625 ∧ concernsGroupedInstitutionFacilities ∧ englishCommunityHealthOrSocialNeeds)

/-- Section 1628. Models deemed ministerial determination under section 328. -/
def groupedInstitutionAdministrationDeterminationContinues (c : Context)
    (publicInstitutionHadPredecessorBoardAdministrationUnderO72Section5 atAmalgamation : Prop)
    : Prop :=
  c.sectionApplies 1628 ∧
    (publicInstitutionHadPredecessorBoardAdministrationUnderO72Section5 ∧ atAmalgamation)

/-- Section 1629. Models exemption from operating in the territories listed in Parts IV.1 and IV.3. -/
def legacyGroupedInstitutionTerritorialException (c : Context)
    (groupedInstitutionConstitutedBeforeAmalgamationUnderS42 : Prop)
    : Prop :=
  c.sectionApplies 1629 ∧
    (groupedInstitutionConstitutedBeforeAmalgamationUnderS42)

/-- Section 1630. Models permission to support a qualifying foundation in listed activities. -/
def groupedInstitutionMembersMaySupportFoundation (c : Context)
    (groupedInstitutionMember foundationEssentiallyCollectsForInstitution coveredFundraisingOrAllocationSupport : Prop)
    : Prop :=
  c.sectionApplies 1630 ∧
    (groupedInstitutionMember ∧ foundationEssentiallyCollectsForInstitution ∧ coveredFundraisingOrAllocationSupport)

/-- Section 1631. Models automatic transfer without formality. -/
def groupedInstitutionEmployeesBecomeSanteQuebecEmployees (c : Context)
    (employeeOfGroupedInstitution : Prop)
    : Prop :=
  c.sectionApplies 1631 ∧
    (employeeOfGroupedInstitution)

/-- Section 1632. Models first-paragraph power before September 30, 2027 (YYYYMMDD). -/
def transitionalGovernmentRegulationPower (c : Context)
    (necessaryOrUsefulForAct : Prop)
    (madeDate : Nat)
    : Prop :=
  c.sectionApplies 1632 ∧
    (necessaryOrUsefulForAct ∧ madeDate < 20270930)

/-- Section 1633. Models both enacted short titles. -/
def authorizedShortTitle (c : Context)
    (frenchEdition : Prop)
    (title : String)
    : Prop :=
  c.sectionApplies 1633 ∧
    ((frenchEdition ∧ title = "Loi sur la gouvernance du système de santé et de services sociaux") ∨ (¬ frenchEdition ∧ title = "Act respecting the governance of the health and social services system"))

/-- Section 1634. Models replacement only outside the preserved extent of the territorial applications. -/
def legacyActReplacementOutsideTwoTerritories (c : Context)
    (legacyS42Application notTerritoryUnder5301Or53089 : Prop)
    : Prop :=
  c.sectionApplies 1634 ∧
    (legacyS42Application ∧ notTerritoryUnder5301Or53089)

/-- Section 1635. Models the statutory allocation of responsibility. -/
def healthAndSocialServicesMinisterAdministers (c : Context)
    (actor : String)
    : Prop :=
  c.sectionApplies 1635 ∧
    (actor = "Minister of Health and Social Services")

end QuebecLaw.HealthSystemGovernance.Provisions1391To1666
