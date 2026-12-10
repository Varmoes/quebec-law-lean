namespace QuebecLaw.SupplementalPensions.Provisions346To460

/-- Verify the applicable pension plan, statutory edition, regulations and savings independently. -/
def inApplicableEdition (editionVerified rule : Prop) : Prop :=
  editionVerified ∧ rule

/-- R-15.1, s. 150.1. Committee may submit recommendations for prospective amendments at any time. -/
def amendmentRecommendation (committeeRecommendation toAmendingAuthority : Prop) : Prop :=
  committeeRecommendation ∧ toAmendingAuthority

/-- R-15.1, s. 151. Committee fiduciary and reasonable-person conduct standard. -/
def committeeConductStandard (reasonablePrudence reasonableDiligence reasonableSkill honesty loyalty bestInterests : Prop) : Prop :=
  reasonablePrudence ∧ reasonableDiligence ∧ reasonableSkill ∧ honesty ∧ loyalty ∧ bestInterests

/-- R-15.1, s. 151.1. Presumption of prudence on good-faith reliance on expert opinion. -/
def prudencePresumed (goodFaith reliedOnExpertOpinion : Prop) : Prop :=
  goodFaith ∧ reliedOnExpertOpinion

/-- R-15.1, s. 151.2. Required adoption, compliance and regular review of governance bylaws. -/
def governanceBylawDuties (adopted ensuredCompliance reviewedRegularly : Prop) : Prop :=
  adopted ∧ ensuredCompliance ∧ reviewedRegularly

/-- R-15.1, s. 151.3. Members’ access to plan information. -/
def committeeRecordsAccess (committeeMember planInformation : Prop) : Prop :=
  committeeMember ∧ planInformation

/-- R-15.1, s. 152. Delegation or specific representation subject to plan limits and instrument. -/
def delegationAuthority (planPermitsDelegationOrRepresentation withinGrantedScope : Prop) : Prop :=
  planPermitsDelegationOrRepresentation ∧ withinGrantedScope

/-- R-15.1, s. 153. Delegated powers carry same applicable duties and liability. -/
def delegatedDutyAndLiability (exercisesDelegatedPower : Prop) : Prop :=
  exercisesDelegatedPower

/-- R-15.1, s. 154. Authorized delegation engages committee accountability for lack of care in selection or instructions. -/
def authorizedDelegateSelectionLiability (delegationAuthorized carelessSelectionOrInstruction : Prop) : Prop :=
  delegationAuthorized ∧ carelessSelectionOrInstruction

/-- R-15.1, s. 154.1. Committee selects and hires specified service actors. -/
def committeeAppointsDelegatesAndProviders (delegate representative serviceProvider : Prop) : Prop :=
  delegate ∨ representative ∨ serviceProvider

/-- R-15.1, s. 154.2. Written reporting duty for qualifying situations noticed during ordinary duties. -/
def materialConcernReporting (coveredServiceActor concernNotedInNormalDuties : Prop) : Prop :=
  coveredServiceActor ∧ concernNotedInNormalDuties

/-- R-15.1, s. 154.3. Transmit government documents that question legal conformity to committee. -/
def governmentInformationForwarded (coveredServiceActor governmentInformation questionsStatutoryConformity : Prop) : Prop :=
  coveredServiceActor ∧ governmentInformation ∧ questionsStatutoryConformity

/-- R-15.1, s. 154.4. Ordinary nullity of clauses limiting or excluding liability. -/
def ordinaryLiabilityLimitationVoid (coveredServiceActor clauseLimitsOrExcludes pre2006TransitionContract : Prop) : Prop :=
  coveredServiceActor ∧ clauseLimitsOrExcludes ∧ ¬ pre2006TransitionContract

/-- R-15.1, s. 155. Reexamine delegations within 30 days after qualifying member takes office. -/
def delegationReexaminationGate (votingMemberTakesOffice renewal section167Replacement : Prop) : Prop :=
  votingMemberTakesOffice ∧ ¬ renewal ∧ ¬ section167Replacement

