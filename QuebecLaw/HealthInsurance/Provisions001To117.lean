namespace QuebecLaw.HealthInsurance.Provisions001To117

/-- Verify the legal edition, legal applicability and applicable statutory or transitional rules. -/
def inApplicableEdition (editionVerified legalApplicabilityVerified scopedRule : Prop) : Prop :=
  editionVerified ∧ legalApplicabilityVerified ∧ scopedRule

/-- A-29, s. 1. Classifies the listed types of services and products whose costs are assumed under the Act. -/
def section1 (coveredServicesOrProducts costsAssumedUnderAct : Prop) : Prop :=
  coveredServicesOrProducts ∧ costsAssumedUnderAct

/-- A-29, s. 1.1. Basis of insured service cost under §§10, 11 and 64. -/
def section1_1 (boardFixedCost usesApplicableBasicRemuneration : Prop) : Prop :=
  boardFixedCost ∧ usesApplicableBasicRemuneration

/-- A-29, s. 2. Freedom to choose a professional subject to applicable legislation. -/
def section2 (quebecResident otherLegislationRestricts : Prop) : Prop :=
  quebecResident ∧ ¬ otherLegislationRestricts

/-- A-29, s. 3. Medically required physician services branch of Board coverage before statutory exceptions. -/
def section3 (insuredPerson medicallyRequired physicianRendersService : Prop) : Prop :=
  insuredPerson ∧ medicallyRequired ∧ physicianRendersService

/-- A-29, s. 3.0.1. Conversion therapy within the referenced Act is excluded from §3 coverage. -/
def section3_0_1 (subjectToConversionTherapyProtectionAct : Prop) : Prop :=
  subjectToConversionTherapyProtectionAct

/-- A-29, s. 3.1. Board contracting gateway for covered devices and assistive equipment. -/
def section3_1 (supplierOfCoveredDeviceOrAid compliesWithApplicableConditions : Prop) : Prop :=
  supplierOfCoveredDeviceOrAid ∧ compliesWithApplicableConditions

/-- A-29, s. 3.2. Wholesaler margin branch for medication costs assumed by the Board. -/
def section3_2 (boardAssumesWholesalerMargin medicationCostAssumed : Prop) : Prop :=
  boardAssumesWholesalerMargin ∧ medicationCostAssumed

/-- A-29, s. 3.3. Ministerial wholesaler distribution terms after consultation. -/
def section3_3 (ministerSetsDistributionTerms accreditedWholesalersConsulted : Prop) : Prop :=
  ministerSetsDistributionTerms ∧ accreditedWholesalersConsulted

/-- A-29, s. 5. Canadian citizen branch of Québec residence. -/
def section5 (domiciledInQuebec meetsPrescribedConditions canadianCitizen : Prop) : Prop :=
  domiciledInQuebec ∧ meetsPrescribedConditions ∧ canadianCitizen

/-- A-29, s. 5.0.1. Temporary residence determined by prescribed conditions and time. -/
def section5_0_1 (regulatoryQualifications prescribedCaseAndTime : Prop) : Prop :=
  regulatoryQualifications ∧ prescribedCaseAndTime

/-- A-29, s. 5.0.2. Loss of temporary residence status governed by regulation. -/
def section5_0_2 (temporaryResident regulatoryLossConditionsAndTime : Prop) : Prop :=
  temporaryResident ∧ regulatoryLossConditionsAndTime

/-- A-29, s. 5.1. Status retained during prescribed absences. -/
def section5_1 (coveredResident absenceWithinRegulatoryConditions : Prop) : Prop :=
  coveredResident ∧ absenceWithinRegulatoryConditions

/-- A-29, s. 6. Temporary retention of status after departure to similar provincial plan. -/
def section6 (settlesInCanadianProvinceWithSimilarPlan withinRegulatoryContinuationPeriod : Prop) : Prop :=
  settlesInCanadianProvinceWithSimilarPlan ∧ withinRegulatoryContinuationPeriod

