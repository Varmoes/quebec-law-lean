namespace QuebecLaw.MunicipalCourts.Proceedings

/-- Section 60. Clerk or deputy oath before office and retention of record. -/
def clerkOath
    (statutoryOathTakenBeforeOffice beforeAuthorizedPerson writtenRecordKeptAtCourtOffice : Prop) : Prop :=
  statutoryOathTakenBeforeOffice ∧ beforeAuthorizedPerson ∧ writtenRecordKeptAtCourtOffice

/-- Section 61. Minimum service for incorporated municipal employment protections. -/
def clerkEmploymentProtections
    (monthsOfQualifyingMunicipalService : Nat)
    (clerkOrDeputyClerk : Prop) : Prop :=
  6 ≤ monthsOfQualifyingMunicipalService ∧ clerkOrDeputyClerk

/-- Section 62. Listed functions of clerk. -/
def clerkFunctions
    (receivesOathsOrSummonsWitnessesOrAuthorizesNotificationOrAssistsJudgeOrApprovesCostsOrKeepsArchives : Prop) : Prop :=
  receivesOathsOrSummonsWitnessesOrAuthorizesNotificationOrAssistsJudgeOrApprovesCostsOrKeepsArchives

/-- Section 63. Condition for clerk to record appearances or defaults and adjourn. -/
def clerkMayRegisterOrAdjourn
    (noJudgePresentOrAbleToAct : Prop) : Prop :=
  noJudgePresentOrAbleToAct

/-- Section 64. Reporting recipients, frequency and monthly particulars. -/
def clerkAnnualReport
    (reportedAtLeastAnnuallyToChiefJudgeAndMinister monthlyActivityParticularsIncluded : Prop) : Prop :=
  reportedAtLeastAnnuallyToChiefJudgeAndMinister ∧ monthlyActivityParticularsIncluded

/-- Section 65. Deputy’s powers and duties while acting. -/
def deputyClerkAuthority
    (withinDeputyFunctions samePowersAndObligationsAsClerk : Prop) : Prop :=
  withinDeputyFunctions → samePowersAndObligationsAsClerk

/-- Section 66. Replacement appointment for hearing assistance. -/
def replacementClerkAppointment
    (bothClerkAndDeputyUnavailable responsibleCouncilAppoints dulyDelegatedDirectorGeneralAppoints : Prop) : Prop :=
  bothClerkAndDeputyUnavailable ∧ (responsibleCouncilAppoints ∨ dulyDelegatedDirectorGeneralAppoints)

/-- Section 68. Appointment and exclusive service. -/
def bailiffAppointment
    (responsibleMunicipalityCouncilAppointed memberOfBailiffsOrder functionsExclusiveToAppointedCourt : Prop) : Prop :=
  responsibleMunicipalityCouncilAppointed ∧ memberOfBailiffsOrder ∧ functionsExclusiveToAppointedCourt

/-- Section 69. Usher service on judge request. -/
def courtUsherService
    (judgeRequested sittingMunicipalityProvidesUsher : Prop) : Prop :=
  judgeRequested → sittingMunicipalityProvidesUsher

/-- Section 69.1. Incompatible concurrent office, function or employment. -/
def prosecutorIncompatibility
    (municipalCriminalOrPenalProsecutor regulationDeclaresConcurrentRoleIncompatible : Prop) : Prop :=
  municipalCriminalOrPenalProsecutor ∧ regulationDeclaresConcurrentRoleIncompatible

/-- Section 70. Municipal duty to furnish sitting facilities. -/
def sittingFacilities
    (localOrCommonCourtFoundingMunicipality suppliesPremisesAndMovablesForSittings : Prop) : Prop :=
  localOrCommonCourtFoundingMunicipality → suppliesPremisesAndMovablesForSittings

/-- Section 71. Judicial and interview facilities near courtroom. -/
def judgeAndInterviewFacilities
    (furnishedJudgeAndPartyInterviewPremisesAndMovables closeToCourtroom : Prop) : Prop :=
  furnishedJudgeAndPartyInterviewPremisesAndMovables ∧ closeToCourtroom

/-- Section 72. Chief-place court office and archive facilities. -/
def courtOfficeFacilities
    (chiefPlaceMunicipalityFurnishesOfficeAndArchives separateFromMunicipalOffice accessible : Prop)
    (nearChiefPlace : Prop) : Prop :=
  chiefPlaceMunicipalityFurnishesOfficeAndArchives ∧ separateFromMunicipalOffice ∧ accessible ∧ nearChiefPlace

