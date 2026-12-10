/-! Partial V-1.1 model of securities orders and remedies. -/
namespace QuebecLaw.Securities.SecuritiesOrdersAndRemedies

inductive OrderApplication where
  | clarification (assetsInDoubt : Prop)
  | amendmentOrRevocation (reasonsFiledInWriting noticeServedOnAuthority : Prop)
      (daysBeforeHearing : Nat)

def OrderApplication.requirementsMet : OrderApplication → Prop
  | .clarification doubt => doubt
  | .amendmentOrRevocation reasons notice days => reasons ∧ notice ∧ 15 ≤ days

inductive PublicationRegistry where
  | assetRightsRegistry (rightsRequiredOrAdmissibleForPublication : Prop)
  | outsideQuebec (governingLawAllowsPublication : Prop)

def PublicationRegistry.admissible : PublicationRegistry → Prop
  | .assetRightsRegistry allowed | .outsideQuebec allowed => allowed

inductive ComplianceOrder where
  | obeyStatuteRegulationDecisionOrApplicableRule
  | reviewPracticesAndMakeChanges | rescindAndRepay | securitiesTransactions
  | prohibitVotingOrOtherRights | financialStatementsOrAccounting | shareholdersMeeting
  | rectifyRegistersOrRecords | disgorgeAmounts | other

def ComplianceOrder.recognized : ComplianceOrder → Prop
  | .other => False
  | _ => True

structure DistributionTerms where
  depositOrInvestmentRules : Prop
  participationRequirementsAndDeadline : Prop
  noticeMeans : Prop
  finalDistributionDate : Prop

def distributionTermsContainMinimumFields (terms : DistributionTerms) : Prop :=
  terms.depositOrInvestmentRules ∧ terms.participationRequirementsAndDeadline ∧
    terms.noticeMeans ∧ terms.finalDistributionDate

def distributionTermsChallengeAvailable (interested wrongdoerSubjectToDisgorgement : Prop) :
    Prop :=
  interested ∧ ¬ wrongdoerSubjectToDisgorgement

inductive TribunalDistributionResponse where
  | approveWithoutAmendment | approveWithAmendment | requireNewTerms

def distributionTermsResponseAvailable
    (validSubmission : Prop) (_ : TribunalDistributionResponse) : Prop :=
  validSubmission

def distributionTermsAmendmentCompliant (followedSection262Point3 : Prop) : Prop :=
  followedSection262Point3

def exemptionDecisionWithoutAppeal (authorityDecisionUnder263 : Prop) : Prop :=
  authorityDecisionUnder263

inductive CeaseTradeRoute where
  | tribunalAgainstPerson (activityInRespectOfSecuritiesTransaction : Prop)
  | tribunalAgainstPersonOrCategory (activityInRespectOfParticularSecurity : Prop)
  | authority (prescribedDisclosureOmitted : Prop)

def CeaseTradeRoute.available : CeaseTradeRoute → Prop
  | .tribunalAgainstPerson covered | .tribunalAgainstPersonOrCategory covered
  | .authority covered => covered

def authorityMayProceedWithoutSection318Opportunity (prescribedDisclosureOmitted : Prop) :
    Prop :=
  prescribedDisclosureOmitted

def damagesAmountWithinLimit (amount harmToOthers : Nat) : Prop := amount ≤ harmToOthers

inductive PublicInterestVenue where
  | residenceOrPrincipalEstablishment (districtMatches : Prop)
  | montreal (neitherResidenceNorEstablishmentInQuebec : Prop)

def PublicInterestVenue.valid : PublicInterestVenue → Prop
  | .residenceOrPrincipalEstablishment allowed | .montreal allowed => allowed

