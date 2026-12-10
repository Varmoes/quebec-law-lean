namespace QuebecLaw.Insurers.AssociationLiquidationAndInsuranceFunds

/-- A-32.1, s. 351. Summary and final accounts and concurrent dispatch to the Authority. -/
def mutualAccountsDistributionComplies (summaryAndFinalSentToAuthority concurrentWithMemberDispatch : Prop) : Prop :=
  summaryAndFinalSentToAuthority ∧ concurrentWithMemberDispatch

/-- A-32.1, s. 352. Federation guarantee fund, designated mutual company, and Minister fallback. -/
def remainingMutualPropertyRouting (hasFederation hasDesignatedMutual toFederationFund toDesignatedMutual toMinister : Prop) : Prop :=
  (hasFederation ∧ toFederationFund) ∨ (¬ hasFederation ∧ ((hasDesignatedMutual ∧ toDesignatedMutual) ∨ (¬ hasDesignatedMutual ∧ toMinister)))

/-- A-32.1, s. 353. Application of adapted corporate rules to the recipient. -/
def recipientCorporateRulesApply (legalPerson receivesRemainingProperty : Prop) : Prop :=
  legalPerson ∧ receivesRemainingProperty

/-- A-32.1, s. 353.1. Member consent and valid liquidator appointment routes. -/
def associationRevocationApplicationAvailable (membersConsent appointmentByDirectors appointmentByCourtInDefault : Prop) : Prop :=
  membersConsent ∧ (appointmentByDirectors ∨ appointmentByCourtInDefault)

/-- A-32.1, s. 353.2. Final revocation gate for beginning liquidation. -/
def associationMayLiquidate (fullRevocationFinal : Prop) : Prop :=
  fullRevocationFinal

/-- A-32.1, s. 353.3. Notice-triggered stay subject to judicial permission. -/
def associationProceedingStayed (section173NoticePublished proceedingAgainstProperty judicialPermission : Prop) : Prop :=
  section173NoticePublished ∧ proceedingAgainstProperty ∧ ¬ judicialPermission

/-- A-32.1, s. 353.4. Authority supervision and control of liquidation. -/
def associationLiquidationComplies (authoritySupervises authorityControls : Prop) : Prop :=
  authoritySupervises ∧ authorityControls

/-- A-32.1, s. 353.5. Concurrent delivery of the final account to the Authority and parties. -/
def associationFinalAccountSent (sentToAuthority concurrentWithPartyDispatch : Prop) : Prop :=
  sentToAuthority ∧ concurrentWithPartyDispatch

/-- A-32.1, s. 354. Mandatory committee formation and exclusive covered loss handling delegation. -/
def lossHandlingDelegationComplies (committeeEstablished allCoveredLossPowersDelegatedExclusively : Prop) : Prop :=
  committeeEstablished ∧ allCoveredLossPowersDelegatedExclusively

/-- A-32.1, s. 355. Five groups of powers reserved to the board. -/
def boardPowerNondelegable (appointsCommittee approvesInvestmentPolicy determinesCoverageOrPremiums imposesSpecialAssessment appointsAuditorOrActuary : Prop) : Prop :=
  appointsCommittee ∨ approvesInvestmentPolicy ∨ determinesCoverageOrPremiums ∨ imposesSpecialAssessment ∨ appointsAuditorOrActuary

/-- A-32.1, s. 356. Resigning committee members and qualifying resigning directors. -/
def resignationDeclarationRequired (resigns committeeMember noncommitteeDirectorResigningForInsuranceReasons : Prop) : Prop :=
  resigns ∧ (committeeMember ∨ noncommitteeDirectorResigningForInsuranceReasons)

/-- A-32.1, s. 357. Arm’s-length conduct and contract benchmark. -/
def restrictedFundTransactionComplies (atArmsLengthManner contractAtLeastAsAdvantageous : Prop) : Prop :=
  atArmsLengthManner ∧ contractAtLeastAsAdvantageous

/-- A-32.1, s. 358. Four restricted-party classes for section 357. -/
def restrictedPartyOfOrganization (organizationOrInsiders managerOrInsiders qualifyingEconomicTies designated : Prop) : Prop :=
  organizationOrInsiders ∨ managerOrInsiders ∨ qualifyingEconomicTies ∨ designated

/-- A-32.1, s. 359. Power to engage an insurance-fund manager. -/
def dayToDayManagementDelegationAllowed (operationWithinFundDayToDayManagement : Prop) : Prop :=
  operationWithinFundDayToDayManagement

/-- A-32.1, s. 360. Deemed control for purposes of sections 45–49. -/
def deemedControlForManagerRules (isSelfRegulatoryOrganization managerEntrustedWithDayToDayOperations : Prop) : Prop :=
  isSelfRegulatoryOrganization ∧ managerEntrustedWithDayToDayOperations

