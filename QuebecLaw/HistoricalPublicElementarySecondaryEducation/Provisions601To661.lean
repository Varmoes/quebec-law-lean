namespace QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions601To661

/-- Applicability and version must be established for the specific historical case. -/
structure HistoricalContext where
  applicabilityVerified : Prop

/-- E-8.1, s. 598. P-22, s. 1(b), replacement institution definition. Each input denotes the applicable historical classification or licensing status. -/
def photographicProofInstitution (context : HistoricalContext) (government schoolBoard federallyCharteredBank licensedQuebecInsurer licensedTrustCompany coveredByOrder : Prop) : Prop :=
  context.applicabilityVerified ∧ (government ∨ schoolBoard ∨ federallyCharteredBank ∨ licensedQuebecInsurer ∨ licensedTrustCompany ∨ coveredByOrder)

/-- E-8.1, s. 599. P-32, s. 12, written delegation and investigation-specific exception for ss. 26 and 29. Staff management duties remain open. -/
def protectorWrittenDelegation (context : HistoricalContext) (authorizedDelegate inWriting outsideSections26Through29 schoolInvestigation powerUnder26Or29 : Prop) : Prop :=
  context.applicabilityVerified ∧ (authorizedDelegate ∧ inWriting ∧ (outsideSections26Through29 ∨ (schoolInvestigation ∧ powerUnder26Or29)))

/-- E-8.1, s. 601. P-32, s. 26, opening notification rule for completed investigations. The covered wrong is a factual input. Paragraph 2 is expressly integrated into P-32, s. 26. -/
def protectorInvestigationNotice (context : HistoricalContext) (investigationCompleted opinionOfCoveredWrong appropriateMinisterOrChiefExecutiveNotified : Prop) : Prop :=
  context.applicabilityVerified ∧ (investigationCompleted ∧ opinionOfCoveredWrong → appropriateMinisterOrChiefExecutiveNotified)

/-- E-8.1, s. 602. R-10, Schedule II, para. 1, replacement education categories only. -/
def retirementScheduleEducationGroup (context : HistoricalContext) (e81SchoolBoard generalVocationalCollege : Prop) : Prop :=
  context.applicabilityVerified ∧ (e81SchoolBoard ∨ generalVocationalCollege)

/-- E-8.1, s. 603. S-4.1, s. 1, nursery school definition with duration measured in whole minutes. The amendment also strikes the school day care definition. -/
def historicalNurserySchool (context : HistoricalContext) (childCount dailyMinutes : Nat) (regularCare ageRangeTwoThroughFive : Prop) : Prop :=
  context.applicabilityVerified ∧ (regularCare ∧ ageRangeTwoThroughFive ∧ childCount ≥ 10 ∧ dailyMinutes ≤ 180)

/-- E-8.1, s. 604. S-4.1, s. 2, parental choice of available services. Provider acceptance or refusal power remains open. -/
def dayCareChoice (context : HistoricalContext) (parentalAuthority resourcesTakenIntoAccount : Prop) : Prop :=
  context.applicabilityVerified ∧ (parentalAuthority ∧ resourcesTakenIntoAccount)

/-- E-8.1, s. 606. S-4.1, s. 4(1)(4), replacement preschool provider category only. -/
def preschoolPermitCategory (context : HistoricalContext) (schoolBoard schoolTrusteeCorporation preschoolPupils : Prop) : Prop :=
  context.applicabilityVerified ∧ ((schoolBoard ∨ schoolTrusteeCorporation) ∧ preschoolPupils)

/-- E-8.1, s. 608. S-4.1, s. 10(1), five eligible parent members elected by eligible parents. Permit and parent categories are facts. -/
def parentCommitteeComposition (context : HistoricalContext) (memberCount : Nat) (coveredPermit electedByEligibleParents electedFromEligibleParents : Prop) : Prop :=
  context.applicabilityVerified ∧ (coveredPermit → memberCount = 5 ∧ electedByEligibleParents ∧ electedFromEligibleParents)