/-- A-29, s. 7. Ordinary loss of Québec residence upon departure to settle abroad. -/
def section7 (leavesQuebecToSettleAbroad : Prop) : Prop :=
  leavesQuebecToSettleAbroad

/-- A-29, s. 8. Residence begins when entitlement under former similar plan ceases. -/
def section8 (settlesInQuebecFromSimilarPlanProvince priorBenefitsEnded : Prop) : Prop :=
  settlesInQuebecFromSimilarPlanProvince ∧ priorBenefitsEnded

/-- A-29, s. 9. Resident or temporary resident must register with the Board. -/
def section9 (quebecResidentOrTemporaryResident registersWithBoardPerRegulations : Prop) : Prop :=
  quebecResidentOrTemporaryResident → registersWithBoardPerRegulations

/-- A-29, s. 9.0.0.1. Card demand restricted to permitted statutory purposes. -/
def section9_0_0_1 (cardProductionRequired lawfulSpecifiedPurpose : Prop) : Prop :=
  cardProductionRequired → lawfulSpecifiedPurpose

/-- A-29, s. 9.0.1. Eligibility card context for statutorily eligible program participants. -/
def section9_0_1 (eligibleUnderReferencedMinistryAct registeredWithBoard : Prop) : Prop :=
  eligibleUnderReferencedMinistryAct ∧ registeredWithBoard

/-- A-29, s. 9.0.2. Board discretion to refuse card in specified circumstances. -/
def section9_0_2 (appliesForInitialRegistrationOrRenewal specifiedRefusalGround : Prop) : Prop :=
  appliesForInitialRegistrationOrRenewal ∧ specifiedRefusalGround

/-- A-29, s. 9.0.3. Compliant photograph ordinarily required on both types of card. -/
def section9_0_3 (coveredCard prescribedPhotoExemption compliantPhoto : Prop) : Prop :=
  coveredCard ∧ ¬ prescribedPhotoExemption → compliantPhoto

/-- A-29, s. 9.0.4. Authentication duty for registration, renewal or replacement. -/
def section9_0_4 (coveredApplication authenticatedInPrescribedManner : Prop) : Prop :=
  coveredApplication → authenticatedInPrescribedManner

/-- A-29, s. 9.1. Prohibition on allowing another person to use issuance-specific card. -/
def section9_1 (coveredCardholder lendsTransfersOrAllowsUseByOtherPerson : Prop) : Prop :=
  coveredCardholder ∧ lendsTransfersOrAllowsUseByOtherPerson

/-- A-29, s. 9.1.1. Service-seeking possession of another person’s card is prohibited. -/
def section9_1_1 (possessesUnauthorizedCard purposeOfReceivingCoveredService : Prop) : Prop :=
  possessesUnauthorizedCard ∧ purposeOfReceivingCoveredService

/-- A-29, s. 9.2. Alternative unauthorized registration offence grounds. -/
def section9_2 (registersWithoutEntitlement knowinglyHelpsUnauthorizedRegistration : Prop) : Prop :=
  registersWithoutEntitlement ∨ knowinglyHelpsUnauthorizedRegistration

/-- A-29, s. 9.3. Knowing false or misleading registration information offence. -/
def section9_3 (registrationInformation falseOrMisleading knowinglySupplied : Prop) : Prop :=
  registrationInformation ∧ falseOrMisleading ∧ knowinglySupplied

/-- A-29, s. 9.4. Statutory fine bracket for the enumerated offences. -/
def section9_4 (fine : Nat) : Prop :=
  500 ≤ fine ∧ fine ≤ 5000

/-- A-29, s. 9.5. Card markings and attachments constrained by regulations. -/
def section9_5 (addsInformationOrObjectToCard permittedUnderRegulation : Prop) : Prop :=
  addsInformationOrObjectToCard → permittedUnderRegulation