/-- R-15.1, s. 156. Presumed approval and solidarity without prompt dissent for present member. -/
def presentMemberApprovalPresumed (participated decisionByOthers dissentWithoutDelay : Prop) : Prop :=
  participated ∧ decisionByOthers ∧ ¬ dissentWithoutDelay

/-- R-15.1, s. 156.1. Guarded duty to furnish fund protection and liability guarantees in prescribed cases. -/
def requiredCommitteeGuarantees (commencementVerified regulatedCase : Prop) : Prop :=
  commencementVerified ∧ regulatedCase

/-- R-15.1, s. 158. Prohibits self-interested powers and conflict situations. -/
def committeeConflictProhibition (selfOrThirdPartyBenefit conflictOfInterest : Prop) : Prop :=
  selfOrThirdPartyBenefit ∨ conflictOfInterest

/-- R-15.1, s. 159. Prompt written disclosure for qualifying interests or rights. -/
def writtenConflictDisclosureDuty (enterpriseInterestCouldConflict disclosablePlanClaim : Prop) : Prop :=
  enterpriseInterestCouldConflict ∨ disclosablePlanClaim

/-- R-15.1, s. 160. Twelve-month fiscal year unless Retraite Québec authorizes a deviation. -/
def fiscalYearLengthGate (months : Nat) (authorizedDeviation : Prop) : Prop :=
  months = 12 ∨ authorizedDeviation

/-- R-15.1, s. 161. Six-month deadline for transmitting annual statement. -/
def ordinaryAnnualStatementLimitMonths : Nat :=
  6

/-- R-15.1, s. 162. Default rule against remuneration, subject to stipulation. -/
def defaultRemunerationExcluded (contraryStipulation : Prop) : Prop :=
  ¬ contraryStipulation

/-- R-15.1, s. 162.1. Committee compensates loss in performance of duties absent fault. -/
def faultlessMemberCompensation (lossPerformingDuties noFault : Prop) : Prop :=
  lossPerformingDuties ∧ noFault

/-- R-15.1, s. 163. Full discharge on refund or payment based on reasonable entitlement grounds. -/
def paymentDischargeGate (paidByCommittee reasonableGroundsRecipientEntitled : Prop) : Prop :=
  paidByCommittee ∧ reasonableGroundsRecipientEntitled

/-- R-15.1, s. 163.1. Exact offset cap in twelfths of a currency unit. -/
def ordinaryOffsetCapTwelfths (benefit debt : Nat) : Nat :=
  max (3 * benefit) (min debt (6 * benefit))

/-- R-15.1, s. 164. May discharge contested benefit by deposit with qualified depositary. -/
def dischargeByDeposit (competingClaimants qualifiedDepositary amountDueDeposited : Prop) : Prop :=
  competingClaimants ∧ qualifiedDepositary ∧ amountDueDeposited

/-- R-15.1, s. 165. Send name and last-known address of qualifying untraceable payee. -/
def reportUntraceablePayee (untraceable entitledAfterCoveredEvent : Prop) : Prop :=
  untraceable ∧ entitledAfterCoveredEvent

/-- R-15.1, s. 165.1. Prompt written notice to Retraite Québec after learning of plan division or merger. -/
def divisionOrMergerWrittenNotice (informedOfEffectiveOrProposedDivisionOrMerger : Prop) : Prop :=
  informedOfEffectiveOrProposedDivisionOrMerger

/-- R-15.1, s. 166. Deadline to call members, beneficiaries and employer by written notice. -/
def annualMeetingCallLimitMonths : Nat :=
  9

/-- R-15.1, s. 167. Temporary replacement until next meeting. -/
def vacantVotingSeatReplacement (designatedUnder166 votingSeat absentUnableOrVacant : Prop) : Prop :=
  designatedUnder166 ∧ votingSeat ∧ absentUnableOrVacant

/-- R-15.1, s. 168. Investment decision-maker categories. -/
def authorizedInvestmentDecisionMaker (committee dulyDelegated memberAuthorizedByPlan : Prop) : Prop :=
  committee ∨ dulyDelegated ∨ memberAuthorizedByPlan

