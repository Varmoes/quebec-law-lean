namespace QuebecLaw.DepositProtection.ReportingAndEnforcement

/-- I-13.2.2, s. 40.56. Resolution board requests for information from the Authority. -/
def resolutionInformationRequestAllowed (resolutionUnderway informationBoardConsidersDesirable : Prop) : Prop :=
  resolutionUnderway ∧ informationBoardConsidersDesirable

/-- I-13.2.2, s. 40.57. Non-liability of the Authority and Government for cooperative group members’ obligations. -/
def publicBodyNotLiable (obligationOfGroupLegalPerson isAuthorityOrGovernment : Prop) : Prop :=
  obligationOfGroupLegalPerson ∧ isAuthorityOrGovernment

/-- I-13.2.2, s. 41. Periodic detailed return and covered institution classes. -/
def detailedReturnRequired (authorized excludedInstitution prescribedTime : Prop) : Prop :=
  authorized ∧ ¬ excludedInstitution ∧ prescribedTime

/-- I-13.2.2, s. 41.1. Authority-determined returns or statements and filing times. -/
def additionalReturnDue (authorized determinedReturn determinedTime : Prop) : Prop :=
  authorized ∧ determinedReturn ∧ determinedTime

/-- I-13.2.2, s. 41.2. Additional information or explanation for a relevant filing. -/
def supplementaryInformationDue (authorityRequired concernsCoveredFiling withinAuthorityDeadline : Prop) : Prop :=
  authorityRequired ∧ concernsCoveredFiling ∧ withinAuthorityDeadline

/-- I-13.2.2, s. 41.2.1. Semiannual notifications of acquired control. -/
def controlChangeNotificationDue (qualifyingAcquisition inRelevantSixMonthPeriod onReportingDate : Prop) : Prop :=
  qualifyingAcquisition ∧ inRelevantSixMonthPeriod ∧ onReportingDate

/-- I-13.2.2, s. 41.3. Audit power where the Authority considers payment under its guarantee unavoidable. -/
def auditAuthorized (authorizedInstitution guaranteePerformanceSeemsUnavoidable : Prop) : Prop :=
  authorizedInstitution ∧ guaranteePerformanceSeemsUnavoidable

/-- I-13.2.2, s. 42.1. Written recipient-specific instructions following notice and opportunity to comment. -/
def instructionProcessComplies (eligibleRecipient written specific advanceNotice observationOpportunity : Prop) : Prop :=
  eligibleRecipient ∧ written ∧ specific ∧ advanceNotice ∧ observationOpportunity

/-- I-13.2.2, s. 42.2. Guideline addressees, characteristics and publication sequence. -/
def guidelineProcessComplies (eligibleAddressees general impersonal sentToMinisterBeforePublication publishedInBulletin : Prop) : Prop :=
  eligibleAddressees ∧ general ∧ impersonal ∧ sentToMinisterBeforePublication ∧ publishedInBulletin

/-- I-13.2.2, s. 42.3. Distinguishes guidelines from instructions among those two instruments. -/
def guidanceContentWithinScope (isGuideline describesComplianceMeasures describesIncumbentObligations : Prop) : Prop :=
  (isGuideline ∧ describesComplianceMeasures) ∨ (¬ isGuideline ∧ describesIncumbentObligations)

/-- I-13.2.2, s. 42.4. Authority’s non-performance opinion and prior notice prerequisite. -/
def ordinaryOrderGroundsMet (eligibleAddressee authorityFindsFailure properNotice : Prop) : Prop :=
  eligibleAddressee ∧ authorityFindsFailure ∧ properNotice

/-- I-13.2.2, s. 42.5. Service and any specified later effective date. -/
def orderEffective (servedOnAffectedParties specifiedLaterDateReached : Prop) : Prop :=
  servedOnAffectedParties ∧ specifiedLaterDateReached

/-- I-13.2.2, s. 42.6. Authority’s opinion supporting a provisional order without prior notice. -/
def provisionalOrderGroundsMet (delayMayBeDetrimental : Prop) : Prop :=
  delayMayBeDetrimental

/-- I-13.2.2, s. 42.7. Power to amend or revoke orders issued by the Authority under the Act. -/
def mayChangeOwnOrder (issuedByAuthorityUnderAct : Prop) : Prop :=
  issuedByAuthorityUnderAct

/-- I-13.2.2, s. 42.8. Grounds for asking the Tribunal to issue an asset preservation order. -/
def assetOrderRequestGrounds (investigationPurpose orInvestigationUnderway learnedOfActualOrIntendedContravention : Prop) : Prop :=
  investigationPurpose ∨ orInvestigationUnderway ∨ learnedOfActualOrIntendedContravention

