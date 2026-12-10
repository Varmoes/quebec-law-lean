namespace QuebecLaw.TaxAdministration.Provisions349To435

/-- Verify the applicable pension plan, statutory edition, regulations and savings independently. -/
def inApplicableEdition (editionVerified rule : Prop) : Prop :=
  editionVerified ∧ rule

/-- A-6.002, s. 71.0.7. Enumerated contracts, agreements and disclosures must be registered. -/
def statutoryRegisterEntry (coveredContract coveredAgreement coveredDisclosureWithoutAgreement otherEnumeratedEntry : Prop) : Prop :=
  coveredContract ∨ coveredAgreement ∨ coveredDisclosureWithoutAgreement ∨ otherEnumeratedEntry

/-- A-6.002, s. 71.0.9. Public access to the statutory register on request. -/
def registerAccessOnRequest (requestedSection71Register : Prop) : Prop :=
  requestedSection71Register

/-- A-6.002, s. 71.2. Archives Act gateway for transferring tax-record documents to BAnQ. -/
def archivesTransferGate (documentContainsTaxRecordInformation transferInAccordanceWithArchivesAct : Prop) : Prop :=
  documentContainsTaxRecordInformation ∧ transferInAccordanceWithArchivesAct

/-- A-6.002, s. 71.3. Division rules continue until the Archives Act section 19 period expires. -/
def archivedInformationDivisionApplies (taxRecordDocumentTransferred retentionRestrictionPeriodUnexpired : Prop) : Prop :=
  taxRecordDocumentTransferred ∧ retentionRestrictionPeriodUnexpired

/-- A-6.002, s. 71.3.1. Fine range for covered unauthorized or improper-purpose access. -/
def unauthorizedRecordAccessFineRange (repeatOffence : Bool) : Nat × Nat :=
  if repeatOffence then (1000, 10000) else (500, 5000)

/-- A-6.002, s. 71.3.2. Fine range for covered improper disclosure or use, doubled for repeat offence. -/
def improperRecordUseFineRange (naturalPerson repeatOffence : Bool) : Nat × Nat :=
  let base := if naturalPerson then 2500 else 7500; let factor := if repeatOffence then 2 else 1; (factor * base, 10 * factor * base)

/-- A-6.002, s. 71.3.3. Officer, director or representative liability for qualifying participation. -/
def representativeParticipationGate (principalOffence coveredOfficerOrRepresentative orderedAuthorizedConsentedOrParticipated : Prop) : Prop :=
  principalOffence ∧ coveredOfficerOrRepresentative ∧ orderedAuthorizedConsentedOrParticipated

/-- A-6.002, s. 71.4. Division prevails over contrary statutes absent express override. -/
def taxConfidentialityPriority (otherActContrary expressOverride : Prop) : Prop :=
  otherActContrary ∧ ¬ expressOverride

/-- A-6.002, s. 71.5. Qualifying former agreements deemed made under section 69.0.1(e). -/
def priorAgreementDeemedContinued (originalAgreementUnder70 endedOrReplacedOnOrBeforeMay14_2002 : Prop) : Prop :=
  originalAgreementUnder70 ∧ ¬ endedOrReplacedOnOrBeforeMay14_2002

/-- A-6.002, s. 71.6. Commission exclusive review jurisdiction for access request under Act. -/
def accessCommissionExclusiveReview (reviewConcernsAccessRequestMadeUnderAct : Prop) : Prop :=
  reviewConcernsAccessRequestMadeUnderAct

/-- A-6.002, s. 72. Ordinary institution in the name of Agence du revenu du Québec. -/
def agencyFiscalProceedingGate (civilOrPenalProceeding applicationOrEnforcementOfFiscalLaw : Prop) : Prop :=
  civilOrPenalProceeding ∧ applicationOrEnforcementOfFiscalLaw

/-- A-6.002, s. 72.1. Attorney General or DCPP may appeal or intervene on own motion. -/
def publicProsecutorAppealIntervention (attorneyGeneralOrDcpp penalProceedingUnderFiscalLaw appealOrIntervention : Prop) : Prop :=
  attorneyGeneralOrDcpp ∧ penalProceedingUnderFiscalLaw ∧ appealOrIntervention