/-- R-15.1, s. 169. Committee establishes and adopts investment policy in writing. -/
def writtenInvestmentPolicyRequired (written adopted : Prop) : Prop :=
  written ∧ adopted

/-- R-15.1, s. 170. Retraite Québec may authorize simplified investment policy. -/
def simplifiedPolicyException (agencyAuthorized agencyConditionsMet : Prop) : Prop :=
  agencyAuthorized ∧ agencyConditionsMet

/-- R-15.1, s. 171. Fund title or account and prohibition on securing other obligations. -/
def planAssetUseConstraints (inNameOrAccountOfFund securingOtherObligation : Prop) : Prop :=
  inNameOrAccountOfFund ∧ ¬ securingOtherObligation

/-- R-15.1, s. 171.1. Default duty to endeavor to diversify against major losses. -/
def diversificationDuty (reasonableToActOtherwise : Prop) : Prop :=
  ¬ reasonableToActOtherwise

/-- R-15.1, s. 172. Ten percent employer-controlled securities cap. -/
def employerSecuritiesCap (employerControlled totalBookValue : Nat) : Prop :=
  100 * employerControlled ≤ 10 * totalBookValue

/-- R-15.1, s. 174. Organized-market exception to prohibited-issuer investment rule. -/
def organizedMarketException (organizedMarket loanToIssuerProhibited : Prop) : Prop :=
  organizedMarket ∨ ¬ loanToIssuerProhibited

/-- R-15.1, s. 175. Thirty percent voting right limit, with statutory exception. -/
def votingSharesCap (investedVotes totalVotes : Nat) (listedTaxationException : Prop) : Prop :=
  100 * investedVotes ≤ 30 * totalVotes ∨ listedTaxationException

/-- R-15.1, s. 176. General prohibition for enumerated related recipients subject to exception. -/
def restrictedLoanRecipient (listedRecipient exceptionUnder177 : Prop) : Prop :=
  listedRecipient ∧ ¬ exceptionUnder177

/-- R-15.1, s. 177. Secured parent/subsidiary loan exception with 10% portfolio cap. -/
def employerGroupSecuredLoanGate (securedAsPrescribed parentSubsidiaryOneEmployer : Prop) (groupLoans totalBookValue : Nat) : Prop :=
  securedAsPrescribed ∧ parentSubsidiaryOneEmployer ∧ 100 * groupLoans ≤ 10 * totalBookValue

/-- R-15.1, s. 178. Spouse definition for sections 176 and 177. -/
def investmentSpouseClassification (marriedOrCivilUnion qualifyingChild : Prop) (cohabitationMonths : Nat) : Prop :=
  marriedOrCivilUnion ∨ 36 ≤ cohabitationMonths ∨ (12 ≤ cohabitationMonths ∧ qualifyingChild)

/-- R-15.1, s. 179. Regularize investment within reasonable time of knowledge. -/
def regularizationDuty (unforeseenOrUncontrollableEvent assetsBecameNonconforming committeeKnows : Prop) : Prop :=
  unforeseenOrUncontrollableEvent ∧ assetsBecameNonconforming ∧ committeeKnows

/-- R-15.1, s. 180. Liability for resulting loss without further proof of wrongdoing. -/
def unlawfulInvestmentLossLiability (unlawfulInvestment madeOrApprovedInvestment causedLoss : Prop) : Prop :=
  unlawfulInvestment ∧ madeOrApprovedInvestment ∧ causedLoss

/-- R-15.1, s. 181. Unlawful investment may be annulled judicially on qualifying application. -/
def annulmentActionStanding (unlawfulInvestment retraiteQuebecOrInterestedApplicant : Prop) : Prop :=
  unlawfulInvestment ∧ retraiteQuebecOrInterestedApplicant

/-- R-15.1, s. 182. Prohibition of investment transaction benefits to listed persons. -/
def investmentTransactionBenefitBar (investmentTransactionBenefit listedRecipient : Prop) : Prop :=
  investmentTransactionBenefit ∧ listedRecipient