/-- Section 73. Conformity with regulatory standards. -/
def facilitiesStandards
    (premisesAndMovablesMeetApplicableGovernmentStandards : Prop) : Prop :=
  premisesAndMovablesMeetApplicableGovernmentStandards

/-- Section 74. Default application of Code of Civil Procedure. -/
def defaultCivilProcedure
    (penalProceeding contraryChapterOrSpecialActProvision : Prop) : Prop :=
  ¬ penalProceeding ∧ ¬ contraryChapterOrSpecialActProvision

/-- Section 75. Register contents by proceeding. -/
def proceedingsRegister
    (upToDate partyNamesRecorded proceedingTypeRecorded : Prop)
    (judgmentDateAndDispositionRecorded : Prop) : Prop :=
  upToDate ∧ partyNamesRecorded ∧ proceedingTypeRecorded ∧ judgmentDateAndDispositionRecorded

/-- Section 76. Modes of clerk signature. -/
def clerkSignature
    (signedDocument signatureAffixedMechanically : Prop) : Prop :=
  signedDocument ∨ signatureAffixedMechanically

/-- Section 77. Scope of government’s tariff regulation power. -/
def costTariffPower
    (withinCourtJurisdiction governedByCodeOfPenalProcedure : Prop) : Prop :=
  withinCourtJurisdiction ∧ ¬ governedByCodeOfPenalProcedure

/-- Section 78. Signature requirement for covered summons or orders. -/
def summonsOrOrderSignature
    (courtIssuedAndGovernedByCivilProcedure signedByJudgeOrClerk : Prop) : Prop :=
  courtIssuedAndGovernedByCivilProcedure → signedByJudgeOrClerk

/-- Section 80. Appeal threshold and two categories. -/
def finalDecisionAppeal
    (disputedCents : Nat)
    (isFinalDecision listedChargeOrPermit interpretationOfMunicipalContract : Prop) : Prop :=
  isFinalDecision ∧ 1500000 < disputedCents ∧ (listedChargeOrPermit ∨ interpretationOfMunicipalContract)

/-- Section 81. Finality of debt judgment under statutory threshold. -/
def debtAppealBar
    (debtAmount thresholdUnderArticle536 : Nat)
    (appealUnderSection80 : Prop) : Prop :=
  debtAmount ≤ thresholdUnderArticle536 ∧ ¬ appealUnderSection80

/-- Section 82. Evocation to Superior Court of same district. -/
def futureRightEvocation
    (municipalJudgmentAffectsFutureRight defendantRequestsTransferToSuperiorCourtSameDistrict : Prop) : Prop :=
  municipalJudgmentAffectsFutureRight ∧ defendantRequestsTransferToSuperiorCourtSameDistrict

/-- Section 83. Territorial filing rule. -/
def municipalPenalProsecution
    (offenceCommittedInProsecutingMunicipality : Prop) : Prop :=
  offenceCommittedInProsecutingMunicipality

/-- Section 84. Entitlement of prosecuting municipality to covered fine. -/
def municipalFineEntitlement
    (municipalityBroughtCoveredProsecution fineImposedForListedEnactment : Prop) : Prop :=
  municipalityBroughtCoveredProsecution ∧ fineImposedForListedEnactment

/-- Section 85. Allocation of establishment, maintenance and personnel costs. -/
def localCourtCosts
    (establishingMunicipalityBearsCourtAndPersonnelCosts : Prop) : Prop :=
  establishingMunicipalityBearsCourtAndPersonnelCosts

/-- Section 86. Allocation among agreement participants. -/
def commonCourtCosts
    (allPartiesToEstablishmentAgreementBearCourtAndPersonnelCosts : Prop) : Prop :=
  allPartiesToEstablishmentAgreementBearCourtAndPersonnelCosts

/-- Section 86.1. Prescribed municipal costs and advance-reimbursement mechanism. -/
def municipalJudicialFunding
    (municipalitiesBearPrescribedAmounts paidByConsolidatedFundAdvance municipalitiesReimburseFund : Prop) : Prop :=
  municipalitiesBearPrescribedAmounts ∧ paidByConsolidatedFundAdvance ∧ municipalitiesReimburseFund