/-- A-6.002, s. 72.2. Prior Minister notice for fiscal penal stay. -/
def ministerNoticeBeforePenalStay (attorneyGeneralOrDcpp proposedStayOfFiscalProceeding : Prop) : Prop :=
  attorneyGeneralOrDcpp ∧ proposedStayOfFiscalProceeding

/-- A-6.002, s. 72.3. Intervention and stay provisions alone confer no tax-record access. -/
def noTaxDisclosureRightFromIntervention (assertedSolelyUnder72_1Or72_2 : Prop) : Prop :=
  assertedSolelyUnder72_1Or72_2

/-- A-6.002, s. 72.3.1. Minister intervention in specified Tobacco Tax Act proceedings. -/
def ministerTobaccoProceedingIntervention (institutedByTobaccoTaxProsecutor firstInstanceOrAppeal : Prop) : Prop :=
  institutedByTobaccoTaxProsecutor ∧ firstInstanceOrAppeal

/-- A-6.002, s. 72.4. Authorization for employee to sign and issue statement. -/
def authorizedStatementOfOffence (agencyEmployee chiefExecutiveAuthorized : Prop) : Prop :=
  agencyEmployee ∧ chiefExecutiveAuthorized

/-- A-6.002, s. 72.5. Fiscal enforcement officer may draw up offence report. -/
def offenceReportAuthority (fiscalOffence enforcementOfficer : Prop) : Prop :=
  fiscalOffence ∧ enforcementOfficer

/-- A-6.002, s. 72.5.1. Deemed fiscal enforcement status for penal procedure. -/
def enforcementStatusUnderPenalCode (personUnder38 personUnder72_4 : Prop) : Prop :=
  personUnder38 ∨ personUnder72_4

/-- A-6.002, s. 72.6. Authorized employee may serve under Code of Penal Procedure article 21. -/
def statementServiceAuthority (authorizedAgencyEmployee servedUnderPenalArticle21 : Prop) : Prop :=
  authorizedAgencyEmployee ∧ servedUnderPenalArticle21

/-- A-6.002, s. 73. Fiscal procedural priority with offence-report exception. -/
def fiscalProcedurePriority (conflictingPenalProcedure generalOffenceReportRules : Prop) : Prop :=
  conflictingPenalProcedure ∧ ¬ generalOffenceReportRules

/-- A-6.002, s. 74. Appeal available from first-instance fiscal penal judgment. -/
def firstInstanceFiscalAppealGate (judgmentInFirstInstance penalProceedingUnderFiscalLaw : Prop) : Prop :=
  judgmentInFirstInstance ∧ penalProceedingUnderFiscalLaw

/-- A-6.002, s. 77. Agency advocate need not prove status after filing representation statement. -/
def agencyAdvocateRepresentation (filedRepresentationStatementInAgencyName : Prop) : Prop :=
  filedRepresentationStatementInAgencyName

/-- A-6.002, s. 78. Five-year ordinary and eight-year special prescription from offence. -/
def penalPrescriptionYears (offenceUnder62_62_0_1Or62_1 : Bool) : Nat :=
  if offenceUnder62_62_0_1Or62_1 then 8 else 5

/-- A-6.002, s. 78.1. Threshold for special service regime on specified offences. -/
def specialStatementServiceGate (authorizedEmployee statutoryTobaccoOrFuelOffence : Prop) : Prop :=
  authorizedEmployee ∧ statutoryTobaccoOrFuelOffence

/-- A-6.002, s. 78.2. Requires registered notice to offender after alternate service. -/
def noticeAfterSpecialService (servedOnStatutoryAlternateRecipient : Prop) : Prop :=
  servedOnStatutoryAlternateRecipient

/-- A-6.002, s. 79. Qualifying agency affidavit establishes mailing absent contrary proof. -/
def mailingAffidavitProofGate (fiscalMailingProvision knowledgeableAgencyAffiant otherProofToContrary : Prop) : Prop :=
  fiscalMailingProvision ∧ knowledgeableAgencyAffiant ∧ ¬ otherProofToContrary