/-- R-15.1, s. 182.1. First insurer payment under compliant purchase policy constitutes final payment. -/
def annuityFinalPaymentGate (compliantPolicy paymentInAccordance pensionInPaymentOrApplicationFiled insurerFirstPayment : Prop) : Prop :=
  compliantPolicy ∧ paymentInAccordance ∧ pensionInPaymentOrApplicationFiled ∧ insurerFirstPayment

/-- R-15.1, s. 182.2. Three-year retention of status for surplus allocation. -/
def annuitySurplusStatusRetained (paidUnder182_1 planTermination notTargetBenefit withinThreeYears : Prop) : Prop :=
  paidUnder182_1 ∧ planTermination ∧ notTargetBenefit ∧ withinThreeYears

/-- R-15.1, s. 183. Qualifying investigation can support provisional administration. -/
def provisionalAdministrationInquiryGround (investigationUnderApplicableProvision : Prop) : Prop :=
  investigationUnderApplicableProvision

/-- R-15.1, s. 184. Hear affected actors before decision or within 15 days if emergency permits earlier ruling. -/
def provisionalObservationsTiming (preDecisionOpportunity emergency : Prop) (postDecisionOpportunityDays : Option Nat) : Prop :=
  preDecisionOpportunity ∨ (emergency ∧ ∃ days, postDecisionOpportunityDays = some days ∧ days ≤ 15)

/-- R-15.1, s. 185. Ordinary decision communication to listed parties. -/
def provisionalDecisionOrdinaryRecipients (committeeNotified questionedActorIfAnyNotified employerNotified : Prop) : Prop :=
  committeeNotified ∧ questionedActorIfAnyNotified ∧ employerNotified

/-- R-15.1, s. 186. Administrator exercises only powers within decision, displacing previous authority to that extent. -/
def provisionalPowerScope (decisionGrantsPower : Prop) : Prop :=
  decisionGrantsPower

/-- R-15.1, s. 187. Procedural gate for agency action after provisional administration on specified grounds. -/
def postDecisionActionGate (specifiedGroundUnder183 opportunityForObservations : Prop) : Prop :=
  specifiedGroundUnder183 ∧ opportunityForObservations

/-- R-15.1, s. 188. Permitted purposes for provisional administrator’s plan amendment. -/
def provisionalAmendmentPurpose (bringIntoLegalConformity protectMembersOrBeneficiaries : Prop) : Prop :=
  bringIntoLegalConformity ∨ protectMembersOrBeneficiaries

/-- R-15.1, s. 189. Registration determines effective date and binding force. -/
def provisionalAmendmentEffectiveDate (registrationDate : Nat) : Nat :=
  registrationDate

/-- R-15.1, s. 190. Who may terminate during provisional administration. -/
def provisionalTerminationAuthority (agencyAdministers designatedAdministrator approved : Prop) : Prop :=
  agencyAdministers ∨ (designatedAdministrator ∧ approved)

/-- R-15.1, s. 191. Agency determines designated administrator pay and allowances. -/
def provisionalPayAuthority : String :=
  "Retraite Québec"

/-- R-15.1, s. 192. Inventory required on agency request. -/
def provisionalInventoryDuty (retirementAgencyRequested : Prop) : Prop :=
  retirementAgencyRequested

/-- R-15.1, s. 193. Fund bears provisional administration expenses unless agency pays. -/
def defaultProvisionalCostsChargedToFund (retirementAgencyElectsToPay : Prop) : Prop :=
  ¬ retirementAgencyElectsToPay

/-- R-15.1, s. 194. Prior authorization for plan asset/liability division or merger. -/
def splitOrMergerNeedsAuthorization (qualifyingDivisionOrMerger : Prop) : Prop :=
  qualifyingDivisionOrMerger

/-- R-15.1, s. 194.1. Prohibition of merger of multiple target benefit plans. -/
def targetBenefitMergerProhibited (severalTargetBenefitPlans mergedAssetsAndLiabilities : Prop) : Prop :=
  severalTargetBenefitPlans ∧ mergedAssetsAndLiabilities