/-- A-32.1, s. 361. Minimum membership and exactly one director among committee members. -/
def decisionCommitteeCompositionComplies (members directorsAmongMembers : Nat) : Prop :=
  3 ≤ members ∧ directorsAmongMembers = 1

/-- A-32.1, s. 362. Only the director member must be governed by the organization. -/
def governedStatusRequirementMet (boardMember governedByOrganization : Prop) : Prop :=
  ¬ boardMember ∨ governedByOrganization

/-- A-32.1, s. 363. Civil Code and three functional disqualification categories. -/
def committeeCandidateDisqualified (civilCodeDisqualification insuranceOrClaimsRepresentative officerOrDirectorOfPeerDealingInSimilarCapacity managerInsiderOrEmployee : Prop) : Prop :=
  civilCodeDisqualification ∨ insuranceOrClaimsRepresentative ∨ officerOrDirectorOfPeerDealingInSimilarCapacity ∨ managerInsiderOrEmployee

/-- A-32.1, s. 364. Third-party civil defence and damages rule with fault exceptions. -/
def thirdPartyCivilDefenseOwed (thirdPartySues actWithinFunctions grossFault separablePersonalFault : Prop) : Prop :=
  thirdPartySues ∧ actWithinFunctions ∧ ¬ grossFault ∧ ¬ separablePersonalFault

/-- A-32.1, s. 365. Board policy approval and delivery on request. -/
def fundInvestmentPolicyDutyMet (boardApproved requestedByAuthority sentToAuthority : Prop) : Prop :=
  boardApproved ∧ (¬ requestedByAuthority ∨ sentToAuthority)

/-- A-32.1, s. 366. Exclusive use, insurance liability charges and separate accounting. -/
def fundSegregationComplies (usedOnlyForInsurance insuranceLiabilitiesChargedAgainstFund assetsReportedSeparately : Prop) : Prop :=
  usedOnlyForInsurance ∧ insuranceLiabilitiesChargedAgainstFund ∧ assetsReportedSeparately

/-- A-32.1, s. 367. Reciprocal creditor segregation given claim and asset classification. -/
def creditorBarredFromAssets (claimFromInsuranceBusiness assetsInFund : Prop) : Prop :=
  (assetsInFund ∧ ¬ claimFromInsuranceBusiness) ∨ (¬ assetsInFund ∧ claimFromInsuranceBusiness)

/-- A-32.1, s. 368. Asset adequacy for liabilities and capital adequacy for the fund’s purpose. -/
def fundAdequacyComplies (assetsAdequateWhenLiabilitiesDue capitalAdequateForPurpose : Prop) : Prop :=
  assetsAdequateWhenLiabilitiesDue ∧ capitalAdequateForPurpose

/-- A-32.1, s. 369. Charge insurance business costs against the fund. -/
def costChargeableToFund (relatesToInsuranceBusiness : Prop) : Prop :=
  relatesToInsuranceBusiness

/-- A-32.1, s. 370. Annual recipients, required contents, document placement and shared fiscal year end. -/
def annualFundReportComplies (sentToContractHolders containsRequiredInformation includedInAnnualDocument fiscalYearsEndTogether : Prop) : Prop :=
  sentToContractHolders ∧ containsRequiredInformation ∧ includedInAnnualDocument ∧ fiscalYearsEndTogether

/-- A-32.1, s. 371. Full and final revocation prerequisite. -/
def fundLiquidationMayBegin (authorityRevocationFullAndFinal : Prop) : Prop :=
  authorityRevocationFullAndFinal

/-- A-32.1, s. 372. Board resolution and receivership order origins. -/
def fundLiquidationOriginValid (boardResolution coveredReceivershipOrder : Prop) : Prop :=
  boardResolution ∨ coveredReceivershipOrder

/-- A-32.1, s. 373. Appointment by the board or Superior Court according to origin. -/
def fundLiquidatorAppointmentComplies (boardOrigin boardAppointed superiorCourtAppointed : Prop) : Prop :=
  (boardOrigin ∧ boardAppointed) ∨ (¬ boardOrigin ∧ superiorCourtAppointed)

/-- A-32.1, s. 374. Application of sections 347–351 with corporate-law references excluded. -/
def adaptedFundLiquidationRule (sectionNumber : Nat) (businessCorporationsActReference : Prop) : Prop :=
  347 ≤ sectionNumber ∧ sectionNumber ≤ 351 ∧ ¬ businessCorporationsActReference

/-- A-32.1, s. 375. Prior handling of obligations, final account recipients and any residual remittance. -/
def fundFinalAccountAndPropertyComply (obligationsAddressed accountToBoard accountToAuthority hasRemainingProperty remitsRemainingProperty : Prop) : Prop :=
  obligationsAddressed ∧ accountToBoard ∧ accountToAuthority ∧ (¬ hasRemainingProperty ∨ remitsRemainingProperty)

end QuebecLaw.Insurers.AssociationLiquidationAndInsuranceFunds