/-- A-6.002, s. 80. Direct personal service by agency employee or bailiff. -/
def directPersonalServiceGate (personalServiceRequired authorizedEmployeeOrBailiff originalLeftWithIntendedPerson : Prop) : Prop :=
  personalServiceRequired ∧ authorizedEmployeeOrBailiff ∧ originalLeftWithIntendedPerson

/-- A-6.002, s. 80.1. Rebuttable proof of technological notification. -/
def technologicalNotificationAffidavitGate (fiscalTechnologicalNoticeProvision complyingAgencyAffidavit contraryProof : Prop) : Prop :=
  fiscalTechnologicalNoticeProvision ∧ complyingAgencyAffidavit ∧ ¬ contraryProof

/-- A-6.002, s. 81. Agency custodian affidavit foundation for nonfiling proof. -/
def noFilingAffidavitGate (requiredFiling appropriateRegisterCustodian carefulSearchNoRecord : Prop) : Prop :=
  requiredFiling ∧ appropriateRegisterCustodian ∧ carefulSearchNoRecord

/-- A-6.002, s. 82. Foundation for proof of official documents or true copies. -/
def officialDocumentAffidavitGate (agencyRegisterCustodian attachedStatutoryDocumentTrueCopyOrPrintout : Prop) : Prop :=
  agencyRegisterCustodian ∧ attachedStatutoryDocumentTrueCopyOrPrintout

/-- A-6.002, s. 83. Affidavit evidentiary conditions for sending an assessment. -/
def sentAssessmentAffidavitGate (registerCustodian familiarWithAgency recordsShowAssessmentSent : Prop) : Prop :=
  registerCustodian ∧ familiarWithAgency ∧ recordsShowAssessmentSent

/-- A-6.002, s. 84. No separate proof of signatory or administering official status or signature in covered case. -/
def affidavitSignatureProofDispensed (furnishesProofUnder79To83 : Prop) : Prop :=
  furnishesProofUnder79To83

/-- A-6.002, s. 85. Judicial notice of fiscal orders and regulations without pleading or proof. -/
def fiscalJudicialNotice (orderOrRegulationUnderFiscalLaw : Prop) : Prop :=
  orderOrRegulationUnderFiscalLaw

/-- A-6.002, s. 85.1. Covered unsigned notice valid and attributable to Minister if the chief executive’s official title appears. -/
def unsignedAssessmentValidity (madeUnderFiscalLaw assessmentOrNoDutyNotice officialChiefExecutiveTitleAppears : Prop) : Prop :=
  madeUnderFiscalLaw ∧ assessmentOrNoDutyNotice ∧ officialChiefExecutiveTitleAppears

/-- A-6.002, s. 86. Fiscal document bears specified official name and is deemed signed and issued. -/
def namedDocumentDeemedIssued (fiscalLawDocument bearsQualifiedOfficialName : Prop) : Prop :=
  fiscalLawDocument ∧ bearsQualifiedOfficialName

/-- A-6.002, s. 86.1. Deeming rule for partnership documents on source deduction obligations. -/
def partnershipDocumentDeemingGate (issuedAndSentToDeclaredName relatesToSection1015Deduction : Prop) : Prop :=
  issuedAndSentToDeclaredName ∧ relatesToSection1015Deduction

/-- A-6.002, s. 87. Court must order notification of certified copy on conclusive nonreceipt and otherwise irreparable prejudice. -/
def certifiedAssessmentCopyOrder (conclusiveNonreceiptEvidence otherwiseIrreparablePrejudice : Prop) : Prop :=
  conclusiveNonreceiptEvidence ∧ otherwiseIrreparablePrejudice

/-- A-6.002, s. 88. Assessment deemed made on day statutory notice sent. -/
def assessmentDeemedMadeOnSending (sentInAccordanceWithFiscalLaw : Prop) : Prop :=
  sentInAccordanceWithFiscalLaw

/-- A-6.002, s. 89. Form or information deemed prescribed unless set aside. -/
def prescribedFormDeeming (describedAsPrescribed setAside : Prop) : Prop :=
  describedAsPrescribed ∧ ¬ setAside