/-- A-29, s. 9.7. Recovery gateway for Board payments respecting unauthorized insured services. -/
def section9_7 (boardPaidForCoveredFamilyMember insuredServicesNotEntitled : Prop) : Prop :=
  boardPaidForCoveredFamilyMember ∧ insuredServicesNotEntitled

/-- A-29, s. 9.8. Core debtor-default notice contents. -/
def section9_8 (noticeStatesDebtAmount noticeGivesReasons noticeStatesReviewRight : Prop) : Prop :=
  noticeStatesDebtAmount ∧ noticeGivesReasons ∧ noticeStatesReviewRight

/-- A-29, s. 10. Ordinary out-of-Québec service reimbursement gateway. -/
def section10 (insuredPerson insuredServiceOutsideQuebec eligibleProvider : Prop) : Prop :=
  insuredPerson ∧ insuredServiceOutsideQuebec ∧ eligibleProvider

/-- A-29, s. 11. Board may directly assume §10 cost upon fee statement. -/
def section11 (insuredPerson section10Service feeStatementPresented : Prop) : Prop :=
  insuredPerson ∧ section10Service ∧ feeStatementPresented

/-- A-29, s. 12. Québec care from withdrawn professional as payment gateway. -/
def section12 (insuredPerson insuredServiceInQuebec providerWithdrew : Prop) : Prop :=
  insuredPerson ∧ insuredServiceInQuebec ∧ providerWithdrew

/-- A-29, s. 13. Payment for qualifying services and assistive devices on regulated basis. -/
def section13 (coveredClaim regulatoryAmountDetermined : Prop) : Prop :=
  coveredClaim ∧ regulatoryAmountDetermined

/-- A-29, s. 13.1. Without-card claim capped at what Board would have paid an agreement professional. -/
def section13_1 (claimed boardWouldHavePaid : Nat) : Prop :=
  claimed ≤ boardWouldHavePaid

/-- A-29, s. 13.2. Institution-only reimbursement branch with statutory class restriction. -/
def section13_2 (specifiedSection3Institution reimbursableExpenditureUnderRegulations : Prop) : Prop :=
  specifiedSection3Institution ∧ reimbursableExpenditureUnderRegulations

/-- A-29, s. 13.2.1. Hearing-related benefit eligibility gateway. -/
def section13_2_1 (insuredPerson hearingDeficiency qualifyingServiceOrHearingAid : Prop) : Prop :=
  insuredPerson ∧ hearingDeficiency ∧ qualifyingServiceOrHearingAid

/-- A-29, s. 13.3. Professional completes and gives Board fee statement to insured person. -/
def section13_3 (professionalWithin12Or13_1 completesAndRemitsBoardFeeStatement : Prop) : Prop :=
  professionalWithin12Or13_1 → completesAndRemitsBoardFeeStatement

/-- A-29, s. 13.4. Specified assistive devices subject to prescribed conditions. -/
def section13_4 (assistiveDeviceInScope meetsPrescribedConditions : Prop) : Prop :=
  assistiveDeviceInScope → meetsPrescribedConditions

/-- A-29, s. 14. Exclusive listed payment or reimbursement routes for the main professional-service branch. -/
def section14 (claimRoute : String) : Prop :=
  claimRoute = "10" ∨ claimRoute = "11" ∨ claimRoute = "12" ∨ claimRoute = "13.1" ∨ claimRoute = "22.0.1"

/-- A-29, s. 14.1. Later qualifying registration triggers deemed insurance from service date. -/
def section14_1 (residentOrTemporaryResident receivedInsuredServiceWhileUnregistered laterRegisteredUnderSection9 : Prop) : Prop :=
  residentOrTemporaryResident ∧ receivedInsuredServiceWhileUnregistered ∧ laterRegisteredUnderSection9

/-- A-29, s. 14.2. Ordinary one-year claim deadline and discretionary inability exception. -/
def section14_2 (claimDate oneYearDeadline : Nat) (unableToFileEarlier boardConsidersLateClaim : Prop) : Prop :=
  claimDate ≤ oneYearDeadline ∨ (unableToFileEarlier ∧ boardConsidersLateClaim)