/-- R-15.1, s. 195. Baseline asset value on non-target plan division before statutory adjustments. -/
def ordinaryDivisionBaselineAssets (requiredMarketValue requiredAdditionalAssets : Nat) : Nat :=
  requiredMarketValue + requiredAdditionalAssets

/-- R-15.1, s. 195.0.0.1. Target benefit asset division equality on hypothetical termination basis. -/
def targetPlanDivisionAssets (transferValue hypotheticalTerminationMarketValue : Nat) : Prop :=
  transferValue = hypotheticalTerminationMarketValue

/-- R-15.1, s. 195.0.1. Proportional allocation of section 42.2 recorded amounts by liabilities. -/
def divisionRecordedAmountRatio (planAmount totalAmount planLiabilities totalLiabilities : Nat) : Prop :=
  0 < totalLiabilities ∧ planAmount * totalLiabilities = totalAmount * planLiabilities

/-- R-15.1, s. 195.1. Special authority for plans subject to both jurisdictions when needed to protect rights. -/
def dualJurisdictionProtectionGate (governedByQuebecAndOtherAct necessaryToProtectAffectedRights : Prop) : Prop :=
  governedByQuebecAndOtherAct ∧ necessaryToProtectAffectedRights

/-- R-15.1, s. 196. Alternative post-merger solvency thresholds expressed in percentage points. -/
def postMergerSolvencyGate (sameEmployer : Bool) (postPercent absorbingBefore absorbedBefore : Nat) : Prop :=
  ((if sameEmployer then 100 else 85) ≤ postPercent) ∨ absorbingBefore ≤ postPercent + 5 ∨ absorbedBefore ≤ postPercent + 5

/-- R-15.1, s. 197. Pre-division or merger pay or employment hours considered for section 34. -/
def priorEmploymentCounts (preTransaction earnedPayOrWorkedHours : Prop) : Prop :=
  preTransaction ∧ earnedPayOrWorkedHours

/-- R-15.1, s. 198. Ordinary withdrawal requires authorized plan amendment. -/
def ordinaryEmployerWithdrawalGate (planAmended retirementAgencyAuthorized : Prop) : Prop :=
  planAmended ∧ retirementAgencyAuthorized

/-- R-15.1, s. 199. Required withdrawal amendment after qualifying insolvency. -/
def mandatoryWithdrawalForInsolvency (partyToMultiEmployerPlan bankruptOrInsolventUnderFederalAct : Prop) : Prop :=
  partyToMultiEmployerPlan ∧ bankruptOrInsolventUnderFederalAct

/-- R-15.1, s. 199.1. Mandatory withdrawal amendment when no active members employed. -/
def mandatoryWithdrawalWithoutActiveMembers (partyToMultiEmployerPlan noActiveMembersEmployed : Prop) : Prop :=
  partyToMultiEmployerPlan ∧ noActiveMembersEmployed

/-- R-15.1, s. 199.2. Authorization exception for defined contribution-only withdrawal. -/
def definedContributionWithdrawalException (allAffectedBenefitsOnlyDefinedContribution : Prop) : Prop :=
  allAffectedBenefitsOnlyDefinedContribution

/-- R-15.1, s. 200. Notification duty before filing withdrawal amendment. -/
def preRegistrationWithdrawalNotices (informedMembersUnder26 notifiedEveryAffectedMemberOrBeneficiary : Prop) : Prop :=
  informedMembersUnder26 ∧ notifiedEveryAffectedMemberOrBeneficiary

/-- R-15.1, s. 201. Additional withdrawal registration identification fields. -/
def withdrawalRegistrationIdentityFields (withdrawingEmployerNamed amendmentEffectiveDateGiven : Prop) : Prop :=
  withdrawingEmployerNamed ∧ amendmentEffectiveDateGiven

/-- R-15.1, s. 202. Deadline after registration application for demanding unpaid contributions. -/
def contributionDemandDeadlineDays : Nat :=
  60

/-- R-15.1, s. 203. Conditions for approval of withdrawal amendment. -/
def withdrawalApprovalConditions (reportOrNoticeAndDeclarationCompliant committeeAttestation : Prop) : Prop :=
  reportOrNoticeAndDeclarationCompliant ∧ committeeAttestation

