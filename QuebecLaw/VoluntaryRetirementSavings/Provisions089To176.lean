namespace QuebecLaw.VoluntaryRetirementSavings.Provisions089To176

/-- Verify the applicable pension plan, statutory edition, regulations and savings independently. -/
def inApplicableEdition (editionVerified rule : Prop) : Prop :=
  editionVerified ∧ rule

/-- R-17.0.1, s. 70.9. Fund pensions continue until payment of benefits. -/
def fundPensionContinues (fundBeneficiary beforeSettlementPayment : Prop) : Prop :=
  fundBeneficiary ∧ beforeSettlementPayment

/-- R-17.0.1, s. 70.10. Winding-up benefit valuation and payment follow regulations. -/
def fundSettlementRegulation (prescribedValue prescribedConditions prescribedMethod : Prop) : Prop :=
  prescribedValue ∧ prescribedConditions ∧ prescribedMethod

/-- R-17.0.1, s. 70.11. Applies plan amendment and winding-up rules with prescribed changes. -/
def fundWindUpPlanRules (fundBeingWoundUp prescribedModificationsApplied : Prop) : Prop :=
  fundBeingWoundUp ∧ prescribedModificationsApplied

/-- R-17.0.1, s. 70.12. Authorizes qualifying fund transfer on amalgamation. -/
def fundTransferOnAmalgamation (amalgamation liquidationUnder38 statutoryPlanDesignated agencyConditions : Prop) : Prop :=
  amalgamation ∧ liquidationUnder38 ∧ statutoryPlanDesignated ∧ agencyConditions

/-- R-17.0.1, s. 71. Spouse classification by marriage, civil union or qualifying cohabitation. -/
def spousalClassification (marriedOrCivilUnion memberNotMarriedOrCivilUnion qualifyingChild : Prop) (cohabitationMonths : Nat) : Prop :=
  marriedOrCivilUnion ∨ (memberNotMarriedOrCivilUnion ∧ (36 ≤ cohabitationMonths ∨ (12 ≤ cohabitationMonths ∧ qualifyingChild)))

/-- R-17.0.1, s. 72. Account balance plus interest until payment. -/
def ordinaryAccountDeathBenefit (balance accruedInterest : Nat) : Nat :=
  balance + accruedInterest

/-- R-17.0.1, s. 73. 60% minimum surviving spouse pension. -/
def minimumSpousalFundPension (survivorPension priorPension : Nat) : Prop :=
  60 * priorPension ≤ 100 * survivorPension

/-- R-17.0.1, s. 73.1. Pre-payment death benefit includes accrued fund values and further interest. -/
def prePaymentFundDeathBenefit (sumsAtDeath interestFromDeathToPayment : Nat) : Nat :=
  sumsAtDeath + interestFromDeathToPayment

/-- R-17.0.1, s. 73.2. Surviving spouse may retain benefit in plan with unlocked credit and membership. -/
def spouseRetainedBenefitCredit (survivingSpouse requestedRetention entitledUnder72Or73_1 : Prop) : Prop :=
  survivingSpouse ∧ requestedRetention ∧ entitledUnder72Or73_1

/-- R-17.0.1, s. 73.3. Written waiver revocation by relevant death or first-payment cutoff. -/
def revocationBeforeRelevantEvent (administratorNotifiedInWriting withinRelevantTime : Prop) : Prop :=
  administratorNotifiedInWriting ∧ withinRelevantTime

/-- R-17.0.1, s. 73.4. Relationship end terminates rights absent written continuation instruction. -/
def endedSpousalBenefitRights (statutoryRelationshipEnding memberWrittenContinuationNotice : Prop) : Prop :=
  statutoryRelationshipEnding ∧ ¬ memberWrittenContinuationNotice

/-- R-17.0.1, s. 73.5. Member request triggers redetermination following termination of spouse’s right. -/
def requestedFundPensionRedetermination (setWithSpouseRight rightEndedUnder73_4 requestedFromAdministrator : Prop) : Prop :=
  setWithSpouseRight ∧ rightEndedUnder73_4 ∧ requestedFromAdministrator