/-- A-29, s. 14.2.1. Board-funded examination or assessment under prescribed cases. -/
def section14_2_1 (caseDeterminedByRegulation boardRequestsExaminationOrAssessment : Prop) : Prop :=
  caseDeterminedByRegulation ∧ boardRequestsExaminationOrAssessment

/-- A-29, s. 14.2.2. Regulated reimbursement entitlement after requested examination or assessment. -/
def section14_2_2 (examinedOrAssessedUnder14_2_1 regulatoryConditionsMet : Prop) : Prop :=
  examinedOrAssessedUnder14_2_1 ∧ regulatoryConditionsMet

/-- A-29, s. 14.2.3. Covered examiner or assessor and Board request requirement. -/
def section14_2_3 (eligibleProfessional examinedOrAssessedAtBoardRequest : Prop) : Prop :=
  eligibleProfessional ∧ examinedOrAssessedAtBoardRequest

/-- A-29, s. 15. Eligible contracting parties and scope for supplemental insurance or benefit arrangements. -/
def section15 (insurerOrBenefitPlanAdministrator permittedStatutoryCoverage : Prop) : Prop :=
  insurerOrBenefitPlanAdministrator ∧ permittedStatutoryCoverage

/-- A-29, s. 15.1. Designation power for regulated specialized treatments. -/
def section15_1 (withinSpecializedTreatmentRegulation governmentDesignatesTreatment : Prop) : Prop :=
  withinSpecializedTreatmentRegulation ∧ governmentDesignatesTreatment

/-- A-29, s. 16. Employer’s transition obligation triggered by covered services becoming insured. -/
def section16 (employerAgreedToFundInsurance coveredServicesBecomeInsured : Prop) : Prop :=
  employerAgreedToFundInsurance ∧ coveredServicesBecomeInsured

/-- A-29, s. 18. Board subrogation for covered insured services respecting injury caused by third-party fault. -/
def section18 (insuredServicesFurnishedOrToBeFurnished injuryCausedByThirdPartyFault : Prop) : Prop :=
  insuredServicesFurnishedOrToBeFurnished ∧ injuryCausedByThirdPartyFault

/-- A-29, s. 18.1. Access to review of a covered Board decision. -/
def section18_1 (insuredOrEligibleProgramPerson coveredBoardDecision : Prop) : Prop :=
  insuredOrEligibleProgramPerson ∧ coveredBoardDecision

/-- A-29, s. 18.2. Written reasoned review application with six-month rule and inability exception. -/
def section18_2 (applicationDate sixMonthDeadline : Nat) (writtenWithReasons unableEarlier boardConsidersLate : Prop) : Prop :=
  writtenWithReasons ∧ (applicationDate ≤ sixMonthDeadline ∨ (unableEarlier ∧ boardConsidersLate))

/-- A-29, s. 18.3. Review decision with reasons within ordinary 90-day window. -/
def section18_3 (daysAfterReceipt : Nat) (decisionReasoned : Prop) : Prop :=
  daysAfterReceipt ≤ 90 ∧ decisionReasoned

/-- A-29, s. 18.3.1. Debt certificate branch when deadline passes without proceedings. -/
def section18_3_1 (amountUnpaid reviewPeriodExpired noProceeding : Prop) : Prop :=
  amountUnpaid ∧ reviewPeriodExpired ∧ noProceeding

/-- A-29, s. 18.3.2. Certificate allows recovery by withholding from Board debts to debtor. -/
def section18_3_2 (certificateIssued amountsBoardOwesDebtor : Prop) : Prop :=
  certificateIssued ∧ amountsBoardOwesDebtor

/-- A-29, s. 18.3.3. Debt decision enforceability through competent court filing. -/
def section18_3_3 (certificateFiled withFinalDecision courtHasJurisdiction : Prop) : Prop :=
  certificateFiled ∧ withFinalDecision ∧ courtHasJurisdiction