/-- A-6.002, s. 90. Qualified fiscal filing evidence in penal prosecution. -/
def penalFilingEvidenceGate (fiscalProsecution accusedOrAuthorizedFiling qualifyingDocument : Prop) : Prop :=
  fiscalProsecution ∧ accusedOrAuthorizedFiling ∧ qualifyingDocument

/-- A-6.002, s. 91. Qualified fiscal filing evidence in contestation or appeal. -/
def contestationFilingEvidenceGate (fiscalContestationOrAppeal byPersonOrInName qualifyingDocument : Prop) : Prop :=
  fiscalContestationOrAppeal ∧ byPersonOrInName ∧ qualifyingDocument

/-- A-6.002, s. 91.1. Extends sections 82, 90 and 91 to qualifying reproduced data. -/
def reproducedElectronicFilingEvidence (reproducedData filedUnder37_1To37_1_6 : Prop) : Prop :=
  reproducedData ∧ filedUnder37_1To37_1_6

/-- A-6.002, s. 92. Affidavit proof gate for required amount not received. -/
def nonReceiptAffidavitGate (fiscalProsecution registerCustodian recordsShowNonReceiptOfRequiredAmount : Prop) : Prop :=
  fiscalProsecution ∧ registerCustodian ∧ recordsShowNonReceiptOfRequiredAmount

/-- A-6.002, s. 93. Covered remedy directed against Agence du revenu du Québec. -/
def agencyAsFiscalRemedyRespondent (remedyRelatesToApplicationOrEnforcementOfFiscalLaw : Prop) : Prop :=
  remedyRelatesToApplicationOrEnforcementOfFiscalLaw

/-- A-6.002, s. 93.1.1. Ordinary written objection within 90 days after sending. -/
def ordinaryAssessmentObjectionTiming (writtenReasonsAndFacts : Prop) (elapsedDays : Nat) : Prop :=
  writtenReasonsAndFacts ∧ elapsedDays ≤ 90

/-- A-6.002, s. 93.1.1.1. Only one designated or expressly authorized partner may object to covered determination. -/
def partnershipDeterminationObjector (onePartnershipMember designatedInReturn expresslyAuthorized : Prop) : Prop :=
  onePartnershipMember ∧ (designatedInReturn ∨ expresslyAuthorized)

/-- A-6.002, s. 93.1.2. Required objection contents for specified assessments. -/
def specifiedAssessmentObjectionContents (issues itemizedAmounts grounds relevantFacts : Prop) : Prop :=
  issues ∧ itemizedAmounts ∧ grounds ∧ relevantFacts

/-- A-6.002, s. 93.1.2.1. Special QST financial institution objection scope. -/
def financialInstitutionSpecialObjectionGate (financialInstitution outside93_1_2 applicableQstAssessment : Prop) : Prop :=
  financialInstitution ∧ outside93_1_2 ∧ applicableQstAssessment

/-- A-6.002, s. 93.1.2.2. Threshold for subsequent assessment treatment. -/
def subsequentAssessmentObjectionCase (validPriorObjection subsequentCoveredReassessmentOrAssessment : Prop) : Prop :=
  validPriorObjection ∧ subsequentCoveredReassessmentOrAssessment

/-- A-6.002, s. 93.1.3. Application for objection extension after ordinary deadline. -/
def objectionExtensionApplicationGate (ordinaryDeadlineMissed withinOneYearAfterExpiry writtenReasons : Prop) : Prop :=
  ordinaryDeadlineMissed ∧ withinOneYearAfterExpiry ∧ writtenReasons

/-- A-6.002, s. 93.1.4. Minister must grant qualifying request on impossibility and diligence. -/
def objectionExtensionGrantTest (impossibleInFact actedAsSoonAsCircumstancesPermitted : Prop) : Prop :=
  impossibleInFact ∧ actedAsSoonAsCircumstancesPermitted

/-- A-6.002, s. 93.1.5. Court review application deadline after Minister decision mailed. -/
def objectionExtensionReviewDeadlineDays : Nat :=
  90

