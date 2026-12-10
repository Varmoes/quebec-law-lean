import Std

namespace QuebecLaw.InuitNaskapiHealthServices.Provisions841To950

/-- S-4.2, s. 486. Models where the Minister may specify that Minister or agency approval is required. -/
def ministerApprovalByRegulation (verifiedApplicableVersionAndTerritory : Prop)
    (regulationUnder485 caseIdentifiedForApproval : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (regulationUnder485 ∧ caseIdentifiedForApproval)

/-- S-4.2, s. 487. Models the gateway to government permission for an exemption. -/
def constructionProjectException (verifiedApplicableVersionAndTerritory : Prop)
    (immovableConstruction regulationUnder485SecondParagraph governmentFindsExceptionalOrMajorRepercussions : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (immovableConstruction ∧ regulationUnder485SecondParagraph ∧ governmentFindsExceptionalOrMajorRepercussions)

/-- S-4.2, s. 487.1. Models the scope of prescribing information to be presented during public sessions. -/
def publicReportingRegulationScope (verifiedApplicableVersionAndTerritory : Prop)
    (publicInstitution activitiesOrAnnualFinancialReportInformation publicInformationSession : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (publicInstitution ∧ activitiesOrAnnualFinancialReportInformation ∧ publicInformationSession)

/-- S-4.2, s. 487.2. Models the power to prescribe standards and scales for the covered institutions and personnel. -/
def employmentStandardsRegulatoryScope (verifiedApplicableVersionAndTerritory : Prop)
    (agencyOrPublicOrPrivateAgreementInstitution coveredPersonnel coveredTerms : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (agencyOrPublicOrPrivateAgreementInstitution ∧ coveredPersonnel ∧ coveredTerms)

/-- S-4.2, s. 488. Models regulations in which the Minister may specify offence provisions. -/
def ministerMayDesignateRegulatoryOffence (verifiedApplicableVersionAndTerritory : Prop)
    (regulationUnderChapter regulationUnder118 : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (regulationUnderChapter ∨ regulationUnder118)

/-- S-4.2, s. 489. Models legal entry prerequisites for statutory inspections. -/
def inspectionEntryGate (verifiedApplicableVersionAndTerritory : Prop)
    (writtenMinisterialAuthorization reasonableTime coveredPremises statutoryCompliancePurpose : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (writtenMinisterialAuthorization ∧ reasonableTime ∧ coveredPremises ∧ statutoryCompliancePurpose)

/-- S-4.2, s. 489.0.1. Models the facility classes subject to the incorporated inspection power. -/
def residenceInspectionScope (verifiedApplicableVersionAndTerritory : Prop)
    (privateSeniorsResidence prescribedLodgingResource : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (privateSeniorsResidence ∨ prescribedLodgingResource)

/-- S-4.2, s. 489.1. Models delegation of inspection-division powers to an agency. -/
def inspectionDelegationGate (verifiedApplicableVersionAndTerritory : Prop)
    (divisionPower agencyDelegate : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (divisionPower ∧ agencyDelegate)

/-- S-4.2, s. 489.1.1. Models protection from prosecution for good-faith conduct by an authorized inspector. -/
def inspectorProsecutionProtection (verifiedApplicableVersionAndTerritory : Prop)
    (authorizedInWritingByMinisterOrAgency actedOrOmittedInGoodFaith inPerformanceOfDuties : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (authorizedInWritingByMinisterOrAgency ∧ actedOrOmittedInGoodFaith ∧ inPerformanceOfDuties)

/-- S-4.2, s. 489.2. Models the trigger for immediate written notice to the Régie. -/
def unpermittedCentreNotification (verifiedApplicableVersionAndTerritory : Prop)
    (followingInspection ministerInformedCentreOperatesWithoutPermit : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (followingInspection ∧ ministerInformedCentreOperatesWithoutPermit)

/-- S-4.2, s. 489.2.1. Models the authorization and subject-matter requirements. -/
def titleThreeInvestigationGate (verifiedApplicableVersionAndTerritory : Prop)
    (writtenMinisterialAuthorization matterUnderPartTwoTitleThree : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (writtenMinisterialAuthorization ∧ matterUnderPartTwoTitleThree)

/-- S-4.2, s. 489.3. Models investigation authority for specified residences or lodging resources. -/
def lodgingResourceInvestigationGate (verifiedApplicableVersionAndTerritory : Prop)
    (writtenMinisterialAuthorization coveredSubdivisionOrRegulation coveredResidenceOrResource : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (writtenMinisterialAuthorization ∧ coveredSubdivisionOrRegulation ∧ coveredResidenceOrResource)

/-- S-4.2, s. 489.4. Models the institution’s noncompliance branch of the power to investigate. -/
def institutionNoncomplianceInvestigation (verifiedApplicableVersionAndTerritory : Prop)
    (writtenMinisterialAuthorization institutionNoncompliance : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (writtenMinisterialAuthorization ∧ institutionNoncompliance)

/-- S-4.2, s. 489.5. Models when the Minister may require a follow-up action plan. -/
def recommendationsActionPlanGate (verifiedApplicableVersionAndTerritory : Prop)
    (completedInvestigation planFollowsMinisterRecommendations : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (completedInvestigation ∧ planFollowsMinisterRecommendations)

/-- S-4.2, s. 490. Models the 180-day ceiling and the public institution scope, given a verified statutory ground. -/
def provisionalPublicInstitutionAdministration (verifiedApplicableVersionAndTerritory : Prop)
    (publicInstitution qualifyingStatutoryGround : Prop) (days : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (publicInstitution ∧ qualifyingStatutoryGround ∧ days ≤ 180)

/-- S-4.2, s. 491. Models the agency grounds and 180-day ceiling. -/
def provisionalAgencyAdministration (verifiedApplicableVersionAndTerritory : Prop)
    (agency ministerFindsSeriousBoardFaultOrSeriousDefault : Prop) (days : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (agency ∧ ministerFindsSeriousBoardFaultOrSeriousDefault ∧ days ≤ 180)

/-- S-4.2, s. 492. Models the per-extension ceiling on the Government’s authority. -/
def provisionalAdministrationExtension (verifiedApplicableVersionAndTerritory : Prop)
    (periodUnder490Or491 : Prop) (extensionDays : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (periodUnder490Or491 ∧ extensionDays ≤ 180)

/-- S-4.2, s. 493. Models the trigger for the preliminary report of findings with recommendations. -/
def preliminaryAdministrationReportRequired (verifiedApplicableVersionAndTerritory : Prop)
    (ministerAssumesProvisionalAdministration institutionOrAgency : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (ministerAssumesProvisionalAdministration ∧ institutionOrAgency)

/-- S-4.2, s. 494. Models the two procedural protections for the institution or agency. -/
def observationsBeforeGovernmentReport (verifiedApplicableVersionAndTerritory : Prop)
    (opportunityBeforeSubmission summaryOfObservationsAttached : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (opportunityBeforeSubmission ∧ summaryOfObservationsAttached)

/-- S-4.2, s. 495. Models when the Minister exercises the suspended governance powers. -/
def powersSuspendedDuringAdministration (verifiedApplicableVersionAndTerritory : Prop)
    (ministerAssumesAdministrationUnderDivision coveredBoardOrDirector : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (ministerAssumesAdministrationUnderDivision ∧ coveredBoardOrDirector)

/-- S-4.2, s. 496. Models the good-faith bar on prosecution of the provisional administrator. -/
def administratorGoodFaithProtection (verifiedApplicableVersionAndTerritory : Prop)
    (assumesUnderMinisterialAuthority actInFunctions goodFaith : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (assumesUnderMinisterialAuthority ∧ actInFunctions ∧ goodFaith)

/-- S-4.2, s. 496.1. Models the Minister’s own-initiative agency powers. -/
def ministerAgencyIntervention (verifiedApplicableVersionAndTerritory : Prop)
    (agency powerUnder499To501 : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (agency ∧ powerUnder499To501)

/-- S-4.2, s. 497. Models the precondition to governmental intervention after the preliminary report. -/
def governmentPreliminaryReportResponse (verifiedApplicableVersionAndTerritory : Prop)
    (preliminaryReportUnder493 confirms490Or491Situation : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (preliminaryReportUnder493 ∧ confirms490Or491Situation)

/-- S-4.2, s. 498. Models the timing prerequisite to exercising the specified final measures. -/
def governmentFinalReportResponse (verifiedApplicableVersionAndTerritory : Prop)
    (ministerFinalReportReceived : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (ministerFinalReportReceived)

/-- S-4.2, s. 499. Models the uncountersigned agreement’s nullity gateway. -/
def controllerCountersignatureControlsAgreement (verifiedApplicableVersionAndTerritory : Prop)
    (controllerDesignated commitmentForInstitutionOrAgency countersigned : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (controllerDesignated ∧ commitmentForInstitutionOrAgency ∧ ¬ countersigned)

/-- S-4.2, s. 500. Models the remit of a government-appointed investigator. -/
def governmentQualityInvestigatorGate (verifiedApplicableVersionAndTerritory : Prop)
    (institutionOrAgency qualityOrAdministrationOrganizationOperationMatter : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (institutionOrAgency ∧ qualityOrAdministrationOrganizationOperationMatter)

/-- S-4.2, s. 501. Models the initial six-month suspension limit. -/
def governanceSuspensionLimit (verifiedApplicableVersionAndTerritory : Prop)
    (controllerOrInvestigatorDesignation : Prop) (months : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (controllerOrInvestigatorDesignation ∧ months ≤ 6)

/-- S-4.2, s. 502. Models the prior decision annulment gateway. -/
def appointedAdministratorAnnulmentGate (verifiedApplicableVersionAndTerritory : Prop)
    (decisionPredatesAppointment underSuspendedPower respectsGoodFaithThirdPartyRights : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (decisionPredatesAppointment ∧ underSuspendedPower ∧ respectsGoodFaithThirdPartyRights)

/-- S-4.2, s. 503. Models the scope of annual government determination of resident positions. -/
def annualResidentPositionsScope (verifiedApplicableVersionAndTerritory : Prop)
    (postDoctoralMedicalTraining medicalResidentPositions : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (postDoctoralMedicalTraining ∧ medicalResidentPositions)

/-- S-4.2, s. 504. Models the four-year cap and prior undertaking for this branch of doctoral training positions. -/
def outsideQuebecTrainingPositionsGate (verifiedApplicableVersionAndTerritory : Prop)
    (outsideQuebecStudent undertakingAgreedBeforeTraining : Prop) (maximumPracticeYears : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (outsideQuebecStudent ∧ undertakingAgreedBeforeTraining ∧ maximumPracticeYears ≤ 4)

/-- S-4.2, s. 505. Models the emergency service and bed-time subject matter of paragraph 1. -/
def emergencyRegulationScope (verifiedApplicableVersionAndTerritory : Prop)
    (institutionWithClinicalEmergencyDepartment emergencyCareOrMaximumBedTime : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (institutionWithClinicalEmergencyDepartment ∧ emergencyCareOrMaximumBedTime)

/-- S-4.2, s. 506. Models the power to prescribe the content of the appointment form. -/
def professionalAppointmentFormScope (verifiedApplicableVersionAndTerritory : Prop)
    (physicianDentistOrPharmacist applicationForAppointment : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (physicianDentistOrPharmacist ∧ applicationForAppointment)

/-- S-4.2, s. 506.1. Models the class of services whose remuneration may be determined by regulation. -/
def managerialRemunerationRegulationScope (verifiedApplicableVersionAndTerritory : Prop)
    (physicianOrDentist managerialDuty atInstitutionCentre : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (physicianOrDentist ∧ managerialDuty ∧ atInstitutionCentre)

/-- S-4.2, s. 506.2. Models the government authority to prescribe the disciplinary procedure. -/
def midwifeDisciplineRegulationScope (verifiedApplicableVersionAndTerritory : Prop)
    (boardDiscipline midwife : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (boardDiscipline ∧ midwife)

/-- S-4.2, s. 508. Models designation for the duty to make services accessible in English. -/
def englishLanguageDesignation (verifiedApplicableVersionAndTerritory : Prop)
    (recognizedUnderFrenchCharter29_1 governmentDesignated : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (recognizedUnderFrenchCharter29_1 ∧ governmentDesignated)

/-- S-4.2, s. 509. Models the two statutory subjects of provincial committee advice. -/
def provincialCommitteeAdviceSubject (verifiedApplicableVersionAndTerritory : Prop)
    (englishServiceProvision agencyAccessProgramReview : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (englishServiceProvision ∨ agencyAccessProgramReview)

/-- S-4.2, s. 510. Models the regional committee’s statutory functions. -/
def regionalCommitteeAdviceSubject (verifiedApplicableVersionAndTerritory : Prop)
    (agencyAccessProgramAdvice agencyAccessProgramEvaluationOrChanges : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (agencyAccessProgramAdvice ∨ agencyAccessProgramEvaluationOrChanges)

/-- S-4.2, s. 511. Models which regulations may designate their contraventions as offences. -/
def governmentMayDesignateRegulatoryOffence (verifiedApplicableVersionAndTerritory : Prop)
    (regulationUnderChapter : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (regulationUnderChapter)

/-- S-4.2, s. 512. Models the specified population covered by the contribution and personal allowance regulation. -/
def contributionSettingScope (verifiedApplicableVersionAndTerritory : Prop)
    (lodgingInPublicOrAgreementInstitution coveredIntermediateOrFamilyResource : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (lodgingInPublicOrAgreementInstitution ∨ coveredIntermediateOrFamilyResource)

/-- S-4.2, s. 513. Models the spouse payment branch. -/
def spouseContributionMayBeRequired (verifiedApplicableVersionAndTerritory : Prop)
    (userMarriedOrInCivilUnion payerIsSpouse : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (userMarriedOrInCivilUnion ∧ payerIsSpouse)

/-- S-4.2, s. 514. Models the discretionary exemption gateway. -/
def contributionExemptionGate (verifiedApplicableVersionAndTerritory : Prop)
    (payerRequested regulationConditionsMet ministerOrDesignatedInstitution : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (payerRequested ∧ regulationConditionsMet ∧ ministerOrDesignatedInstitution)

/-- S-4.2, s. 515. Models power to provide automatic indexing by a specified index. -/
def automaticIndexingAuthority (verifiedApplicableVersionAndTerritory : Prop)
    (contributionRegulationUnder512To514 indexSpecified : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (contributionRegulationUnder512To514 ∧ indexSpecified)

/-- S-4.2, s. 516. Models gate for prohibited asset conduct preceding lodging or resource care. -/
def contributionAssetDispositionGate (verifiedApplicableVersionAndTerritory : Prop)
    (dispositionWithinTwoYears coveredAssetConduct exemptionIntentOrLowerRequiredContribution : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (dispositionWithinTwoYears ∧ coveredAssetConduct ∧ exemptionIntentOrLowerRequiredContribution)

/-- S-4.2, s. 517. Models the 60-day period to contest an exemption decision before the tribunal. -/
def exemptionContestTime (verifiedApplicableVersionAndTerritory : Prop)
    (decisionOnExemptionUnder514 : Prop) (notificationDay contestDay : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (decisionOnExemptionUnder514 ∧ notificationDay ≤ contestDay ∧ contestDay ≤ notificationDay + 60)

/-- S-4.2, s. 518. Models when the minor contribution is payable after a youth justice placement. -/
def youthPlacementContribution (verifiedApplicableVersionAndTerritory : Prop)
    (placementUnderYouthCriminalJusticeAct liableUnderMinorRules exemptUnder514Or517 : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (placementUnderYouthCriminalJusticeAct ∧ liableUnderMinorRules ∧ ¬ exemptUnder514Or517)

/-- S-4.2, s. 519. Models the single-payment rule for each month. -/
def monthlyContributionPayment (verifiedApplicableVersionAndTerritory : Prop)
    (numberOfPaymentsInMonth : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (numberOfPaymentsInMonth = 1)

/-- S-4.2, s. 520. Models the three-year prescription window from the due date. -/
def contributionRecoveryPrescription (verifiedApplicableVersionAndTerritory : Prop)
    (dueDay filingDay thirdAnniversary : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (dueDay ≤ filingDay ∧ filingDay ≤ thirdAnniversary)

/-- S-4.2, s. 520.1. Models incorporation of the cited definition of information asset. -/
def healthInformationAssetCharacterization (verifiedApplicableVersionAndTerritory : Prop)
    (assetWithinP9_0001Definition : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (assetWithinP9_0001Definition)

/-- S-4.2, s. 520.2. Models statutory authorization for additional standards. -/
def additionalInformationStandardsGate (verifiedApplicableVersionAndTerritory : Prop)
    (consideredNecessary conformsToG1_03 cybersecurityMinisterConsulted networkManagementAsset : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (consideredNecessary ∧ conformsToG1_03 ∧ cybersecurityMinisterConsulted ∧ networkManagementAsset)

/-- S-4.2, s. 520.3. Models the gate for requiring use of a selected supplier. -/
def provincialTelecomSupplierScope (verifiedApplicableVersionAndTerritory : Prop)
    (provincialNetworkSupplier selectedUnderPublicContractRules agencyOrPublicInstitution : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (provincialNetworkSupplier ∧ selectedUnderPublicContractRules ∧ agencyOrPublicInstitution)

/-- S-4.2, s. 520.3.0.1. Models the statutory terms on a service provider’s agreement. -/
def informationManagementAgreementTerms (verifiedApplicableVersionAndTerritory : Prop)
    (institutionUnder185_1 includesObligationsUnder77And78 includesAuthorizedCommunicationClause : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (institutionUnder185_1 ∧ includesObligationsUnder77And78 ∧ includesAuthorizedCommunicationClause)

/-- S-4.2, s. 520.3.1. Models when a delegate of statutory service powers is deemed capable of exercising them. -/
def delegationOfInformationServices (verifiedApplicableVersionAndTerritory : Prop)
    (agreement delegatesPowerUnderSection delegateInHealthNetwork : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (agreement ∧ delegatesPowerUnderSection ∧ delegateInHealthNetwork)

/-- S-4.2, s. 530.0.1. Models the prerequisites for a ministerial proposal to transfer responsibilities. -/
def localAuthorityProposalGate (verifiedApplicableVersionAndTerritory : Prop)
    (onlyNetworkCoversWholeAgency consultedPublicInstitutions publicInstitutionsApproved : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (onlyNetworkCoversWholeAgency ∧ consultedPublicInstitutions ∧ publicInstitutionsApproved)

/-- S-4.2, s. 530.0.2. Models transfer of agency functions except those reserved to the Minister. -/
def localAuthorityPowers (verifiedApplicableVersionAndTerritory : Prop)
    (coveredByOrder agencyStatutoryFunction conferredOnMinisterByOrder : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (coveredByOrder ∧ agencyStatutoryFunction ∧ ¬ conferredOnMinisterByOrder)

/-- S-4.2, s. 530.0.3. Models litigation substitution without continuance of suit. -/
def localAuthoritySucceedsInProceeding (verifiedApplicableVersionAndTerritory : Prop)
    (operativeOrderDateReached agencyWasParty : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (operativeOrderDateReached ∧ agencyWasParty)

/-- S-4.2, s. 530.0.4. Models employment transition subject to employment conditions. -/
def localAuthorityReceivesAgencyEmployees (verifiedApplicableVersionAndTerritory : Prop)
    (operativeOrderDateReached formerAgencyEmployee employmentConditionsPermit : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (operativeOrderDateReached ∧ formerAgencyEmployee ∧ employmentConditionsPermit)

/-- S-4.2, s. 530.0.5. Models the current-year reallocation of the operating budget to the local authority. -/
def localAuthorityOperatingBudgetTransfer (verifiedApplicableVersionAndTerritory : Prop)
    (operativeOrderDateReached currentFiscalYear priorAgencyOperatingAllocation orderQualifies : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (operativeOrderDateReached ∧ currentFiscalYear ∧ priorAgencyOperatingAllocation ∧ orderQualifies)

end QuebecLaw.InuitNaskapiHealthServices.Provisions841To950
