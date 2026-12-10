namespace QuebecLaw.FinancialDistribution.EnforcementRecoveryAndRegistration

/-- Section 115.2, second paragraph. Both archives mark this rule as deferred,
    so application requires verified commencement for the relevant version. -/
def FirmRegistrationCancellationAvailable
    (commencementVerified breach74Or82 repeatBreach81Or83Or103Point1Or103Point7 : Prop) : Prop :=
  commencementVerified ∧ (breach74Or82 ∨ repeatBreach81Or83Or103Point1Or103Point7)

/-- Section 115.2. First-paragraph suspension, restrictions or conditions and sanction trigger. -/
def FirmRegistrationInterventionAvailable
    (listedBreach alteredDeclaredAuthorizedActivities requiredDocumentNotFiled : Prop) : Prop :=
  listedBreach ∨ alteredDeclaredAuthorizedActivities ∨ requiredDocumentNotFiled

/-- Section 115.2.1. Solidary liability on payment default, with diligence defence. -/
def PenaltyOfficersSolidarilyLiable
    (responsiblePartyPaymentDefault directorOrOfficer dueCareAndDiligenceEstablished : Prop) : Prop :=
  responsiblePartyPaymentDefault ∧ directorOrOfficer ∧ ¬ dueCareAndDiligenceEstablished

/-- Section 115.2.2. Legal hypothec over debtor’s movable and immovable property. -/
def PenaltySecuredByLegalHypothec
    (monetaryAdministrativePenaltyOwing propertyBelongsToDebtor : Prop) : Prop :=
  monetaryAdministrativePenaltyOwing ∧ propertyBelongsToDebtor

/-- Section 115.2.3. Debtor and Authority may agree to payment of penalty. -/
def PenaltyPaymentAgreementAvailable
    (penaltyOwing debtorAndAuthorityAgree : Prop) : Prop :=
  penaltyOwing ∧ debtorAndAuthorityAgree

/-- Section 115.2.4. Unpaid penalty or breached agreement and expired periods or early issuance finding. -/
def RecoveryCertificateMayIssue
    (penaltyUnpaid paymentAgreementBreached ordinaryApplicablePeriodExpired authorityOfOpinionDebtorAttemptsEvasion : Prop) : Prop :=
  (penaltyUnpaid ∨ paymentAgreementBreached) ∧ (ordinaryApplicablePeriodExpired ∨ authorityOfOpinionDebtorAttemptsEvasion)

/-- Section 115.2.5. Refund withholding after certificate under tax legislation. -/
def RevenueRefundWithholdingAvailable
    (certificateIssued refundOwingToDebtor taxAdministrationAct31RequirementsMet : Prop) : Prop :=
  certificateIssued ∧ refundOwingToDebtor ∧ taxAdministrationAct31RequirementsMet

/-- Section 115.2.6. Filing both items makes decision enforceable as final non-appealable judgment. -/
def PenaltyDecisionEnforceableAsFinalJudgment
    (certificateFiledWithCompetentCourt finalDecisionCopySpecifiesDebtAndFiled : Prop) : Prop :=
  certificateFiledWithCompetentCourt ∧ finalDecisionCopySpecifiesDebtAndFiled

/-- Section 115.2.7. Recovery charge triggered by regulation. -/
def PenaltyRecoveryChargeRequired
    (caseAndConditionsPrescribedByMinisterialRegulation : Prop) : Prop :=
  caseAndConditionsPrescribedByMinisterialRegulation

/-- Section 115.3. Authority may request an enumerated investigation restraint order. -/
def InvestigationOrderRequestAvailable
    (forOrDuringInvestigation requestedOrderWithinEnumeratedClasses : Prop) : Prop :=
  forOrDuringInvestigation ∧ requestedOrderWithinEnumeratedClasses

/-- Section 115.4. Immediate Authority notification when covered box made available. -/
def SafeDepositBoxNoticeRequired
    (namedInOrderUnder115Point3Paragraph3 providedOrAllowedBoxUse : Prop) : Prop :=
  namedInOrderUnder115Point3Paragraph3 ∧ providedOrAllowedBoxUse

/-- Section 115.5. Only specified branches or agencies of named institution covered. -/
def BankBranchWithinOrderScope
    (bankOrFinancialInstitutionNamed agencyOrBranchSpecified : Prop) : Prop :=
  bankOrFinancialInstitutionNamed ∧ agencyOrBranchSpecified

/-- Section 115.6. Order extends to later-received property. -/
def AfterReceivedPropertyWithinOrderScope
    (section115Point3OrderEffective propertyReceivedAfterEffect : Prop) : Prop :=
  section115Point3OrderEffective ∧ propertyReceivedAfterEffect