/-- A-6.002, s. 93.1.6. Prompt reconsideration and disposition following receipt. -/
def ordinaryMinisterReconsiderationDuty (noticeOfObjectionReceived : Prop) : Prop :=
  noticeOfObjectionReceived

/-- A-6.002, s. 93.1.7. Ordinary section 93.1.1 route excluded for two stated categories. -/
def ordinaryObjectionExcluded (reassessmentUnder93_1_6 specifiedWaiverAssessment : Prop) : Prop :=
  reassessmentUnder93_1_6 ∨ specifiedWaiverAssessment

/-- A-6.002, s. 93.1.8. Objection bar for listed statutory reassessments or determinations. -/
def listedRedeterminationObjectionBar (listedReassessmentOrDetermination : Prop) : Prop :=
  listedReassessmentOrDetermination

/-- A-6.002, s. 93.1.9. Reassessment not invalid solely for exceeding listed ordinary periods. -/
def latenessAloneNotInvalid (under93_1_6 solelyBeyondOrdinaryReassessmentPeriod : Prop) : Prop :=
  under93_1_6 ∧ solelyBeyondOrdinaryReassessmentPeriod

/-- A-6.002, s. 93.1.9.1. Ninety-day objection period from sending listed Taxation Act notices. -/
def specifiedNoticeObjectionDeadlineDays : Nat :=
  90

/-- A-6.002, s. 93.1.9.2. Qualified donee may seek postponement after objection to suspension. -/
def suspensionPostponementApplicationGate (qualifiedDonee filedObjectionToSection999_3Or999_3_1Suspension : Prop) : Prop :=
  qualifiedDonee ∧ filedObjectionToSection999_3Or999_3_1Suspension

/-- A-6.002, s. 93.1.10. Court contestation after confirmation/reassessment or qualifying decision delay. -/
def assessmentContestationGate (validObjection confirmedOrReassessed decisionMailed : Prop) (section12_0_3 : Bool) (elapsedDays : Nat) : Prop :=
  validObjection ∧ (confirmedOrReassessed ∨ (¬ decisionMailed ∧ (if section12_0_3 then 90 else 180) ≤ elapsedDays))

/-- A-6.002, s. 93.1.10.1. Contestation after 180 days without confirmation or vacation. -/
def specifiedNoticeDelayGate (objectionUnder93_1_9_1 ministerHasNotConfirmedOrVacated : Prop) (elapsedDays : Nat) : Prop :=
  objectionUnder93_1_9_1 ∧ ministerHasNotConfirmedOrVacated ∧ 180 ≤ elapsedDays

/-- A-6.002, s. 93.1.11. Section 93.1.10 contestation bar for qualifying waiver assessments. -/
def waiverContestationBar (assessmentIssuedFromSpecifiedWaiver : Prop) : Prop :=
  assessmentIssuedFromSpecifiedWaiver

/-- A-6.002, s. 93.1.12. Contestation bar for listed reassessments or determinations. -/
def listedRedeterminationContestationBar (listedReassessmentOrDetermination : Prop) : Prop :=
  listedReassessmentOrDetermination

/-- A-6.002, s. 93.1.13. Extension gate measured from mailing decision and diligence facts. -/
def contestationExtensionTest (ordinaryDeadlineExpired withinYearOfDecisionMailing impossibleInFact appliedAsSoonAsPermitted : Prop) : Prop :=
  ordinaryDeadlineExpired ∧ withinYearOfDecisionMailing ∧ impossibleInFact ∧ appliedAsSoonAsPermitted

/-- A-6.002, s. 93.1.14. Bars vacatur or variation solely for covered procedural defects. -/
def ordinaryAssessmentIrregularityProtected (soleReasonNonPeremptoryIrregularity : Prop) : Prop :=
  soleReasonNonPeremptoryIrregularity

/-- A-6.002, s. 93.1.15. Qualified ministerial Taxation Act decisions may be contested. -/
def listedTaxDecisionContestation (listedTaxationDecision : Prop) : Prop :=
  listedTaxationDecision