/-- R-17.0.1, s. 73.6. Regulatory method for redetermination. -/
def prescribedRedetermination (under73_5 followsRegulation : Prop) : Prop :=
  under73_5 ∧ followsRegulation

/-- R-17.0.1, s. 74. Civil Code articles incorporated for designations and revocations. -/
def beneficiaryDesignationCodeRange : Nat × Nat :=
  (2445, 2459)

/-- R-17.0.1, s. 75. Written application and specified event for partition. -/
def formalPartitionApplication (qualifyingRelationshipJudgmentOrDissolution writtenApplication : Prop) : Prop :=
  qualifyingRelationshipJudgmentOrDissolution ∧ writtenApplication

/-- R-17.0.1, s. 76. Benefit statement availability upon filing qualifying proceeding and written request. -/
def benefitStatementRequest (listedProceeding writtenApplication : Prop) : Prop :=
  listedProceeding ∧ writtenApplication

/-- R-17.0.1, s. 77. One-year written partition agreement with 50% cap. -/
def deFactoPartitionGate (qualifyingDeFactoRelationshipEnded writtenAgreement duringEnsuingYear : Prop) (percent : Nat) : Prop :=
  qualifyingDeFactoRelationshipEnded ∧ writtenAgreement ∧ duringEnsuingYear ∧ percent ≤ 50

/-- R-17.0.1, s. 78. Regulatory partition rules apply to both account types and covered fund. -/
def partitionRulesPrescribed (coveredAccountOrFund regulatoryRulesFollowed : Prop) : Prop :=
  coveredAccountOrFund ∧ regulatoryRulesFollowed

/-- R-17.0.1, s. 79. Regulated cost ceiling and equal spouse allocation. -/
def partitionCostsWithinLimitAndShared (costs limit chargedFirst chargedSecond : Nat) : Prop :=
  costs ≤ limit ∧ chargedFirst + chargedSecond = costs ∧ chargedFirst = chargedSecond

/-- R-17.0.1, s. 80. Discretionary liquidation after violation of Retraite Québec order. -/
def liquidationForDisobeyingOrder (administratorFailedToComplyWithRetraiteQuebecOrder : Prop) : Prop :=
  administratorFailedToComplyWithRetraiteQuebecOrder

/-- R-17.0.1, s. 81. Mandatory liquidation when AMF revokes or cancels authorization. -/
def liquidationRequiredAfterRevocation (amfAuthorizationRevoked amfAuthorizationCancelled : Prop) : Prop :=
  amfAuthorizationRevoked ∨ amfAuthorizationCancelled

/-- R-17.0.1, s. 82. Notice and agency authorization required for voluntary termination. -/
def administratorTerminationPrerequisites (priorWrittenNotice authorizedLiquidation : Prop) : Prop :=
  priorWrittenNotice ∧ authorizedLiquidation

/-- R-17.0.1, s. 83. Liquidation on day 120 after receiving notice of decision. -/
def ordinaryLiquidationDay : Nat :=
  120

/-- R-17.0.1, s. 84. Thirty days from receipt to notify members and employers and copy Retraite Québec. -/
def liquidationNoticeDeadlineDays : Nat :=
  30

/-- R-17.0.1, s. 85. Agency grounds to extend liquidation term. -/
def liquidationExtensionGrounds (agencySatisfiedImpossible agencyConsidersMemberInterest : Prop) : Prop :=
  agencySatisfiedImpossible ∨ agencyConsidersMemberInterest

/-- R-17.0.1, s. 86. Contributions continue until transfer to destination plan. -/
def requiredContributionUntilTransfer (section59RemittanceDue beforeAssetTransfer : Prop) : Prop :=
  section59RemittanceDue ∧ beforeAssetTransfer

/-- R-17.0.1, s. 87. Remedial order interrupts liquidation until certification. -/
def liquidationInterrupted (remedialOrder agencyCertifiedCompliance : Prop) : Prop :=
  remedialOrder ∧ ¬ agencyCertifiedCompliance

/-- R-17.0.1, s. 88. Debit variable benefits paid before full settlement. -/
def variableBenefitAccountReduction (account accruedPayments : Nat) : Nat :=
  account - accruedPayments