/-- R-15.1, s. 204. Absence of agreement or compulsory plan termination bars. -/
def employerTerminationAvailable (precludedByAgreement compulsoryOrderBarsTermination : Prop) : Prop :=
  ¬ precludedByAgreement ∧ ¬ compulsoryOrderBarsTermination

/-- R-15.1, s. 205. Agency may terminate for statutory contribution failure when no notice sent. -/
def agencyTerminationContributionFailureGround (qualifyingEmployerFailure noTerminationNotice : Prop) : Prop :=
  qualifyingEmployerFailure ∧ noTerminationNotice

/-- R-15.1, s. 206. Required date and affected persons in agency termination decision. -/
def terminationDecisionFields (terminationDateIncluded identifiesAffectedPersons : Prop) : Prop :=
  terminationDateIncluded ∧ identifiesAffectedPersons

/-- R-15.1, s. 207. Affected-person classes on termination. -/
def terminationAffectedPerson (unpaidBenefitsAtTermination section211SecondParagraphMember : Prop) : Prop :=
  unpaidBenefitsAtTermination ∨ section211SecondParagraphMember

/-- R-15.1, s. 207.1. Fifteen days after receiving decision or notice to send declaration. -/
def terminationDeclarationDeadlineDays : Nat :=
  15

/-- R-15.1, s. 207.2. Ninety days to send termination report after notice or decision. -/
def terminationReportDeadlineDays : Nat :=
  90

/-- R-15.1, s. 207.3. Recipient document and payment information duties. -/
def terminationRecipientDocuments (declarationCopy benefitStatement paymentOptionsInformation : Prop) : Prop :=
  declarationCopy ∧ benefitStatement ∧ paymentOptionsInformation

/-- R-15.1, s. 207.4. Default newspaper publication if persons potentially entitled were not all personally advised. -/
def newspaperNoticeRequired (allPotentialRightsHoldersPersonallyAdvised : Prop) : Prop :=
  ¬ allPotentialRightsHoldersPersonallyAdvised

/-- R-15.1, s. 207.6. Exception for surplus-funded increases in non-target plans. -/
def postTerminationAmendmentException (nonTargetBenefitPlan surplusAllocationIncrease : Prop) : Prop :=
  nonTargetBenefitPlan ∧ surplusAllocationIncrease

/-- R-15.1, s. 208. Relevant termination date for withdrawal is affected-benefit valuation date. -/
def withdrawalValuationDate (affectedBenefitValueDeterminationDate : Nat) : Nat :=
  affectedBenefitValueDeterminationDate

/-- R-15.1, s. 209. Sections 216 and 218 disapplied when assets cover liabilities. -/
def sufficientAssetException (assets liabilities : Nat) : Prop :=
  liabilities ≤ assets

/-- R-15.1, s. 209.1. Full payment within 30 days after authorization. -/
def withdrawalPaymentDeadlineDays : Nat :=
  30

/-- R-15.1, s. 210. Ordinary 30–60 day payment window after agency receives report. -/
def ordinaryTerminationPaymentWindow (daysAfterAgencyReceipt : Nat) : Prop :=
  30 ≤ daysAfterAgencyReceipt ∧ daysAfterAgencyReceipt ≤ 60

/-- R-15.1, s. 210.1. Ordinary lump sum or tax-permitted transfer of surplus share. -/
def surplusPaymentOrdinaryOptions (lumpSum taxPermittedTransfer : Prop) : Prop :=
  lumpSum ∨ taxPermittedTransfer

/-- R-15.1, s. 211. Active member entitlement includes normal pension value for credited service. -/
def activeMemberNormalPensionValue (affectedByTermination activeAtTermination priorCreditedService : Prop) : Prop :=
  affectedByTermination ∧ activeAtTermination ∧ priorCreditedService