/-- A-29, s. 18.4. Review decision challenge within 60 days of notification. -/
def section18_4 (daysSinceReviewDecisionNotice : Nat) (wrongedApplicant : Prop) : Prop :=
  daysSinceReviewDecisionNotice ≤ 60 ∧ wrongedApplicant

/-- A-29, s. 19. Ministerial agreement authority with representative professional bodies. -/
def section19 (treasuryBoardApproval representativeProfessionalOrganization : Prop) : Prop :=
  treasuryBoardApproval ∧ representativeProfessionalOrganization

/-- A-29, s. 19.0.1. Patient care is a required consideration in negotiating agreements. -/
def section19_0_1 (agreementTermsConsiderCareForPatients : Prop) : Prop :=
  agreementTermsConsiderCareForPatients

/-- A-29, s. 19.1. Agreement authority for medical residents’ employment conditions. -/
def section19_1 (treasuryBoardApproval medicineResidentsRepresentativeBody : Prop) : Prop :=
  treasuryBoardApproval ∧ medicineResidentsRepresentativeBody

/-- A-29, s. 19.2. De-insurance trigger for special treatment of allocated amounts. -/
def section19_2 (formerlyInsuredService ceasedToBeInsured allocationForThatService : Prop) : Prop :=
  formerlyInsuredService ∧ ceasedToBeInsured ∧ allocationForThatService

/-- A-29, s. 20. Agreement continuity until replacement, subject to regulations. -/
def section20 (agreementExpired replacementNotInForce regulatoryOverride : Prop) : Prop :=
  agreementExpired ∧ replacementNotInForce ∧ ¬ regulatoryOverride

/-- A-29, s. 21. Agreement binds covered membership and professional fields. -/
def section21 (agreementUnder19 professionalInCoveredMembershipOrField : Prop) : Prop :=
  agreementUnder19 ∧ professionalInCoveredMembershipOrField

/-- A-29, s. 22. Ordinary entitlement gateway to Board remuneration. -/
def section22 (professionalSubjectToAgreement insuredServiceFurnishedPersonally : Prop) : Prop :=
  professionalSubjectToAgreement ∧ insuredServiceFurnishedPersonally

/-- A-29, s. 22.0.0.0.0.1. Mandatory INESSS consultation before regulation. -/
def section22_0_0_0_0_1 (regulationUnderTwelfthParagraphOf22 inesssConsulted : Prop) : Prop :=
  regulationUnderTwelfthParagraphOf22 → inesssConsulted

/-- A-29, s. 22.0.0.0.1. Specialized medical centre branch of remuneration exclusion. -/
def section22_0_0_0_1 (physicianServiceInSpecializedMedicalCentre statutoryRemunerationExclusion : Prop) : Prop :=
  physicianServiceInSpecializedMedicalCentre ∧ statutoryRemunerationExclusion

/-- A-29, s. 22.0.0.0.2. Regulatory maximum tariff for qualifying administrative services related to uninsured services. -/
def section22_0_0_0_2 (administrativeServiceRelatedToUninsuredService maximumPrescribedByRegulation : Prop) : Prop :=
  administrativeServiceRelatedToUninsuredService ∧ maximumPrescribedByRegulation

/-- A-29, s. 22.0.0.0.3. Remote service remuneration remains subject to prescribed conditions. -/
def section22_0_0_0_3 (agreementSubjectOrWithdrawnProfessional remoteInsuredService compliesWithApplicableRegulation : Prop) : Prop :=
  agreementSubjectOrWithdrawnProfessional ∧ remoteInsuredService ∧ compliesWithApplicableRegulation

/-- A-29, s. 22.0.0.1. Public tariff disclosure at covered physician practice locations. -/
def section22_0_0_1 (coveredPhysicianAndPracticeLocation requiredTariffPosting : Prop) : Prop :=
  coveredPhysicianAndPracticeLocation → requiredTariffPosting