/-- Section 115.7. Directly affected person may seek clarification of doubtful application. -/
def ClarificationApplicationAvailable
    (directlyAffected doubtAsToApplicationToProperty : Prop) : Prop :=
  directlyAffected ∧ doubtAsToApplicationToProperty

/-- Section 115.8. Publication outside Québec conditional on law governing register. -/
def OutsideQuebecPublicationAvailable
    (orderUnder115Point3 outsideRegisterLawPermitsPublication : Prop) : Prop :=
  orderUnder115Point3 ∧ outsideRegisterLawPermitsPublication

/-- Section 115.9. Failure to comply gates requests for enumerated Tribunal remedies. -/
def RemedialOrderRequestAvailable
    (breachOfActObligation enumeratedRemedialOrder : Prop) : Prop :=
  breachOfActObligation ∧ enumeratedRemedialOrder

/-- Section 115.9.1. Tribunal orders Authority to submit distribution and administration terms where losses proven. -/
def DisgorgementTermsMustBeSubmitted
    (paragraphSevenOrderIssued proofShowsLossFromNoncompliance : Prop) : Prop :=
  paragraphSevenOrderIssued ∧ proofShowsLossFromNoncompliance

/-- Section 115.9.2. Thirty-day lead time for bulletin publication. -/
def DisgorgementTermsPublicationTimely
    (publishedInAuthorityBulletin : Prop) (daysBeforeSubmission : Nat) : Prop :=
  publishedInAuthorityBulletin ∧ 30 ≤ daysBeforeSubmission

/-- Section 115.9.3. Approved distribution and interim simple administration branches. -/
def DisgorgedAmountsAdministrationSatisfied
    (termsApproved administrationAndDistributionFollowTerms simpleAdministrationRulesFollowed : Prop) : Prop :=
  (termsApproved → administrationAndDistributionFollowTerms) ∧ (¬ termsApproved → simpleAdministrationRulesFollowed)

/-- Section 115.9.4. Minister of Finance receives funds where terms not ordered or residual balance after distribution. -/
def DisgorgementRemittanceToFinanceRequired
    (disgorgementOrder termsNotOrdered remainingBalanceAtDistributionEnd : Prop) : Prop :=
  (disgorgementOrder ∧ termsNotOrdered) ∨ remainingBalanceAtDistributionEnd

/-- Section 115.10. Additional costs against party named in order subject to tariff. -/
def InvestigationCostsMayBeOrdered
    (measureImposedByOrder costsOfInspectionOrInvestigationEstablishingNonCompliance tariffSatisfied : Prop) : Prop :=
  measureImposedByOrder ∧ costsOfInspectionOrInvestigationEstablishingNonCompliance ∧ tariffSatisfied

/-- Section 125.1. Discretionary reclassification after inspection and missed cure period. -/
def BrokerageFirmMayBeRegisteredAsAgency
    (registeredDamageInsuranceBrokerage inspected authorityConsidersProofInsufficient noCureWithinGrantedTime : Prop) : Prop :=
  registeredDamageInsuranceBrokerage ∧ inspected ∧ authorityConsidersProofInsufficient ∧ noCureWithinGrantedTime

/-- Section 125.2. Thirty-day contest before Financial Markets Administrative Tribunal. -/
def BrokerageReclassificationContestTimely
    (decisionUnder125Point1 : Prop) (daysAfterNotification : Nat) : Prop :=
  decisionUnder125Point1 ∧ daysAfterNotification ≤ 30

/-- Section 126. Sector-specific exit requires revocation application. -/
def SectorExitRevocationApplicationRequired
    (firmIntendsToTerminateSectorActivities : Prop) : Prop :=
  firmIntendsToTerminateSectorActivities

/-- Section 127. Advance-noticed transfer to eligible registrant or authorized alternative. -/
def SectorRecordsDispositionSatisfied
    (registrationCancelledOrRevoked recordsTransferredToSectorRegistrant advanceWrittenNoticeToAuthority alternativeDispositionAuthorized : Prop) : Prop :=
  registrationCancelledOrRevoked → (recordsTransferredToSectorRegistrant ∧ advanceWrittenNoticeToAuthority) ∨ alternativeDispositionAuthorized

/-- Section 128. Sector-based registration for genuinely independent representative. -/
def IndependentRepresentativeRegistrationRequired
    (representative notActingForFirm notPartnerOrEmployeeOfIndependentPartnership authorizedSector : Prop) : Prop :=
  representative ∧ notActingForFirm ∧ notPartnerOrEmployeeOfIndependentPartnership ∧ authorizedSector

end QuebecLaw.FinancialDistribution.EnforcementRecoveryAndRegistration