/-- Section 87. Default municipal administration rule. -/
def administrationBySittingMunicipality
    (courtSitsInMunicipality specialChiefPlaceAllocationApplies : Prop) : Prop :=
  courtSitsInMunicipality ∧ ¬ specialChiefPlaceAllocationApplies

/-- Section 88. Chief-place administration and delegation. -/
def commonCourtChiefPlaceAdministration
    (regionalCountyMunicipalityDelegated regionalCountyMunicipalityAdministers hostMunicipalityAdministers : Prop) : Prop :=
  (regionalCountyMunicipalityDelegated ∧ regionalCountyMunicipalityAdministers) ∨ (¬ regionalCountyMunicipalityDelegated ∧ hostMunicipalityAdministers)

/-- Section 88.1. Authority to apply Courts of Justice Act security provisions. -/
def securityPartApplication
    (administeringMunicipalityResolution consultedCoordinatingJudge buildingHostsCourt : Prop) : Prop :=
  administeringMunicipalityResolution ∧ consultedCoordinatingJudge ∧ buildingHostsCourt

/-- Section 89. Complaint form, subject and recipient. -/
def administrationComplaint
    (written givesReasons addressedToMinisterOfJustice : Prop)
    (concernsFinancingOrAdministration : Prop) : Prop :=
  written ∧ givesReasons ∧ addressedToMinisterOfJustice ∧ concernsFinancingOrAdministration

/-- Section 90. Consultation and time limit for discretionary remedial notice. -/
def ministerRemedyNotice
    (municipalityConsulted deadlineReasonable : Prop) : Prop :=
  municipalityConsulted ∧ deadlineReasonable

/-- Section 91. Trigger for minister’s request to the Conseil de la magistrature. -/
def inquiryRequestTrigger
    (municipalityFailedToRemedyInTime complaintJustifiesInquiry : Prop) : Prop :=
  municipalityFailedToRemedyInTime ∨ complaintJustifiesInquiry

/-- Section 92. Form and contents of council complaint. -/
def councilComplaintContents
    (writtenToCouncilSecretary statesDefaultAndRelevantCircumstances : Prop) : Prop :=
  writtenToCouncilSecretary ∧ statesDefaultAndRelevantCircumstances

/-- Section 93. Scope of council information demands. -/
def councilInformationRequest
    (councilDeemsInformationNecessaryForComplaintExamination : Prop) : Prop :=
  councilDeemsInformationNecessaryForComplaintExamination

/-- Section 94. Council’s choice of inquiry member. -/
def designatedInquiryMember
    (designatedByCouncil councilMember : Prop) : Prop :=
  designatedByCouncil ∧ councilMember

/-- Section 95. Notice during inquiry if serious prejudice is identified. -/
def seriousPrejudiceNotice
    (duringInquiry councilBelievesDefaultCausesSeriousPrejudice notifiedMinisterOfJusticeAndChiefJudge : Prop) : Prop :=
  duringInquiry ∧ councilBelievesDefaultCausesSeriousPrejudice → notifiedMinisterOfJusticeAndChiefJudge

/-- Section 96. Suspension by order and available territorial scope. -/
def jurisdictionSuspension
    (section95Case governmentOrder coveredTerritory : Prop) : Prop :=
  section95Case ∧ governmentOrder ∧ coveredTerritory

/-- Section 97. Report after inquiry. -/
def postInquiryReport
    (inquiryConcluded reportToMinisterOfJustice : Prop) : Prop :=
  inquiryConcluded → reportToMinisterOfJustice

/-- Section 98. Conditions for government intervention. -/
def governmentIntervention
    (justiceMinisterRecommends consultedMunicipalAffairsMinister : Prop) : Prop :=
  justiceMinisterRecommends ∧ consultedMunicipalAffairsMinister

/-- Section 99. Prior suspension notice, publication and minimum month. -/
def intentionNotice
    (noticeMonths : Nat)
    (publishedInGazette copiesSentToRequiredRecipients : Prop) : Prop :=
  1 ≤ noticeMonths ∧ publishedInGazette ∧ copiesSentToRequiredRecipients

/-- Section 100. Effect on filing and registration of new matters. -/
def clerkFilingRefusal
    (clerkReceivedNotice proceedingConcernsNoticedTerritory caseNotYetRegistered : Prop) : Prop :=
  clerkReceivedNotice ∧ proceedingConcernsNoticedTerritory ∧ caseNotYetRegistered

end QuebecLaw.MunicipalCourts.Proceedings