/-- E-8.1, s. 609. S-4.1, s. 22(1), attendance and registration cards and response to parental authority request. -/
def dayCareAttendanceRecord (context : HistoricalContext) (coveredProvider compliantCardForEachChild qualifyingParentRequest communicatedOrAccessFacilitated : Prop) : Prop :=
  context.applicabilityVerified ∧ (coveredProvider → compliantCardForEachChild ∧ (qualifyingParentRequest → communicatedOrAccessFacilitated))

/-- E-8.1, s. 611. S-4.1, s. 34, legal inspection authority only. -/
def dayCareInspectionAuthority (context : HistoricalContext) (bureauInspector reasonableTime duringOpeningHours reasonableGroundsForPermitActivities statutoryCompliancePurpose : Prop) : Prop :=
  context.applicabilityVerified ∧ (bureauInspector ∧ reasonableTime ∧ duringOpeningHours ∧ reasonableGroundsForPermitActivities ∧ statutoryCompliancePurpose)

/-- E-8.1, s. 612. S-4.1, s. 38, 15-day notice of fixing or changing a contribution amount. Amount and payor rules remain open. -/
def dayCareContributionNotice (context : HistoricalContext) (elapsedDays : Nat) (coveredProvider fixedOrChanged notifiedBureau : Prop) : Prop :=
  context.applicabilityVerified ∧ (coveredProvider ∧ fixedOrChanged → notifiedBureau ∧ elapsedDays ≤ 15)

/-- E-8.1, s. 613. S-4.1, s. 40(1), discretionary exemption gate. -/
def dayCareContributionExemption (context : HistoricalContext) (payerUnder38Or39 requested regulatoryConditionsMet : Prop) : Prop :=
  context.applicabilityVerified ∧ (payerUnder38Or39 ∧ requested ∧ regulatoryConditionsMet)

/-- E-8.1, s. 616. S-4.1, s. 44, summary motion to Commission des affaires sociales. -/
def dayCareCardSummaryMotion (context : HistoricalContext) (parentalAuthority coveredProvider refusedAccessOrCommunication : Prop) : Prop :=
  context.applicabilityVerified ∧ (parentalAuthority ∧ coveredProvider ∧ refusedAccessOrCommunication)

/-- E-8.1, s. 617. S-4.1, s. 50(1), five parent seats and consultation, including specified vice-chair and disability representation. Amendments to employer and employee seats in paras. 3 and 4 remain open. -/
def childDayCareBoardParentSeats (context : HistoricalContext) (parentSeats : Nat) (viceChairAmongParents parentsMeetCareCriteria groupsConsulted oneParentOfDisabledChild : Prop) : Prop :=
  context.applicabilityVerified ∧ (parentSeats = 5 ∧ viceChairAmongParents ∧ parentsMeetCareCriteria ∧ groupsConsulted ∧ oneParentOfDisabledChild)

/-- E-8.1, s. 620. T-11.1, s. 2(2)(2), replacement school transport category. -/
def schoolTransportTaxiException (context : HistoricalContext) (underPublicEducationAct underPrivateEducationAct underCollegesAct : Prop) : Prop :=
  context.applicabilityVerified ∧ (underPublicEducationAct ∨ underPrivateEducationAct ∨ underCollegesAct)

/-- E-8.1, s. 628. Acts of Chapter VII Division I or II councils bind the successor board in that territory. -/
def provisionalActsBindNewBoard (context : HistoricalContext) (coveredProvisionalOrCommissionerCouncilAct inNewBoardTerritory : Prop) : Prop :=
  context.applicabilityVerified ∧ (coveredProvisionalOrCommissionerCouncilAct ∧ inNewBoardTerritory)

/-- E-8.1, s. 629. School board or Montréal council deficit at June 30, 1980, or qualifying judgment/award arising before that date. Territory, no-elector approval exception and roll disclosure remain open. -/
def legacyDeficitRecovery (context : HistoricalContext) (qualifyingDeficit raisedSpecialTax loanRepaidBySpecialAnnualTax ministerialConditionsMet : Prop) : Prop :=
  context.applicabilityVerified ∧ (qualifyingDeficit → (raisedSpecialTax ∨ loanRepaidBySpecialAnnualTax) ∧ ministerialConditionsMet)

