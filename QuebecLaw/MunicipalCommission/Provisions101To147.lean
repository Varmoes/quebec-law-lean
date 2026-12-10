namespace QuebecLaw.MunicipalCommission.Provisions101To147

/-- C-35 s. 67. Tax-sale eligibility, announcement and bidding order. -/
def taxSaleAuctionCoreComplies
    (commissionDesignate subjectImmovableInNotice priorExigibleTaxesUnpaid
      amountIncludingCostsAnnounced soldToHighestBidder inNoticeOrderAndSeparately : Prop) : Prop :=
  commissionDesignate ∧ subjectImmovableInNotice ∧ priorExigibleTaxesUnpaid ∧
    amountIncludingCostsAnnounced ∧ soldToHighestBidder ∧ inNoticeOrderAndSeparately

/-- C-35 s. 67.1. Opposition route to competent court. -/
def taxSaleSuspensionOppositionAvailable (opposition competentDistrictCourtByRollValue : Prop) : Prop :=
  opposition ∧ competentDistrictCourtByRollValue

/-- C-35 s. 68. Adjournment after oral notice. -/
def taxSaleAdjournmentComplies
    (cannotSellAllOnFixedDay nextEligibleWorkingDay oralNoticeToPersonsPresent : Prop) : Prop :=
  cannotSellAllOnFixedDay ∧ nextEligibleWorkingDay ∧ oralNoticeToPersonsPresent

/-- C-35 s. 69. Owner bidding prohibition and resale on nonpayment. -/
def taxSaleImmediatePaymentRule (bidderIsOwner immediatePayment occurredResale : Prop) : Prop :=
  ¬ bidderIsOwner ∧ (¬ immediatePayment → occurredResale)

/-- C-35 s. 70. Signed duplicate certificate and delivery on payment. -/
def adjudicationCertificateRequired (purchaserPaidPrice : Prop) : Prop :=
  purchaserPaidPrice

/-- C-35 s. 71. Possession application and notice. -/
def taxSalePossessionApplicationEligible
    (noticeDays : Nat) (cannotObtainDelivery servedOnPersonRefusing competentSuperiorCourt : Prop) :
      Prop :=
  3 ≤ noticeDays ∧ cannotObtainDelivery ∧ servedOnPersonRefusing ∧ competentSuperiorCourt

/-- C-35 s. 72. Eight-day registrar transmission of lists and purchaser names.. -/
def taxSaleListTransmissionTimely
    (daysAfterClosing : Nat) (soldAndUnsoldListsAndPurchaserNamesSentToRegistrar : Prop) : Prop :=
  daysAfterClosing ≤ 8 ∧ soldAndUnsoldListsAndPurchaserNamesSentToRegistrar

/-- C-35 s. 73. Direct distribution gate, with court clerk route otherwise.. -/
def commissionDistributesTaxSaleProceedsDirectly
    (proceeds taxesInterestCosts : Nat) (certifiedAssessmentInstalmentStatementProduced : Prop) :
      Prop :=
  ¬ certifiedAssessmentInstalmentStatementProduced ∧ proceeds ≤ taxesInterestCosts

/-- C-35 s. 74. Definitive deed after non-redemption and proof. -/
def definitiveTaxSaleDeedEntitlement
    (redemptionPeriodExpired redeemed certificateProduced interveningTaxesPaidAndProved : Prop) :
      Prop :=
  redemptionPeriodExpired ∧ ¬ redeemed ∧ certificateProduced ∧ interveningTaxesPaidAndProved

/-- C-35 s. 75. Ordinary purge and exception. -/
def ordinaryTaxSalePurgesHypothec
    (saleComplies hypothecFallsWithinListedInstalmentException : Prop) : Prop :=
  saleComplies ∧ ¬ hypothecFallsWithinListedInstalmentException

/-- C-35 s. 76. Two years from adjudication. -/
def taxSaleAnnulmentPrescriptionYears : Nat := 2