/-- R-17.0.1, s. 89. Refund and transfer costs fall to plan assets if administrator insolvent. -/
def costsPaidFromPlanAssets (administratorInsolvent : Prop) : Prop :=
  administratorInsolvent

/-- R-17.0.1, s. 90. Termination upon liquidation of all plan assets and applicable fund. -/
def planTerminationGate (allAssetsLiquidated applicableLifeFundLiquidated : Prop) : Prop :=
  allAssetsLiquidated ∧ applicableLifeFundLiquidated

/-- R-17.0.1, s. 91. Sixty-day post-liquidation deadline. -/
def postLiquidationReportingDays : Nat :=
  60

/-- R-17.0.1, s. 92. Amounts due to untraceable affected person transferred to revenue minister. -/
def untraceableAmountTransferred (personUntraceable terminationAffectsPerson amountDue : Prop) : Prop :=
  personUntraceable ∧ terminationAffectsPerson ∧ amountDue

/-- R-17.0.1, s. 93. Revocation of registration 60 days after liquidation account rendered. -/
def deregistrationDelayDays : Nat :=
  60

/-- R-17.0.1, s. 94. Chapter includes section 104 administrator. -/
def provisionalAdministratorIncluded (actingUnder104 : Prop) : Prop :=
  actingUnder104

/-- R-17.0.1, s. 95. Statement deadlines after year-end, employment termination notice, and death notice. -/
def ordinaryStatementDeadlines : Nat × Nat × Nat :=
  (45, 30, 30)

/-- R-17.0.1, s. 96. Retraite Québec monitors statutory conformity of plan administration and operation. -/
def supervisionDuty (voluntaryRetirementSavingsPlan : Prop) : Prop :=
  voluntaryRetirementSavingsPlan

/-- R-17.0.1, s. 97. Information power through general or specific instructions. -/
def agencyInformationPower (generalInstruction specificInstruction : Prop) : Prop :=
  generalInstruction ∨ specificInstruction

/-- R-17.0.1, s. 98. Retraite Québec remedial order may target administrator or employer. -/
def remedialOrderTarget (planAdministrator employer : Prop) : Prop :=
  planAdministrator ∨ employer

/-- R-17.0.1, s. 100. Gate for examination of plan records and copies. -/
def planDocumentInspectionGate (appointedInspector reasonableTime keptByAdministratorOrEmployer planRelatedDocument : Prop) : Prop :=
  appointedInspector ∧ reasonableTime ∧ keptByAdministratorOrEmployer ∧ planRelatedDocument

/-- R-17.0.1, s. 101. Required content of periodically published web bulletin. -/
def periodicBulletinRequired (containsGeneralInstructions containsPrescribedInformation : Prop) : Prop :=
  containsGeneralInstructions ∧ containsPrescribedInformation

/-- R-17.0.1, s. 102. Retraite Québec may seek injunction in Superior Court. -/
def injunctionApplicationGate (matterCoveredByAct superiorCourt : Prop) : Prop :=
  matterCoveredByAct ∧ superiorCourt

/-- R-17.0.1, s. 103. Own-initiative intervention without notice in covered proceedings. -/
def agencyInterventionGate (civilAction arbitrationProceeding pertainsToAct : Prop) : Prop :=
  (civilAction ∨ arbitrationProceeding) ∧ pertainsToAct

/-- R-17.0.1, s. 104. Five grounds for provisional administration. -/
def provisionalAdministrationGround (inquiryConformityOrAdministration agencyFindsNonconformity agencyFindsMisconduct knownDisobedience amfAuthorizationInterrupted : Prop) : Prop :=
  inquiryConformityOrAdministration ∨ agencyFindsNonconformity ∨ agencyFindsMisconduct ∨ knownDisobedience ∨ amfAuthorizationInterrupted

/-- R-17.0.1, s. 105. Agency fixes designated provisional administrator’s remuneration, allowances and indemnities. -/
def provisionalAdministratorPayAuthority : String :=
  "Retraite Québec"

/-- R-17.0.1, s. 106. Plan assets bear provisional administration expenses in insolvency. -/
def provisionalCostsFromAssets (administratorInsolvent : Prop) : Prop :=
  administratorInsolvent