/-- E-8.1, s. 630. Bonded debt transfer subject to ss. 501–502. Pre-July 1, 1980 debt tax transition and tax roll treatment remain open. -/
def legacyBondDebtTransfer (context : HistoricalContext) (existingBoardBondedDebt sections501And502RulesMet : Prop) : Prop :=
  context.applicabilityVerified ∧ (existingBoardBondedDebt ∧ sections501And502RulesMet)

/-- E-8.1, s. 631. Former D-7 rules amended by ss. 559–571 continue for qualifying issues before July 1, 1986. -/
def priorBondIssueContinuance (context : HistoricalContext) (eligibleIssuer issuedBeforeJuly1986 rulePreviouslyApplicable : Prop) : Prop :=
  context.applicabilityVerified ∧ (eligibleIssuer ∧ issuedBeforeJuly1986 ∧ rulePreviouslyApplicable)

/-- E-8.1, s. 632. References to former D-7 title redirect to the municipal debt and loan title. -/
def municipalDebtReference (context : HistoricalContext) (referencesFormerMunicipalAndSchoolDebtTitle : Prop) : Prop :=
  context.applicabilityVerified ∧ (referencesFormerMunicipalAndSchoolDebtTitle)

/-- E-8.1, s. 633. Continuation of compatible predecessor instruments whose purpose remains outstanding and which remain unchanged. Successor subrogation remains open. -/
def legacySchoolBoardInstrumentContinues (context : HistoricalContext) (coveredExistingBoardAct compatible purposeUnfulfilled notAmendedReplacedOrRepealed : Prop) : Prop :=
  context.applicabilityVerified ∧ (coveredExistingBoardAct ∧ compatible ∧ purposeUnfulfilled ∧ notAmendedReplacedOrRepealed)

/-- E-8.1, s. 633.1. Federation withdrawal gate for boards meeting attendance and predecessor-membership conditions. Membership and rights transition remain open. -/
def federationWithdrawal (context : HistoricalContext) (qualifyingNewBoard beforeFebruary281987 writtenNoticeThirtyDays certifiedMailToHeadOffice : Prop) : Prop :=
  context.applicabilityVerified ∧ (qualifyingNewBoard ∧ beforeFebruary281987 ∧ writtenNoticeThirtyDays ∧ certifiedMailToHeadOffice)

/-- E-8.1, s. 634. Loss of retained confessional status for failure to apply within three years. -/
def confessionalStatusLoss (context : HistoricalContext) (hadStatusJuly1986 applicationWithinThreeYears : Prop) : Prop :=
  context.applicabilityVerified ∧ (hadStatusJuly1986 ∧ ¬ applicationWithinThreeYears)

/-- E-8.1, s. 635. Deemed teaching permit. Continued rights and privileges remain open. -/
def diplomaDeemedPermit (context : HistoricalContext) (teachingDiplomaInForceJune301986 : Prop) : Prop :=
  context.applicabilityVerified ∧ (teachingDiplomaInForceJune301986)

/-- E-8.1, s. 636. Temporary permit entitlement for holders under O.C. 592 with unfinished probation. -/
def formerPermitTemporaryPermit (context : HistoricalContext) (oc592Permit probationUnfinished : Prop) : Prop :=
  context.applicabilityVerified ∧ (oc592Permit ∧ probationUnfinished)

/-- E-8.1, s. 637. Temporary permit entitlement for qualifying expired holders applying before July 1, 1987. -/
def expiredPermitTemporaryPermit (context : HistoricalContext) (temporaryOc592PermitExpired didNotTeachDuringValidity probationUnfinishedDuringValidity appliedBeforeJuly1987 : Prop) : Prop :=
  context.applicabilityVerified ∧ (temporaryOc592PermitExpired ∧ (didNotTeachDuringValidity ∨ probationUnfinishedDuringValidity) ∧ appliedBeforeJuly1987)