/-- C-35 s. 77. One- or two-year period from adjudication and distinct 10% whole-or-part-year interest formula.. -/
def taxSaleRedemptionYears
    (cityAndTownsActMunicipality : Bool) : Nat := if cityAndTownsActMunicipality then 1 else 2

/-- C-35 s. 78. Certificate and distribution. -/
def redemptionCertificateDeliveryComplies
    (certificateTriplicate copyToOwner copyToRegistrar ownerBearsCost : Prop) : Prop :=
  certificateTriplicate ∧ copyToOwner ∧ copyToRegistrar ∧ ownerBearsCost

/-- C-35 s. 79. Third-party redemption without authorization and 8% annual reimbursement interest.. -/
def thirdPartyTaxSaleRedemptionEligible
    (sameRedemptionConditions actsInSaleTimeOwnersName : Prop) : Prop :=
  sameRedemptionConditions ∧ actsInSaleTimeOwnersName

/-- C-35 s. 80. Necessary work claim, 5% annual interest and retention. -/
def taxSalePurchaserRepairRetentionAvailable
    (qualifyingNecessaryImprovementsOrRepairs claimNotPaid : Prop) : Prop :=
  qualifyingNecessaryImprovementsOrRepairs ∧ claimNotPaid

/-- C-35 s. 82. Municipal bid maximum and authorized agent. -/
def defaultingMunicipalityTaxSaleBidAllowed
    (bid taxesInterestCosts priorOrEqualRankClaims : Nat) (commissionAuthorizedAgent : Prop) : Prop
      :=
  commissionAuthorizedAgent ∧ bid ≤ taxesInterestCosts + priorOrEqualRankClaims

/-- C-35 s. 83. Adds intervening tax or instalments on redemption. -/
def municipalTaxSalePurchaseRedemptionPriceIncludesInterveningTax
    (purchasedByMunicipality rightExercised : Prop) : Prop :=
  purchasedByMunicipality ∧ rightExercised

/-- C-35 s. 84. Registration and cancellation without fees.. -/
def municipalTaxSaleRegistrationFeeExempt
    (documentGivesEffectToAdjudicationToDefaultingMunicipality
      cancellationResultingFromSuchAdjudication : Prop) : Prop :=
  documentGivesEffectToAdjudicationToDefaultingMunicipality ∨ cancellationResultingFromSuchAdjudication

/-- C-35 s. 85. Local population threshold. -/
def localMunicipalitySubjectToCommissionAudit (population : Nat) : Prop :=
  population < 100000

/-- C-35 s. 86. One permissive municipal value-for-money route. -/
def underTenThousandMunicipalityValueForMoneyAuditMayBeIncluded
    (population : Nat) (commissionConsidersAppropriate : Prop) : Prop :=
  population < 10000 ∧ commissionConsidersAppropriate

/-- C-35 s. 86.1. Exclusion of policy or objective merits.. -/
def commissionAuditScopePermitted (questionsMeritsOfPoliciesOrObjectives : Prop) : Prop :=
  ¬ questionsMeritsOfPoliciesOrObjectives

/-- C-35 s. 86.2. Records duty on request. -/
def auditeeRecordProductionRequired
    (auditeeOrOfficerOrEmployee requestedByCommission commissionConsidersNecessary : Prop) : Prop :=
  auditeeOrOfficerOrEmployee ∧ requestedByCommission ∧ commissionConsidersNecessary

/-- C-35 s. 86.3. Premises supplied for assigned audit staff.. -/
def auditPremisesProvisionRequired
    (coveredAuditee staffOrExpertAssigned premisesConsideredNecessary : Prop) : Prop :=
  coveredAuditee ∧ staffOrExpertAssigned ∧ premisesConsideredNecessary