/-- R-17.0.1, s. 107. Applies relevant incorporated AMF powers to authorized administrators. -/
def amfPowersApplyToAuthorizedAdministrator (authorizedAdministrator powerUnderIncorporatedActs : Prop) : Prop :=
  authorizedAdministrator ∧ powerUnderIncorporatedActs

/-- R-17.0.1, s. 108. AMF may prescribe forms for its statutory role. -/
def amfFormAuthority (neededForFunctionsUnderAct : Prop) : Prop :=
  neededForFunctionsUnderAct

/-- R-17.0.1, s. 108.1. AMF may require useful documents or information from covered actors. -/
def amfInformationRequestGate (authorizedAdministrator applicant usefulForAssessment : Prop) : Prop :=
  (authorizedAdministrator ∨ applicant) ∧ usefulForAssessment

/-- R-17.0.1, s. 109. Subset of provisions administered by AMF using whole-number sections. -/
def amfAdministersAuthorizationSection (provision : Nat) : Prop :=
  provision = 14 ∨ (28 ≤ provision ∧ provision ≤ 44) ∨ (107 ≤ provision ∧ provision ≤ 108) ∨ provision = 114 ∨ provision = 115

/-- R-17.0.1, s. 110. CNESST oversight of the enumerated employer obligations. -/
def labourCommissionOversight (section45SecondParagraph section47Where45Applies section48 : Prop) : Prop :=
  section45SecondParagraph ∨ section47Where45Applies ∨ section48

/-- R-17.0.1, s. 111. Incorporates Labour Standards Act sections 103–110 for covered inquiries. -/
def labourInquiryIncorporation (inquiryUnderSection110 : Prop) : Prop :=
  inquiryUnderSection110

/-- R-17.0.1, s. 112. Decision or order challenge in Administrative Tribunal within 30 days of notification. -/
def tribunalChallengeGate (personConcerned agencyDecisionOrOrder : Prop) (elapsedDays : Nat) : Prop :=
  personConcerned ∧ agencyDecisionOrOrder ∧ elapsedDays ≤ 30

/-- R-17.0.1, s. 113. Government rulemaking on registration and filings under section 3. -/
def planRegistrationRegulationAuthority (registrationMechanism filingRequirements : Prop) : Prop :=
  registrationMechanism ∨ filingRequirements

/-- R-17.0.1, s. 114. AMF can prescribe authorization fees. -/
def amfAuthorizationFeeRegulation (authorizationApplicationFees : Prop) : Prop :=
  authorizationApplicationFees

/-- R-17.0.1, s. 115. Minimum AMF bulletin consultation before minister-approved regulation. -/
def ministerStreamDraftMinimumDays (daysSinceDraftPublication : Nat) : Prop :=
  30 ≤ daysSinceDraftPublication

/-- R-17.0.1, s. 116. Statutory fine range for enumerated offences. -/
def section116FineRange : Nat × Nat :=
  (1000, 75000)

/-- R-17.0.1, s. 117. Statutory minimum and maximum differentiated by natural person status. -/
def section117FineRange (naturalPerson : Bool) : Nat × Nat :=
  (5000, if naturalPerson then 75000 else 200000)

/-- R-17.0.1, s. 118. Employer §59 or §45(2) fine range with doubling for subsequent conviction. -/
def remittanceOffenceFineRange (subsequentConviction : Bool) : Nat × Nat :=
  if subsequentConviction then (1000, 20000) else (500, 10000)

/-- R-17.0.1, s. 119. Fine range and doubling for listed employer contraventions. -/
def employerOffenceFineRange (subsequentConviction : Bool) : Nat × Nat :=
  if subsequentConviction then (1200, 2400) else (600, 1200)

/-- R-17.0.1, s. 120. Member misrepresentation fine range, doubled on subsequent conviction. -/
def memberMisrepresentationFineRange (subsequentConviction : Bool) : Nat × Nat :=
  if subsequentConviction then (500, 1000) else (250, 500)