/-- E-8.1, s. 638. Deemed temporary permit from qualifying authorization. Continuing rights and privileges remain open. -/
def authorizationDeemedTemporaryPermit (context : HistoricalContext) (oc3878AuthorizationInForceJuly1986 : Prop) : Prop :=
  context.applicabilityVerified ∧ (oc3878AuthorizationInForceJuly1986)

/-- E-8.1, s. 639. Permanent public servant transfer memorandum safeguards under ss. 338 or 474. -/
def transferMemorandumSafeguards (context : HistoricalContext) (coveredCompany preservesSickLeaveAndVacation noSalaryReductionMerelyForTransfer commitsToEmployConsentingWorkers hasDisputeProcess : Prop) : Prop :=
  context.applicabilityVerified ∧ (coveredCompany ∧ preservesSickLeaveAndVacation ∧ noSalaryReductionMerelyForTransfer ∧ commitsToEmployConsentingWorkers ∧ hasDisputeProcess)

/-- E-8.1, s. 640. Transfer and promotion candidacy rights while employment continues. -/
def transferredWorkerMobility (context : HistoricalContext) (transferredUnderMemorandum stillEmployed publicServiceActConditionsMet : Prop) : Prop :=
  context.applicabilityVerified ∧ (transferredUnderMemorandum ∧ stillEmployed ∧ publicServiceActConditionsMet)

/-- E-8.1, s. 641. Opinion request and application routes. Classification criteria remain open. -/
def classificationOpinion (context : HistoricalContext) (coveredTransferredWorker stillEmployed transferOrPromotionApplication employeeRequested : Prop) : Prop :=
  context.applicabilityVerified ∧ (coveredTransferredWorker ∧ ((stillEmployed ∧ employeeRequested) ∨ transferOrPromotionApplication))

/-- E-8.1, s. 642. Public-service reserve entitlement trigger. Applicable classification remains open. -/
def cessationReserveGate (context : HistoricalContext) (coveredTransferredWorker companyActivitiesCeased lackOfWork : Prop) : Prop :=
  context.applicabilityVerified ∧ (coveredTransferredWorker ∧ (companyActivitiesCeased ∨ lackOfWork))

/-- E-8.1, s. 643. Office reserve status pending placement. -/
def reserveUntilPlacement (context : HistoricalContext) (coveredSection642Employee officeUnableToPlace : Prop) : Prop :=
  context.applicabilityVerified ∧ (coveredSection642Employee ∧ officeUnableToPlace)

/-- E-8.1, s. 644. Dismissal appeal under former F-3.1.1, s. 33, subject to collective agreement rights. -/
def dismissalAppeal (context : HistoricalContext) (coveredTransferredWorker dismissed publicServiceSection33ConditionsMet collectiveAgreementRightsRespected : Prop) : Prop :=
  context.applicabilityVerified ∧ (coveredTransferredWorker ∧ dismissed ∧ publicServiceSection33ConditionsMet ∧ collectiveAgreementRightsRespected)

/-- E-8.1, s. 645. Continued representation of consenting transferees until agreement expiry. Other employees and employment terms remain open. -/
def representationContinues (context : HistoricalContext) (coveredCertifiedAssociation representedConsentingTransferredWorkerAtMemorandum agreementInForceAtTransfer unexpired : Prop) : Prop :=
  context.applicabilityVerified ∧ (coveredCertifiedAssociation ∧ representedConsentingTransferredWorkerAtMemorandum ∧ agreementInForceAtTransfer ∧ unexpired)

/-- E-8.1, s. 646. Continued participation in the same named plan. Company-side duties remain open. -/
def retirementPlanContinues (context : HistoricalContext) (coveredTransferredWorker participatingInOneOfNamedPlans : Prop) : Prop :=
  context.applicabilityVerified ∧ (coveredTransferredWorker ∧ participatingInOneOfNamedPlans)

