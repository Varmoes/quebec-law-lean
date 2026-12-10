namespace QuebecLaw.Cooperatives.AmalgamationInspectionAndWindingUp

/-- C-67.2, s. 175. Five provisions adapt to amalgamation under the division. -/
def businessAmalgamationAdaptedRule (sectionNumber : String) : Prop :=
  sectionNumber = "154" ∨ sectionNumber = "154.1" ∨ sectionNumber = "161" ∨ sectionNumber = "162" ∨ sectionNumber = "162.1"

/-- C-67.2, s. 176. Continuation and succession triggered on the date in the articles. -/
def businessAmalgamationContinuationBegins (articlesEffectiveDateReached : Prop) : Prop :=
  articlesEffectiveDateReached

/-- C-67.2, s. 176.1. Amalgamation of a cooperative and a Part III legal person. -/
def nonprofitAmalgamationEligible (cooperative partThreeCompaniesActEntity similarOrRelatedObjects : Prop) : Prop :=
  cooperative ∧ partThreeCompaniesActEntity ∧ similarOrRelatedObjects

/-- C-67.2, s. 176.2. Agreement must provide for membership subscription and payment. -/
def nonprofitAmalgamationAgreementComplies (section155RequirementsAsAdapted providesForShareSubscription providesForSharePayment : Prop) : Prop :=
  section155RequirementsAsAdapted ∧ providesForShareSubscription ∧ providesForSharePayment

/-- C-67.2, s. 177. Minister’s own-motion and three application-based appointment routes. -/
def affairsInspectorMayBeAppointed (ownMotion requestedByMembers requestedByCouncil requestedByMemberFederationBoard : Prop) : Prop :=
  ownMotion ∨ requestedByMembers ∨ requestedByCouncil ∨ requestedByMemberFederationBoard

/-- C-67.2, s. 178. Commissioner powers apply except punishment for contempt. -/
def inspectorCommissionerPowerExtends (appointedForInspection inquiryCommissionerPower punishesContempt : Prop) : Prop :=
  appointedForInspection ∧ inquiryCommissionerPower ∧ ¬ punishesContempt

/-- C-67.2, s. 179. Applicant receives information the Minister considers relevant. -/
def inspectionApplicantInformationDue (inspectionRequested relevantInMinistersOpinion : Prop) : Prop :=
  inspectionRequested ∧ relevantInMinistersOpinion

/-- C-67.2, s. 180. Trigger for Minister’s application after disregarded recommendations. -/
def ministerMaySeekComplianceOrder (inspectionReport issuedRecommendations cooperativeDisregardsRecommendations : Prop) : Prop :=
  inspectionReport ∧ issuedRecommendations ∧ cooperativeDisregardsRecommendations

/-- C-67.2, s. 180.1. Core winding-up activities and recipients of account. -/
def windingUpScopeComplies (assetsDetermined claimsRecovered obligationsAddressed expensesPaid shareholdersPaid membersAndMinisterAccountedTo : Prop) : Prop :=
  assetsDetermined ∧ claimsRecovered ∧ obligationsAddressed ∧ expensesPaid ∧ shareholdersPaid ∧ membersAndMinisterAccountedTo

/-- C-67.2, s. 181. Three-fourths resolution at a specially called meeting. -/
def windingUpApprovalSufficient (votesFor votesCast : Nat) (specialMeetingForPurpose : Prop) : Prop :=
  specialMeetingForPurpose ∧ 0 < votesCast ∧ votesFor ≤ votesCast ∧ 3 * votesCast ≤ 4 * votesFor

/-- C-67.2, s. 181.0.1. Civil capacity or statutory authority to administer another’s property. -/
def liquidatorEligible (fullyCapableNaturalPerson authorizedLegalPerson : Prop) : Prop :=
  fullyCapableNaturalPerson ∨ authorizedLegalPerson

/-- C-67.2, s. 181.0.2. Forfeiture for security default absent member relief. -/
def liquidatorForfeitsAfterSecurityDefault (securityRequiredByAppointmentResolution defaulted authorityOfMembersRelieved : Prop) : Prop :=
  securityRequiredByAppointmentResolution ∧ defaulted ∧ ¬ authorityOfMembersRelieved

/-- C-67.2, s. 181.0.3. At least two of three liquidators may exercise powers. -/
def threeLiquidatorsMayAct (liquidatorsSupporting : Nat) : Prop :=
  2 ≤ liquidatorsSupporting ∧ liquidatorsSupporting ≤ 3

/-- C-67.2, s. 181.1. Notice and two steps to deposit the resolution notice. -/
def windingUpResolutionNoticeSent (sentToMinister ministerCopyToRegistrar registrarDeposited : Prop) : Prop :=
  sentToMinister ∧ ministerCopyToRegistrar ∧ registrarDeposited

/-- C-67.2, s. 183. Appointment-triggered stay and judicial exception. -/
def cooperativeProceedingStayed (liquidatorAppointed actionAgainstProperty judicialPermission : Prop) : Prop :=
  liquidatorAppointed ∧ actionAgainstProperty ∧ ¬ judicialPermission

/-- C-67.2, s. 183.1. Two caller classes for a special liquidator removal meeting. -/
def liquidatorRemovalMeetingMayBeCalled (calledByTwoMembers calledByFederationBoard : Prop) : Prop :=
  calledByTwoMembers ∨ calledByFederationBoard

/-- C-67.2, s. 183.2. Authorized callers at a liquidator vacancy. -/
def vacancyMeetingMayBeCalled (officeVacant calledByMember calledByContinuingLiquidator : Prop) : Prop :=
  officeVacant ∧ (calledByMember ∨ calledByContinuingLiquidator)