/-- A-6.002, s. 93.1.15.1. Contestation and appeal bar for specified charity decisions tied to federal certificate. -/
def certifiedCharityDecisionBar (listedCharityDecision federalCertificateApplies : Prop) : Prop :=
  listedCharityDecision ∧ federalCertificateApplies

/-- A-6.002, s. 93.1.15.2. Contestation of covered property valuation determined by environment minister. -/
def ecologicalPropertyValueContestation (coveredDisposedProperty environmentMinisterConfirmedOrRedetermined : Prop) : Prop :=
  coveredDisposedProperty ∧ environmentMinisterConfirmedOrRedetermined

/-- A-6.002, s. 93.1.15.3. Contestation of covered valuation determined by culture minister. -/
def culturalPropertyValueContestation (coveredDisposedProperty cultureMinisterConfirmedOrRedetermined : Prop) : Prop :=
  coveredDisposedProperty ∧ cultureMinisterConfirmedOrRedetermined

/-- A-6.002, s. 93.1.16. Deemed refusal when covered mailed registration application unresolved after 180 days. -/
def registrationRefusalDeemed (coveredPendingRegistration : Prop) (elapsedDays : Nat) : Prop :=
  coveredPendingRegistration ∧ 180 ≤ elapsedDays

/-- A-6.002, s. 93.1.17. Court of Québec contestation uses ordinary contentious civil procedure. -/
def ordinaryContestationProcedure (civilContentiousProcedureFollowed : Prop) : Prop :=
  civilContentiousProcedureFollowed

/-- A-6.002, s. 93.1.18. Prescribed fee payable on filing with clerk. -/
def contestationFilingFeeDue (applicationFiledWithClerk : Prop) : Prop :=
  applicationFiledWithClerk

/-- A-6.002, s. 93.1.19. Ordinary Québec court civil procedure unless chapter provides exception. -/
def courtProcedureDefault (exceptionInChapter : Prop) : Prop :=
  ¬ exceptionInChapter

/-- A-6.002, s. 93.1.19.1. Thirty-day wait after expiry before setting down against Agency by default. -/
def agencyDefaultDelayGate (ordinarySummonsAnswerPeriodExpired : Prop) (daysAfterExpiry : Nat) : Prop :=
  ordinarySummonsAnswerPeriodExpired ∧ 30 ≤ daysAfterExpiry

/-- A-6.002, s. 93.1.19.2. At least 15 days’ notice before default setting-down date. -/
def agencyDefaultNoticeMinimumDays : Nat :=
  15

/-- A-6.002, s. 93.1.19.3. Ordinary defence filing and notice deadline after specified case-protocol date. -/
def ordinaryWrittenDefenceDeadlineDays : Nat :=
  60

/-- A-6.002, s. 93.1.19.4. Undertakings fulfilled at least 30 days before hearing. -/
def discoveryUndertakingMinimumLeadDays : Nat :=
  30

/-- A-6.002, s. 93.1.20. Court may hold hearing in camera where justified. -/
def closedTaxHearingGate (courtSatisfiedCircumstancesJustify : Prop) : Prop :=
  courtSatisfiedCircumstancesJustify

/-- A-6.002, s. 93.1.21. Ordinary court dispositions on assessment contestation or appeal. -/
def assessmentContestationRemedies : List String :=
  ["dismiss", "vacate", "vary", "refer for reconsideration and reassessment"]

/-- A-6.002, s. 93.1.21.1. Court may confirm or vary property value and its determination has statutory effect. -/
def valuationContestationCourtAuthority (contestationUnder93_1_15_2Or93_1_15_3 : Prop) : Prop :=
  contestationUnder93_1_15_2Or93_1_15_3

/-- A-6.002, s. 93.1.17. Several assessments may be contested together by one person
when the joinder sentences apply. The paired marker is 2004-07-14. -/
def singleApplicantAssessmentJoinder (joinderSentencesApplicable : Prop)
    (applicants assessments : Nat) : Prop :=
  joinderSentencesApplicable ∧ applicants = 1 ∧ 2 ≤ assessments

end QuebecLaw.TaxAdministration.Provisions349To435