/-- E-8.1, s. 647. Default historical replacement of I-14 with explicit exceptions. A separate predicate captures the opt-in regulation path. -/
def historicalEducationActReplacement (context : HistoricalContext) (onOrAfterJuly1986 chapterVIConfessionalOrDissentientException creeOrKativikBoard naskapiBeneficiaryServices : Prop) : Prop :=
  context.applicabilityVerified ∧ (onOrAfterJuly1986 ∧ ¬ chapterVIConfessionalOrDissentientException ∧ ¬ creeOrKativikBoard ∧ ¬ naskapiBeneficiaryServices)

/-- E-8.1, s. 648. I-14 becomes the Act respecting education in confessional school boards and northern communities from July 1, 1986, within the verified historical context. -/
def historicalNorthernEducationTitle (context : HistoricalContext) (onOrAfterJuly1986 : Prop) : Prop :=
  context.applicabilityVerified ∧ (onOrAfterJuly1986)

/-- E-8.1, s. 649. Default reference redirection. Confessional and northern carve-outs are facts. Separate definitions of school trustees remain open. -/
def educationCrossReference (context : HistoricalContext) (legacyI14Reference confessionalException northernException : Prop) : Prop :=
  context.applicabilityVerified ∧ (legacyI14Reference ∧ ¬ confessionalException ∧ ¬ northernException)

/-- E-8.1, s. 650. Common continuation conditions. EN explicitly lists amendment in addition to replacement and repeal; effect of amendment is outside this predicate and requires version verification. -/
def legacyEducationMeasureContinues (context : HistoricalContext) (underNamedAuthority applicableToCoveredBody compatible notAmendedReplacedOrRepealed : Prop) : Prop :=
  context.applicabilityVerified ∧ (underNamedAuthority ∧ applicableToCoveredBody ∧ compatible ∧ notAmendedReplacedOrRepealed)

/-- E-8.1, s. 651. Default director-general allocation. The by-law distribution must be verified under the historical provision. -/
def secretaryTreasurerPowerAssignment (context : HistoricalContext) (coveredSecretaryTreasurerFunction redistributedByBylaw : Prop) : Prop :=
  context.applicabilityVerified ∧ (coveredSecretaryTreasurerFunction ∧ ¬ redistributedByBylaw)

/-- E-8.1, s. 652. Transitional authority expired July 1, 1986, with publication and July 1, 1985 floor for express retroactive application. The commencement phrasing differs, EN any other fixed date versus FR any later fixed date, so ordinary commencement is left open. -/
def transitionalRegulationRetroactivity (context : HistoricalContext) (regulatedBeforeJuly1986 published expresslyRetroactive noEarlierThanJuly1985 : Prop) : Prop :=
  context.applicabilityVerified ∧ (regulatedBeforeJuly1986 ∧ published ∧ expresslyRetroactive ∧ noEarlierThanJuly1985)

/-- E-8.1, s. 653. Default education administration, except transport ss. 330–337 and 450 and chief electoral officer s. 495. -/
def ministerOfEducationAdministration (context : HistoricalContext) (transportException chiefElectoralOfficerException : Prop) : Prop :=
  context.applicabilityVerified ∧ (¬ transportException ∧ ¬ chiefElectoralOfficerException)

/-- E-8.1, s. 654. Textual notwithstanding scope only. Actual constitutional effect requires independent historical verification. -/
def historicalOverrideScope (context : HistoricalContext) (charterSection : Nat) : Prop :=
  context.applicabilityVerified ∧ (charterSection = 2 ∨ (7 ≤ charterSection ∧ charterSection ≤ 15))

/-- E-8.1, s. 647. Separate regulatory path for Cree, Kativik or Naskapi institutions. -/
def northernEducationOptIn (context : HistoricalContext)
    (publicationDay applicationDay : Nat) (appointedDay : Option Nat)
    (eligibleInstitutionRequested instrumentConformsToRequest adjustmentsMade : Prop) : Prop :=
  context.applicabilityVerified ∧ eligibleInstitutionRequested ∧ instrumentConformsToRequest ∧
    adjustmentsMade ∧ publicationDay ≤ appointedDay.getD publicationDay ∧
    appointedDay.getD publicationDay ≤ applicationDay

end QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions601To661