/-- R-17.0.1, s. 121. Participant commits same offence within statutory scope. -/
def participationOffenceGate (principalOffenceUnder116Or117 assistance inducement : Prop) : Prop :=
  principalOffenceUnder116Or117 ∧ (assistance ∨ inducement)

/-- R-17.0.1, s. 122. AMF prosecutorial authority for enumerated offences. -/
def amfProceedingsGate (section117Para6MisrepresentationToAmf section117Para8Offence : Prop) : Prop :=
  section117Para6MisrepresentationToAmf ∨ section117Para8Offence

/-- R-17.0.1, s. 123. Knowledge-based prescription and absolute offence-date limit. -/
def outsideProsecutionPeriod (threeYearPrescriptionReached moreThanFiveYearsFromOffence : Prop) : Prop :=
  threeYearPrescriptionReached ∨ moreThanFiveYearsFromOffence

/-- R-17.0.1, s. 124. Fiscal year cannot exceed 12 months without authorization. -/
def fiscalYearDurationGate (months : Nat) (retirementAgencyAuthorized : Prop) : Prop :=
  months ≤ 12 ∨ retirementAgencyAuthorized

/-- R-17.0.1, s. 125. Default unassignability and unseizability of enumerated amounts. -/
def protectedFunds (listedContributionRefundBenefitOrAward lawProvidesOtherwise : Prop) : Prop :=
  listedContributionRefundBenefitOrAward ∧ ¬ lawProvidesOtherwise

/-- R-17.0.1, s. 125.1. Ordinary offset ceiling in twelfths of a currency unit. -/
def ordinaryOffsetCapTwelfths (benefit debt : Nat) : Nat :=
  max (3 * benefit) (min debt (6 * benefit))

/-- R-17.0.1, s. 126. Allows pooling member accounts for investment of plan assets. -/
def investmentPoolingAllowed (fundsInMembersAccounts purposeInvestPlanAssets : Prop) : Prop :=
  fundsInMembersAccounts ∧ purposeInvestPlanAssets

/-- R-17.0.1, s. 127. Intergovernmental agreement authority for Retraite Québec and AMF. -/
def intergovernmentalAgreementGate (otherCanadianGovernmentOrBody statutoryAuthority : Prop) : Prop :=
  otherCanadianGovernmentOrBody ∧ statutoryAuthority

/-- R-17.0.1, s. 138. Plans commencing before 2015 have first year ending December 31, 2015. -/
def initialFiscalYearSpecialEnd (planCommencement : Nat) : Prop :=
  planCommencement < 20150101

/-- R-17.0.1, s. 140. Tests the cohorts with December 31 deadlines in 2016 and 2017 respectively. -/
def initialEnrollmentCohorts (eligibleJune2016 eligibleJune2017 : Nat) : Prop × Prop :=
  (20 ≤ eligibleJune2016, 10 ≤ eligibleJune2017 ∧ eligibleJune2017 ≤ 19)

/-- R-17.0.1, s. 141. Threshold from July 2016 through June 2017 in section 48(3). -/
def firstTransitionEmployeeThreshold : Nat :=
  20

/-- R-17.0.1, s. 142. Multiple plans may be offered from a Government-set date no earlier than 2018. -/
def multipleOfferingGate (operativeDate : Nat) (dateSetByGovernment : Prop) : Prop :=
  20180101 ≤ operativeDate ∧ dateSetByGovernment

/-- R-17.0.1, s. 143. First AMF fee regulation may commence on publication or specified later date. -/
def initialAmfFeeRegulationCommencement (publicationDate specifiedLaterDate : Nat) : Nat :=
  max publicationDate specifiedLaterDate

/-- R-17.0.1, s. 144. Temporary reporting requirement for initial decade after July 1, 2014. -/
def initialReportingWindow (annualPeriodWithinFirstTenYearsAfterJuly2014 : Prop) : Prop :=
  annualPeriodWithinFirstTenYearsAfterJuly2014

/-- R-17.0.1, s. 145. Default statutory portfolio applies outside Finance and Labour exceptions. -/
def ministerialDefaultAllocation (financeException labourException : Prop) : Prop :=
  ¬ financeException ∧ ¬ labourException

end QuebecLaw.VoluntaryRetirementSavings.Provisions089To176