/-- C-35 s. 86.4. Audit scope for recipients of assistance. -/
def assistanceUseAuditAuthorized
    (assistanceGrantedByCoveredBody auditConcernsUseOfAssistance : Prop) : Prop :=
  assistanceGrantedByCoveredBody ∧ auditConcernsUseOfAssistance

/-- C-35 s. 86.5. Auditor copies and promptness.. -/
def assistanceRecipientAuditorProductionComplies
    (commissionRequested annualStatements auditorReportOnStatements applicableOtherReports
      sentPromptly : Prop) : Prop :=
  commissionRequested → annualStatements ∧ auditorReportOnStatements ∧ applicableOtherReports ∧ sentPromptly

/-- C-35 s. 86.6. Annual report deadline, significant matters and conflicts. -/
def commissionAnnualAuditReportComplies
    (reportedBySeptember30 includesMattersForAuditeeAttention disclosesPotentialConflicts : Prop) :
      Prop :=
  reportedBySeptember30 ∧ includesMattersForAuditeeAttention ∧ disclosesPotentialConflicts

/-- C-35 s. 86.7. Primary and simultaneous common routing. -/
def commissionAuditReportMainRoutingComplies
    (transmittedToPrimaryRecipient simultaneouslySentToMinister simultaneouslyPublishedOnWebsite :
      Prop) : Prop :=
  transmittedToPrimaryRecipient ∧ simultaneouslySentToMinister ∧ simultaneouslyPublishedOnWebsite

/-- C-35 s. 86.8. First meeting tabling by municipality or metropolitan community.. -/
def receivedAuditReportTablingComplies (coveredCouncil tabledAtFirstMeetingAfterReceipt : Prop) : Prop :=
  coveredCouncil → tabledAtFirstMeetingAfterReceipt

/-- C-35 s. 86.9. Compulsion bar and separate review or injunction exception. -/
def commissionAuditCompulsionBarApplies
    (protectedCommissionActor informationObtainedInAuditFunctions
      testimonyOrDocumentProductionSought : Prop) : Prop :=
  protectedCommissionActor ∧ informationObtainedInAuditFunctions ∧ testimonyOrDocumentProductionSought

/-- C-35 s. 86.10. Management conflict bars audit of municipality or related body.. -/
def commissionAuditConflictBarsAudit
    (currentlyOrInAuditPeriodPerformedCoveredManagementRole targetMunicipalityOrRelatedBody : Prop)
      : Prop :=
  currentlyOrInAuditPeriodPerformedCoveredManagementRole ∧ targetMunicipalityOrRelatedBody

/-- C-35 s. 87. Adoption and prerequisites. -/
def commissionProcedureRuleTakesEffect
    (majorityOfMembers consistencyWithAct governmentApproval gazettePublication : Prop) : Prop :=
  majorityOfMembers ∧ consistencyWithAct ∧ governmentApproval ∧ gazettePublication

/-- C-35 s. 88. Signature and service routes.. -/
def commissionWitnessSummonsProcedureComplies
    (signedByMemberOrSecretary superiorCourtService registeredMailNotification : Prop) : Prop :=
  signedByMemberOrSecretary ∧ (superiorCourtService ∨ registeredMailNotification)

/-- C-35 s. 89. Alternate notification on sworn return. -/
def commissionMayPrescribeAlternativeNotification (bailiffReturnShowsFraudulentEvasion : Prop) : Prop :=
  bailiffReturnShowsFraudulentEvasion

/-- C-35 s. 91. Inspection authorization. -/
def commissionMunicipalPropertyInspectionAllowed
    (commissionMemberOrDelegateOrCommission reasonableTime municipalPropertyOrControl : Prop) : Prop
      :=
  commissionMemberOrDelegateOrCommission ∧ reasonableTime ∧ municipalPropertyOrControl

/-- C-35 s. 92. Alternative delay conditions. -/
def commissionOrderMaySpecifyDelayedEffect
    (futureTime specifiedContingency satisfactoryConditions : Prop) : Prop :=
  futureTime ∨ specifiedContingency ∨ satisfactoryConditions