/-- A-29, s. 22.0.0.2. Community pharmacist’s public insured-services list. -/
def section22_0_0_2 (pharmacistOutsideInstitution postsInsuredListInPublicView : Prop) : Prop :=
  pharmacistOutsideInstitution → postsInsuredListInPublicView

/-- A-29, s. 22.0.1. Board action gateway for suspected prohibited charge. -/
def section22_0_1 (boardBelievesPaymentContraryToAct coveredRecipientOfPayment : Prop) : Prop :=
  boardBelievesPaymentContraryToAct ∧ coveredRecipientOfPayment

/-- A-29, s. 22.0.2. Deemed remuneration treatment of prescribed drug-plan charge. -/
def section22_0_2 (pharmacistAmountChargedUnderSection31DrugInsuranceAct : Prop) : Prop :=
  pharmacistAmountChargedUnderSection31DrugInsuranceAct

/-- A-29, s. 22.1. Ordinary provider fee statement requires personal signature and filing within 90 days. -/
def section22_1 (daysAfterService : Nat) (statementPersonallySigned : Prop) : Prop :=
  daysAfterService ≤ 90 ∧ statementPersonallySigned

/-- A-29, s. 22.1.0.1. Required information for pharmacy remuneration by Board. -/
def section22_1_0_1 (coveredPharmacyClaim providedRequiredInformationToBoard : Prop) : Prop :=
  coveredPharmacyClaim → providedRequiredInformationToBoard

/-- A-29, s. 22.2. Nonconformity review for claimed services or payments in the preceding 60 months. -/
def section22_2 (monthsSincePayment : Nat) (claimedNotYetPaid boardBelievesNonconformity : Prop) : Prop :=
  (claimedNotYetPaid ∨ monthsSincePayment ≤ 60) ∧ boardBelievesNonconformity

/-- A-29, s. 22.3. Special debt recovery gateway after uncontested Board decision. -/
def section22_3 (section22_2DecisionUncontested boardUnableToRecoverViaOrdinaryPaymentRoutes : Prop) : Prop :=
  section22_2DecisionUncontested ∧ boardUnableToRecoverViaOrdinaryPaymentRoutes

/-- A-29, s. 22.4. Express exclusion of monetary administrative penalty from this debt branch. -/
def section22_4 (owedUnderCoveredDecision monetaryAdministrativePenalty : Prop) : Prop :=
  owedUnderCoveredDecision ∧ ¬ monetaryAdministrativePenalty

/-- A-29, s. 22.5. Already-served offence statement precludes penalty notice on identical provision, date and facts. -/
def section22_5 (statementOfOffenceAlreadyServed sameProvision sameDay sameFacts : Prop) : Prop :=
  statementOfOffenceAlreadyServed ∧ sameProvision ∧ sameDay ∧ sameFacts

/-- A-29, s. 22.6. Publicity of qualifying uncontested or withdrawn decisions with third-person confidentiality. -/
def section22_6 (coveredBoardDecision notContestedInTime contestationWithdrawn concernsUnaffectedPersonPersonalInformation : Prop) : Prop :=
  coveredBoardDecision ∧ (notContestedInTime ∨ contestationWithdrawn) ∧ ¬ concernsUnaffectedPersonPersonalInformation

/-- A-29, s. 23. Agreements may not provide additional remuneration for insured services. -/
def section23 (agreementProvidesAdditionalRemunerationForInsuredServices : Prop) : Prop :=
  ¬ agreementProvidesAdditionalRemunerationForInsuredServices

/-- A-29, s. 24. Questioning professional quality alone does not authorize payment refusal. -/
def section24 (qualityOfActIsOnlyReason : Prop) : Prop :=
  qualityOfActIsOnlyReason

/-- A-29, s. 25. Specified disciplinary action requires payment refusal or suspension. -/
def section25 (qualifyingDisciplinaryAction paymentRefusedOrSuspended : Prop) : Prop :=
  qualifyingDisciplinaryAction → paymentRefusedOrSuspended