/-- R-15.1, s. 212. Valuation at relevant statutory date using prescribed assumptions. -/
def affectedBenefitValuationGate (withdrawalOrTermination fixedApplicableValuationDate prescribedAssumptions : Prop) : Prop :=
  withdrawalOrTermination ∧ fixedApplicableValuationDate ∧ prescribedAssumptions

/-- R-15.1, s. 212.1. Liquidation value net of estimated fund-paid termination costs. -/
def terminationAssetValue (liquidationValue estimatedCosts : Nat) : Nat :=
  liquidationValue - estimatedCosts

/-- R-15.1, s. 216. 100% through 20% reduction for qualifying amendments within first five years, then zero. -/
def pastServiceAmendmentReductionPercent (completedYears : Nat) : Nat :=
  100 - 20 * completedYears

/-- R-15.1, s. 217. Payment rule scope excludes surplus shares. -/
def nonSurplusPaymentScope (amountDueUnderActAndPlan followingWithdrawalOrTermination isSurplusShare : Prop) : Prop :=
  amountDueUnderActAndPlan ∧ followingWithdrawalOrTermination ∧ ¬ isSurplusShare

/-- R-15.1, s. 218. Statutory payment ordering applies subject to section 209 exception. -/
def distributionOrderingGate (qualifyingWithdrawalOrTermination sufficientAssetException : Prop) : Prop :=
  qualifyingWithdrawalOrTermination ∧ ¬ sufficientAssetException

/-- R-15.1, s. 220. Increase distribution pool by contributions employers left unpaid at termination. -/
def multiEmployerAssetsForDistribution (planAssets unpaidEmployerContributions : Nat) : Nat :=
  planAssets + unpaidEmployerContributions

/-- R-15.1, s. 221. Unaffected members’ benefits determined as of termination date under sections 211–216. -/
def unaffectedBenefitValuationGate (unaffectedByWithdrawal terminationDateValuation : Prop) : Prop :=
  unaffectedByWithdrawal ∧ terminationDateValuation

/-- R-15.1, s. 222. Ordinary two benefit groups on a single employer withdrawal. -/
def singleWithdrawalSplitGroupCount : Nat :=
  2

/-- R-15.1, s. 223. One benefit group per employer in ordinary multi-employer termination. -/
def terminationEmployerGroups (employers : Nat) : Nat :=
  employers

/-- R-15.1, s. 224. Default allocation to last employer while active. -/
def multiEmployerLastGroupDefault (employersInOrder : List Nat) : Option Nat :=
  employersInOrder.getLast?

/-- R-15.1, s. 225. Remaining prior-withdrawal benefits grouped separately. -/
def earlierWithdrawalRemainderSeparate (priorWithdrawal affectedBenefitsRemainder : Prop) : Prop :=
  priorWithdrawal ∧ affectedBenefitsRemainder

/-- R-15.1, s. 227. Debit employer’s outstanding contributions against allocated assets. -/
def deductOutstandingEmployerContributions (allocatedAssets unpaidContributions : Nat) : Nat :=
  allocatedAssets - unpaidContributions

/-- R-15.1, s. 228. Termination funding debt net of unpaid contributions already due. -/
def employerFundingDebt (amountToFund outstandingContributions : Nat) : Nat :=
  amountToFund - outstandingContributions

/-- R-15.1, s. 228.1. Plan cannot reduce employer obligations because of withdrawal or termination. -/
def definedBenefitDebtReductionClauseBar (definedBenefitPlan limitsDutyBecauseWithdrawalOrTermination : Prop) : Prop :=
  definedBenefitPlan ∧ limitsDutyBecauseWithdrawalOrTermination

/-- R-15.1, s. 229. Agency-approved payment spreading cannot exceed five years. -/
def extendedPaymentLimit (years : Nat) (agencyAllows : Prop) : Prop :=
  agencyAllows ∧ years ≤ 5

/-- R-15.1, s. 230. Apply employer payments, including later recovery, to affected benefits. -/
def employerPaymentsAppliedToBenefits (employerPaymentUnderSubdivision : Prop) : Prop :=
  employerPaymentUnderSubdivision

end QuebecLaw.SupplementalPensions.Provisions346To460