/-- Section 251. Immediate notice and statutory supervised inventory process. -/
def depositBoxOrderCompliance
    (coveredPersonMadeBoxAvailable immediatelyNotifiedAuthority authorityRequestedInventory openedWithAuthorityAgentPresent threeInventoryCopies appropriateCopiesDelivered : Prop) : Prop :=
  coveredPersonMadeBoxAvailable → immediatelyNotifiedAuthority ∧ (authorityRequestedInventory → openedWithAuthorityAgentPresent ∧ threeInventoryCopies ∧ appropriateCopiesDelivered)

/-- Section 252. Clearing-house or transfer-agent assets require express inclusion. -/
def clearingAgentAssetsWithinOrder
    (heldByClearingHouseOrTransferAgent orderExpresslyIncludes : Prop) : Prop :=
  heldByClearingHouseOrTransferAgent ∧ orderExpresslyIncludes

/-- Section 253. Bank or financial institution order limited to named branches or agencies. -/
def branchWithinOrder
    (section249Paragraph3OrderAgainstFinancialInstitution branchExpresslyNamed : Prop) : Prop :=
  section249Paragraph3OrderAgainstFinancialInstitution ∧ branchExpresslyNamed

/-- Section 254. Order extends to assets received after effective date. -/
def laterReceivedAssetsWithinOrder
    (section249Order assetsReceivedAfterEffectiveDate : Prop) : Prop :=
  section249Order ∧ assetsReceivedAfterEffectiveDate

/-- Section 255. Clarification when scope in doubt, and amendment or revocation with written reasons and at least 15 days' service. -/
def affectedPersonApplicationAllowed
    (directlyAffectedBySection249 : Prop) (request : OrderApplication) : Prop :=
  directlyAffectedBySection249 ∧ request.requirementsMet

/-- Section 256. Publication where asset rights are registered or registrable, including qualifying external registers. -/
def assetOrderPublicationAllowed
    (orderUnder239Or249 : Prop) (registry : PublicationRegistry) : Prop :=
  orderUnder239Or249 ∧ registry.admissible

/-- Section 262.1. Authority may seek one or more of nine categories of orders. -/
def authorityMayRequestComplianceOrder
    (securitiesLawNoncompliance remedyOrDeprivationOfProfitPurpose : Prop) (order : ComplianceOrder) : Prop :=
  securitiesLawNoncompliance ∧ remedyOrDeprivationOfProfitPurpose ∧ order.recognized

/-- Section 262.2. Tribunal orders proposed distribution terms subject to cost exception. Separate minimum-terms predicate. -/
def distributionTermsOrderRequired
    (disgorgementOrdered evidenceOfLossFromNoncompliance distributionCostsShownToExceedAmounts : Prop) : Prop :=
  disgorgementOrdered ∧ evidenceOfLossFromNoncompliance ∧ ¬ distributionCostsShownToExceedAmounts

/-- Section 262.3. Publication at least 30 days before submission, interested-party challenge with wrongdoer exclusion, Tribunal approval or new terms. -/
def distributionProposalPublicationCompliant
    (publishedInAuthorityBulletin : Prop) (daysBeforeSubmission : Nat) : Prop :=
  publishedInAuthorityBulletin ∧ 30 ≤ daysBeforeSubmission

/-- Section 262.4. Approved terms govern after approval and simple administration before approval. Amendment follows section 262.3. -/
def disgorgedFundsAdministrationCompliant
    (termsApproved administeredAndDistributedAccordingToTerms simpleAdministrationApplied : Prop) : Prop :=
  ((termsApproved → administeredAndDistributedAccordingToTerms) ∧ (¬ termsApproved → simpleAdministrationApplied))

/-- Section 262.5. Pay disgorged amounts without terms order, or remaining balance at end of distribution. -/
def paymentToFinanceMinisterRequired
    (disgorgementWithoutTermsOrder endOfDistributionWithRemainingBalance : Prop) : Prop :=
  disgorgementWithoutTermsOrder ∨ endOfDistributionWithRemainingBalance

