namespace QuebecLaw.Insurers.SupervisoryPowersAndRestrictions

/-- A-32.1, s. 462. Written recipient-specific instructions following notice and opportunity to comment. -/
def instructionProcessComplies (eligibleRecipient written specific advanceNotice observationOpportunity : Prop) : Prop :=
  eligibleRecipient ∧ written ∧ specific ∧ advanceNotice ∧ observationOpportunity

/-- A-32.1, s. 463. Guideline addressees, characteristics and publication sequence. -/
def guidelineProcessComplies (eligibleAddressees general impersonal sentToMinisterBeforePublication publishedInBulletin : Prop) : Prop :=
  eligibleAddressees ∧ general ∧ impersonal ∧ sentToMinisterBeforePublication ∧ publishedInBulletin

/-- A-32.1, s. 464. Distinguishes guidelines from instructions among those two instruments. -/
def guidanceContentWithinScope (isGuideline describesComplianceMeasures describesIncumbentObligations : Prop) : Prop :=
  (isGuideline ∧ describesComplianceMeasures) ∨ (¬ isGuideline ∧ describesIncumbentObligations)

/-- A-32.1, s. 465. Authority’s non-performance opinion and prior notice prerequisite. -/
def ordinaryOrderGroundsMet (eligibleAddressee authorityFindsFailure properNotice : Prop) : Prop :=
  eligibleAddressee ∧ authorityFindsFailure ∧ properNotice

/-- A-32.1, s. 466. Service and any specified later effective date. -/
def orderEffective (servedOnAffectedParties specifiedLaterDateReached : Prop) : Prop :=
  servedOnAffectedParties ∧ specifiedLaterDateReached

/-- A-32.1, s. 467. Authority’s opinion supporting a provisional order without prior notice. -/
def provisionalOrderGroundsMet (delayMayBeDetrimental : Prop) : Prop :=
  delayMayBeDetrimental

/-- A-32.1, s. 468. Power to amend or revoke orders issued by the Authority under the Act. -/
def mayChangeOwnOrder (issuedByAuthorityUnderAct : Prop) : Prop :=
  issuedByAuthorityUnderAct

/-- A-32.1, s. 469. Grounds for asking the Tribunal to issue an asset preservation order. -/
def assetOrderRequestGrounds (investigationPurpose orInvestigationUnderway learnedOfActualOrIntendedContravention : Prop) : Prop :=
  investigationPurpose ∨ orInvestigationUnderway ∨ learnedOfActualOrIntendedContravention

/-- A-32.1, s. 470. Renewal notice threshold and two alternative grounds. -/
def renewalGroundsMet (noticeAtLeastFifteenDays requestedHearing establishedInitialReasonsCeased : Prop) : Prop :=
  noticeAtLeastFifteenDays ∧ (¬ requestedHearing ∨ ¬ establishedInitialReasonsCeased)

/-- A-32.1, s. 471. Immediate notification where an order names a person or group that allowed another person to use a safety deposit box. -/
def safetyDepositNotificationRequired (namedInAssetOrder thirdPartyGivenAccess : Prop) : Prop :=
  namedInAssetOrder ∧ thirdPartyGivenAccess

/-- A-32.1, s. 472. Restriction to specified branches or agencies of named financial insurers. -/
def orderCoversBranch (namesFinancialInstitution specifiesBranch : Prop) : Prop :=
  namesFinancialInstitution ∧ specifiesBranch

/-- A-32.1, s. 473. Directly affected party’s clarification route. -/
def assetOrderClarificationAvailable (directlyAffected doubtfulApplicationToParticularProperty : Prop) : Prop :=
  directlyAffected ∧ doubtfulApplicationToParticularProperty

/-- A-32.1, s. 474. Publication in an applicable rights register or eligible foreign register. -/
def assetOrderPublicationAllowed (sameRegisterAllowsUnderlyingRights outsideQuebecRegisterAllowsOrder : Prop) : Prop :=
  sameRegisterAllowsUnderlyingRights ∨ outsideQuebecRegisterAllowsOrder

/-- A-32.1, s. 475. Tribunal’s power to order repayment under prescribed tariffs. -/
def investigationCostsRecoverable (namedInOrder noncomplianceEstablishedByInspectionOrInvestigation tariffApplies : Prop) : Prop :=
  namedInOrder ∧ noncomplianceEstablishedByInspectionOrInvestigation ∧ tariffApplies