/-- C-67.2, s. 183.3. Superior Court fallback after fifteen days. -/
def judicialLiquidatorAppointmentApplicationAvailable (vacancyRemainedUnfilledFifteenDays memberOrOtherInterestedPerson correctSuperiorCourtDistrict : Prop) : Prop :=
  vacancyRemainedUnfilledFifteenDays ∧ memberOrOtherInterestedPerson ∧ correctSuperiorCourtDistrict

/-- C-67.2, s. 183.4. Seisin of property while winding up. -/
def liquidatorHasSeisin (appointed windingUpUnderway : Prop) : Prop :=
  appointed ∧ windingUpUnderway

/-- C-67.2, s. 183.5. First-year and subsequent annual account duty to members. -/
def summaryWindingUpAccountRequired (windingUpContinuesBeyondOneYear : Prop) : Prop :=
  windingUpContinuesBeyondOneYear

/-- C-67.2, s. 183.6. Share amounts outstanding are recoverable by the liquidator. -/
def claimRecoveryCoversUnpaidShares (amountOutstandingOnShare : Prop) : Prop :=
  amountOutstandingOnShare

/-- C-67.2, s. 183.7. Post-knowledge creditor costs excluded from proceeds distribution. -/
def creditorCostsExcluded (incurredAfterKnowledgeOfWindingUp : Prop) : Prop :=
  incurredAfterKnowledgeOfWindingUp

/-- C-67.2, s. 183.8. Reserve distribution gate and eligible recipients in five preceding fiscal years. -/
def futureRebateReserveRecipientEligible (coveredByLaw remainingBalance memberOrAuxiliaryInPriorFiveFiscalYears : Prop) : Prop :=
  coveredByLaw ∧ remainingBalance ∧ memberOrAuxiliaryInPriorFiveFiscalYears

/-- C-67.2, s. 183.9. Covered cooperative, by-law, balance and five-year recipient gate. -/
def enhancementReserveRecipientEligible (coveredCooperative coveredByLaw remainingBalance memberOrAuxiliaryInPriorFiveFiscalYears : Prop) : Prop :=
  coveredCooperative ∧ coveredByLaw ∧ remainingBalance ∧ memberOrAuxiliaryInPriorFiveFiscalYears

/-- C-67.2, s. 183.10. Ordinary devolution procedure after higher-priority payments and remittances. -/
def ordinaryResidualDevolutionComplies (paymentsAndRemittancesComplete majorityResolution eligibleRecipient : Prop) : Prop :=
  paymentsAndRemittancesComplete ∧ majorityResolution ∧ eligibleRecipient

/-- C-67.2, s. 183.11. Mandatory default destination where members make no decision. -/
def residualBalanceDefaultsToCouncil (noMemberDecisionOnResidualAssets : Prop) : Prop :=
  noMemberDecisionOnResidualAssets

/-- C-67.2, s. 184. Requested report and records within time and for period set by Minister. -/
def ministerWindingUpInformationDutyMet (requestedByMinister sentWithinSpecifiedTime coversSpecifiedPeriod : Prop) : Prop :=
  requestedByMinister ∧ sentWithinSpecifiedTime ∧ coversSpecifiedPeriod

/-- C-67.2, s. 185. Final account, required contents and majority approval at special meeting. -/
def finalAccountApprovalComplies (windingUpStepsComplete finalAccountWithRequiredContents approvalByMajorityAtSpecialMeeting : Prop) : Prop :=
  windingUpStepsComplete ∧ finalAccountWithRequiredContents ∧ approvalByMajorityAtSpecialMeeting

/-- C-67.2, s. 185.1. Closure report with meeting, approval and manner of winding-up. -/
def windingUpClosureReportComplies (sentToMinister mentionsMeeting approvedAccount explainsConduct : Prop) : Prop :=
  sentToMinister ∧ mentionsMeeting ∧ approvedAccount ∧ explainsConduct

/-- C-67.2, s. 185.1.1. Dissolution at registrar’s entry. -/
def cooperativeDissolutionEffective (registrarEnteredClosureReportInRegister : Prop) : Prop :=
  registrarEnteredClosureReportInRegister

/-- C-67.2, s. 185.1.2. Unclaimed sums remitted within thirty days and documented. -/
def unclaimedSumRemittanceComplies (sentToMinisterOfRevenue withinThirtyDays statementWithRequiredDetails : Prop) : Prop :=
  sentToMinisterOfRevenue ∧ withinThirtyDays ∧ statementWithRequiredDetails

/-- C-67.2, s. 185.1.3. Five-year retention and longer retention for evidence. -/
def retentionDutyStillApplies (withinFiveYearsFromClosure neededAsEvidence : Prop) : Prop :=
  withinFiveYearsFromClosure ∨ neededAsEvidence

/-- C-67.2, s. 185.1.4. Resumption vote before sale, special meeting and notice. -/
def discontinuanceVoteGroundsMet (windingUpUnderway propertyNotSold specialMeetingCalledByTwoOrMore timelyNoticeToLiquidator statingWithdrawal threeQuartersVote : Prop) : Prop :=
  windingUpUnderway ∧ propertyNotSold ∧ specialMeetingCalledByTwoOrMore ∧ timelyNoticeToLiquidator ∧ statingWithdrawal ∧ threeQuartersVote

/-- C-67.2, s. 185.1.5. Judicial approval required before a resumption resolution has effect. -/
def discontinuanceResolutionEffective (judgeApproved : Prop) : Prop :=
  judgeApproved

end QuebecLaw.Cooperatives.AmalgamationInspectionAndWindingUp