/-- Section 263. Conditional exemption from Titles II–VI or regulation with investor-protection gate and finality. -/
def authorityExemptionMayIssue
    (coveredRequirement AuthorityFindsNoInvestorProtectionDetriment : Prop) : Prop :=
  coveredRequirement ∧ AuthorityFindsNoInvestorProtectionDetriment

/-- Section 264. Tribunal denial where investor protection requires, with non-exhaustive examples. -/
def tribunalMayDenyExemption
    (actOrRegulationExemption tribunalDeemsNecessaryForInvestorProtection : Prop) : Prop :=
  actOrRegulationExemption ∧ tribunalDeemsNecessaryForInvestorProtection

/-- Section 265. Separate Tribunal and Authority routes, with section 318 procedural exception on Authority route. -/
def ceaseTradeOrderAvailable
    (route : CeaseTradeRoute) : Prop :=
  route.available

/-- Section 266. Tribunal may cease advisory or investment fund management activity. -/
def activityCessationOrderAvailable
    (tribunalActs adviserOrInvestmentFundManagerActivity : Prop) : Prop :=
  tribunalActs ∧ adviserOrInvestmentFundManagerActivity

/-- Section 267. Effect upon notice or knowledge and publication route for category orders. -/
def ceaseTradeOrActivityOrderEffective
    (orderUnder265Or266 notifiedOrAware categoryOrder ordinaryProfessionalPublication : Prop) : Prop :=
  orderUnder265Or266 ∧ (notifiedOrAware ∨ (categoryOrder ∧ ordinaryProfessionalPublication))

/-- Section 268. Injunction application as independent action under civil procedure with no security requirement. -/
def authorityMaySeekInjunction
    (applicationToSuperiorCourtJudge concernsActOrRegulation : Prop) : Prop :=
  applicationToSuperiorCourtJudge ∧ concernsActOrRegulation

/-- Section 269. Authority may intervene of its own initiative without notice. -/
def authorityMayIntervene
    (civilActionConcernsActOrRegulation : Prop) : Prop :=
  civilActionConcernsActOrRegulation

/-- Section 269.1. Authority standing for section 233.1 action. -/
def authorityHasStanding
    (actionUnder233Point1 : Prop) : Prop :=
  actionUnder233Point1

/-- Section 269.2. Public-interest action with compensatory, punitive, or profit repayment relief and venue requirements. -/
def authorityPublicInterestActionAvailable
    (authorityConsidersPublicInterest declarationOfActOrRegulatoryFailureSought : Prop) : Prop :=
  authorityConsidersPublicInterest ∧ declarationOfActOrRegulatoryFailureSought

/-- Section 270. Tribunal may prohibit or restrict relevant transaction communications. -/
def representationsRestrictionAvailable
    (tribunalActs relatesToTransactionInSpecifiedSecurity : Prop) : Prop :=
  tribunalActs ∧ relatesToTransactionInSpecifiedSecurity

/-- Section 271. Authority may require prior submission, prohibit use or require changes. -/
def advanceAdReviewOrderAvailable
    (authorityActs registrantAdvertisingDocument : Prop) : Prop :=
  authorityActs ∧ registrantAdvertisingDocument

/-- Section 272. Discretionary filing refusal after qualifying conviction, except pardon. -/
def filingMayBeRefused
    (documentPreparedOrSignedInWholeOrPart securitiesRelatedQualifyingConvictionWithinFiveYears pardon : Prop) : Prop :=
  documentPreparedOrSignedInWholeOrPart ∧ securitiesRelatedQualifyingConvictionWithinFiveYears ∧ ¬ pardon

/-- Section 272.1. Compliance measures, including changing or restricting documents or ordering circulation. -/
def authorityComplianceMeasureAvailable
    (ownInitiativeOrInterestedApplication ensuresComplianceWithUndertakingActOrRegulation : Prop) : Prop :=
  ownInitiativeOrInterestedApplication ∧ ensuresComplianceWithUndertakingActOrRegulation

end QuebecLaw.Securities.SecuritiesOrdersAndRemedies