/-- A-32.1, s. 476. Civil Code and statutory sanction routes to disqualification. -/
def disqualificationGrounds (civilCode329 appliesActSanction : Prop) : Prop :=
  civilCode329 ∨ appliesActSanction

/-- A-32.1, s. 477. Authority’s injunction application in Superior Court. -/
def injunctionApplicationWithinScope (superiorCourt concernsCarryingOutAct : Prop) : Prop :=
  superiorCourt ∧ concernsCarryingOutAct

/-- A-32.1, s. 478. Authority’s initiative to intervene without notice under the Insurers Act or applicable corporate law. -/
def authorityMayIntervene (proceedingConcernsThisAct applicableBusinessCorporationsAct : Prop) : Prop :=
  proceedingConcernsThisAct ∨ applicableBusinessCorporationsAct

/-- A-32.1, s. 479. Cancellation or suspension application based on insurance contract holder interest prevailing over legal security. -/
def contractReliefApplicationGrounds (contractContravenesAct servesInsuranceContractHolders interestPrevails timelyApplication : Prop) : Prop :=
  contractContravenesAct ∧ servesInsuranceContractHolders ∧ interestPrevails ∧ timelyApplication

/-- A-32.1, s. 480. Authority’s power to demand useful material from an insurer or applicant. -/
def informationDemandAvailable (authorizedInsurerOrApplicant usefulInAssessingCoveredApplication : Prop) : Prop :=
  authorizedInsurerOrApplicant ∧ usefulInAssessingCoveredApplication

/-- A-32.1, s. 481. Per-insurer charge as minimum plus allocated costs. -/
def administrationContribution (minimum proportionalCosts : Nat) : Nat :=
  minimum + proportionalCosts

/-- A-32.1, s. 482. Direct-premium income less applicable distributions or refunds for the two classes. -/
def netDirectPremiumIncome (gross rebatesOrReturns : Nat) : Nat :=
  gross - rebatesOrReturns

/-- A-32.1, s. 485. Three classes of regulation-making standards. -/
def authorityRuleWithinPracticeScope (insurerCommercialPractice insurerManagementPractice federationManagementPractice : Prop) : Prop :=
  insurerCommercialPractice ∨ insurerManagementPractice ∨ federationManagementPractice

/-- A-32.1, s. 486. Draft notice, waiting period and two ministerial routes. -/
def regulationApprovalStageAvailable (draftPublishedWithNotice daysElapsedAtLeastThirty authorityMadeAndMinisterApproves authorityDefaultAndMinisterMakes : Prop) : Prop :=
  draftPublishedWithNotice ∧ daysElapsedAtLeastThirty ∧ (authorityMadeAndMinisterApproves ∨ authorityDefaultAndMinisterMakes)

/-- A-32.1, s. 487. Government prescribing fees for regulated formalities. -/
def formalityFeePrescribed (formalityPrescribedByAuthorityOrMinister feePrescribedByGovernment : Prop) : Prop :=
  formalityPrescribedByAuthorityOrMinister ∧ feePrescribedByGovernment

/-- A-32.1, s. 488. Holding-out restriction and authorized insurer’s suretyship exception. -/
def insuranceHoldingOutProhibited (holdsOutAsInsurance unrelatedContractMatterOrPrestation authorizedInsurerUnderwritingSuretyship : Prop) : Prop :=
  holdsOutAsInsurance ∧ unrelatedContractMatterOrPrestation ∧ ¬ authorizedInsurerUnderwritingSuretyship

/-- A-32.1, s. 489. Prohibition on holding out or use of a reserved name subject to exceptions. -/
def insurerIdentityRestrictionApplies (holdsOutAsInsurer usesProtectedName eligibleForException : Prop) : Prop :=
  (holdsOutAsInsurer ∨ usesProtectedName) ∧ ¬ eligibleForException

/-- A-32.1, s. 490. Disclosure obligation on communications about an uninsured employee benefit plan. -/
def benefitCommunicationRequiresNotice (coveredCommunicator uninsuredPlan coveredAudience : Prop) : Prop :=
  coveredCommunicator ∧ uninsuredPlan ∧ coveredAudience

end QuebecLaw.Insurers.SupervisoryPowersAndRestrictions