/-- I-13.2.2, s. 42.9. Renewal notice threshold and two alternative grounds. -/
def renewalGroundsMet (noticeAtLeastFifteenDays requestedHearing establishedInitialReasonsCeased : Prop) : Prop :=
  noticeAtLeastFifteenDays ∧ (¬ requestedHearing ∨ ¬ establishedInitialReasonsCeased)

/-- I-13.2.2, s. 42.10. Immediate notification where an order names a person or group that allowed another person to use a safety deposit box. -/
def safetyDepositNotificationRequired (namedInAssetOrder thirdPartyGivenAccess : Prop) : Prop :=
  namedInAssetOrder ∧ thirdPartyGivenAccess

/-- I-13.2.2, s. 42.11. Exception for deposits with clearinghouses or transfer agents, unless expressly covered. -/
def assetOrderAppliesToDepositedFunds (clearinghouseOrTransferAgent explicitCoverage : Prop) : Prop :=
  ¬ clearinghouseOrTransferAgent ∨ explicitCoverage

/-- I-13.2.2, s. 42.12. Coverage of later receipts within an order’s scope. -/
def orderReachesLaterReceipts (inScope receivedAfterEffectiveDate : Prop) : Prop :=
  inScope ∧ receivedAfterEffectiveDate

/-- I-13.2.2, s. 42.13. Restriction to specified branches or agencies of named financial institutions. -/
def orderCoversBranch (namesFinancialInstitution specifiesBranch : Prop) : Prop :=
  namesFinancialInstitution ∧ specifiesBranch

/-- I-13.2.2, s. 42.14. Directly affected party’s clarification route. -/
def assetOrderClarificationAvailable (directlyAffected doubtfulApplicationToParticularProperty : Prop) : Prop :=
  directlyAffected ∧ doubtfulApplicationToParticularProperty

/-- I-13.2.2, s. 42.15. Publication in an applicable rights register or eligible foreign register. -/
def assetOrderPublicationAllowed (sameRegisterAllowsUnderlyingRights outsideQuebecRegisterAllowsOrder : Prop) : Prop :=
  sameRegisterAllowsUnderlyingRights ∨ outsideQuebecRegisterAllowsOrder

/-- I-13.2.2, s. 42.16. Tribunal’s power to order repayment under prescribed tariffs. -/
def investigationCostsRecoverable (namedInOrder noncomplianceEstablishedByInspectionOrInvestigation tariffApplies : Prop) : Prop :=
  namedInOrder ∧ noncomplianceEstablishedByInspectionOrInvestigation ∧ tariffApplies

/-- I-13.2.2, s. 42.17. Civil Code and statutory sanction routes to disqualification. -/
def disqualificationGrounds (civilCode329 appliesActSanction : Prop) : Prop :=
  civilCode329 ∨ appliesActSanction

/-- I-13.2.2, s. 42.18. Authority’s injunction application in Superior Court. -/
def injunctionApplicationWithinScope (superiorCourt concernsCarryingOutAct : Prop) : Prop :=
  superiorCourt ∧ concernsCarryingOutAct

/-- I-13.2.2, s. 42.19. Authority’s initiative to intervene without notice on three statutory bases. -/
def authorityMayIntervene (proceedingConcernsThisAct applicableBusinessCorporationsAct applicableQuebecConstitutingActAdministeredByAuthority : Prop) : Prop :=
  proceedingConcernsThisAct ∨ applicableBusinessCorporationsAct ∨ applicableQuebecConstitutingActAdministeredByAuthority

/-- I-13.2.2, s. 42.20. Cancellation or suspension application based on depositor interest prevailing over legal security. -/
def contractReliefApplicationGrounds (contractContravenesAct servesDepositors interestPrevails timelyApplication : Prop) : Prop :=
  contractContravenesAct ∧ servesDepositors ∧ interestPrevails ∧ timelyApplication

/-- I-13.2.2, s. 43. Selected policy-related heads of the Authority’s regulation-making power. -/
def policyRegulationWithinEnumeratedScope (addressesIssueConditions addressesApplicationOrPolicyForm addressesPolicyTermOrTermination : Prop) : Prop :=
  addressesIssueConditions ∨ addressesApplicationOrPolicyForm ∨ addressesPolicyTermOrTermination

end QuebecLaw.DepositProtection.ReportingAndEnforcement