/-- C-35 s. 93. Discretion to extend ordered deadline.. -/
def commissionOrderDeadlineExtensionAvailable (orderRequiresActWithinSpecifiedTime : Prop) : Prop :=
  orderRequiresActWithinSpecifiedTime

/-- C-35 s. 94. Notice routes for affected staff. -/
def commissionOrderInternalNoticeComplies
    (dutiesAffected copyDelivered workplaceCopyPosted : Prop) : Prop :=
  dutiesAffected → copyDelivered ∨ workplaceCopyPosted

/-- C-35 s. 95. Requested report duty.. -/
def commissionMinisterialReportRequired (ministerRequestedReport : Prop) : Prop :=
  ministerRequestedReport

/-- C-35 s. 96. Historical statutory application cutoff for Montréal. -/
def montrealApplicationFromMay1934 (year month : Nat) : Prop :=
  1934 < year ∨ (year = 1934 ∧ 5 ≤ month)

/-- C-35 s. 97. Authority and scope of municipal disapplication of I-14 section 367.. -/
def commissionMayDisapplyEducationAct367
    (decisionDisappliesOnlySection367 conditionsFixedByCommission : Prop) : Prop :=
  decisionDisappliesOnlySection367 ∧ conditionsFixedByCommission

/-- C-35 s. 98. Loan authority and purpose. -/
def commissionDevelopmentBoardBorrowingAuthorized
    (governmentAuthorized borrowingToLendToMunicipalities : Prop) : Prop :=
  governmentAuthorized ∧ borrowingToLendToMunicipalities

/-- C-35 s. 100. Substitution while council cannot sit. -/
def commissionMayActInPlaceOfMunicipalCouncil
    (councilCannotValidlySit byResolution deemedNecessaryForMunicipalAdministration : Prop) : Prop
      :=
  councilCannotValidlySit ∧ byResolution ∧ deemedNecessaryForMunicipalAdministration

/-- C-35 s. 100.1. Annual ministerial activity report timing and scope. -/
def commissionAnnualActivitiesReportTimely
    (bySeptember30 sentToMunicipalAffairsMinister coversFiscalYearEndingPrecedingMarch31 : Prop) :
      Prop :=
  bySeptember30 ∧ sentToMunicipalAffairsMinister ∧ coversFiscalYearEndingPrecedingMarch31

/-- C-35 s. 77. The statutory percentage for each full or partial elapsed year. -/
def taxSaleRedemptionInterestPercent (wholeYears : Nat) (partialYear : Bool) : Nat :=
  10 * (wholeYears + if partialYear then 1 else 0)

/-- C-35 s. 79. Annual interest on third-party reimbursement. -/
def thirdPartyTaxSaleRedemptionReimbursementRatePercent : Nat := 8

/-- C-35 s. 80. Annual interest on the purchaser's necessary work claim. -/
def taxSaleRepairClaimRatePercent : Nat := 5

/-- C-35 s. 86.9. Audit-related judicial review and injunction bar. -/
def commissionAuditJudicialRecourseBarApplies
    (coveredActorInOfficialAuditFunctions judicialReviewOrInjunction jurisdictionQuestion :
      Prop) : Prop :=
  coveredActorInOfficialAuditFunctions ∧ judicialReviewOrInjunction ∧ ¬ jurisdictionQuestion

/-- C-35 s. 100. Substitution for mayoral functions in the statutory circumstances. -/
def commissionMayPerformMayoralFunctions
    (councilCannotValidlySit bothMayoralOfficesVacant bothIncumbentsCannotAct
      commissionOrDesignatedActor : Prop) : Prop :=
  councilCannotValidlySit ∧ (bothMayoralOfficesVacant ∨ bothIncumbentsCannotAct) ∧
    commissionOrDesignatedActor

end QuebecLaw.MunicipalCommission.Provisions101To147