/-- A-29, s. 26. Registered-mail notice for becoming withdrawn under regulatory conditions. -/
def section26 (professionalNotifiesBoardByRegisteredMail prescribedWithdrawalConditions : Prop) : Prop :=
  professionalNotifiesBoardByRegisteredMail ∧ prescribedWithdrawalConditions

/-- A-29, s. 27. Five years of prior agreement participation for the statutory authorization application. -/
def section27 (yearsSubjectToAgreement : Nat) : Prop :=
  5 ≤ yearsSubjectToAgreement

/-- A-29, s. 28. Re-engagement procedure for withdrawn professionals. -/
def section28 (withdrawnProfessional notifiesBoardByRegisteredMail prescribedConditions : Prop) : Prop :=
  withdrawnProfessional ∧ notifiesBoardByRegisteredMail ∧ prescribedConditions

/-- A-29, s. 29. Public notice for covered participation changes. -/
def section29 (changeUnder26Or28 residentsNotifiedInRequiredManner : Prop) : Prop :=
  changeUnder26Or28 → residentsNotifiedInRequiredManner

/-- A-29, s. 30. Consultation and ministerial threshold concern for regulation. -/
def section30 (santeQuebecConsulted ministerFindsNonParticipationThresholdConcern : Prop) : Prop :=
  santeQuebecConsulted ∧ ministerFindsNonParticipationThresholdConcern

/-- A-29, s. 30.1. Consultation and access or quality grounds for ministerial order. -/
def section30_1 (santeQuebecConsulted ministerFindsQualityOrSupplyConcern : Prop) : Prop :=
  santeQuebecConsulted ∧ ministerFindsQualityOrSupplyConcern

/-- A-29, s. 30.2. Sections 8 and 17 of Regulations Act do not apply to covered instruments. -/
def section30_2 (procedureSection : Nat) (coveredRegulationOrOrder : Prop) : Prop :=
  coveredRegulationOrOrder ∧ (procedureSection = 8 ∨ procedureSection = 17)

/-- A-29, s. 31. Fine range for withdrawn professional’s prohibited remuneration. -/
def section31 (fine : Nat) (repeatConviction : Bool) : Prop :=
  if repeatConviction then 10000 ≤ fine ∧ fine ≤ 100000 else 5000 ≤ fine ∧ fine ≤ 50000

/-- A-29, s. 32. Notice rule for Board payment to insured person for withdrawn professional fees. -/
def section32 (boardPaysInsuredPerson forFeesOfWithdrawnProfessional : Prop) : Prop :=
  boardPaysInsuredPerson ∧ forFeesOfWithdrawnProfessional

/-- A-29, s. 33. Copy duty when Board rejects all or part of claim. -/
def section33 (boardNotifiesInsuredPersonOfNonPayment copySentAsRequired : Prop) : Prop :=
  boardNotifiesInsuredPersonOfNonPayment → copySentAsRequired

/-- A-29, s. 34. Claim after 90 days with at least 30 days’ advance written notice and no copied Board notice. -/
def section34 (daysFromAccount noticeDays : Nat) (noBoardNoticeReceived : Prop) : Prop :=
  noBoardNoticeReceived ∧ 90 ≤ daysFromAccount ∧ 30 ≤ noticeDays

/-- A-29, s. 35. Payment on §§33–34 professional claim goes directly to professional. -/
def section35 (boardPaysProfessionalClaimUnder33Or34 paidDirectlyToProfessional : Prop) : Prop :=
  boardPaysProfessionalClaimUnder33Or34 → paidDirectlyToProfessional

/-- A-29, s. 36. Three statutory exceptions for professionals outside an agreement. -/
def section36 (professionalNotSubjectToAgreement route11 route31To35 regulatedQuebecEmergency : Prop) : Prop :=
  professionalNotSubjectToAgreement ∧ (route11 ∨ route31To35 ∨ regulatedQuebecEmergency)

end QuebecLaw.HealthInsurance.Provisions001To117
