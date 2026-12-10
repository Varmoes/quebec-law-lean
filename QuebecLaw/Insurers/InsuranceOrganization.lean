/-! Partial A-32.1 model of regulation and organization of insurance entities. -/
namespace QuebecLaw.Insurers.InsuranceOrganization

def articlesPrevail (articlesAndByLawsConflict : Prop) : Prop := articlesAndByLawsConflict

structure IntentionNotice where
  proposedAndExistingNameAsApplicable : Prop
  applicableJuridicalForm : Prop
  applicablePromoterNamesAndAddresses : Prop
  requestedActivityClasses : Prop
  proposedAndApplicableExistingLocations : Prop
  filedWithApplication : Prop

def IntentionNotice.compliant (notice : IntentionNotice) : Prop :=
  notice.proposedAndExistingNameAsApplicable ∧ notice.applicableJuridicalForm ∧
    notice.applicablePromoterNamesAndAddresses ∧ notice.requestedActivityClasses ∧
    notice.proposedAndApplicableExistingLocations ∧ notice.filedWithApplication

def laterEffectiveTimeCompliant (proposed : Option Nat) (decisionTime : Nat) : Prop :=
  match proposed with
  | none => True
  | some proposedTime => decisionTime < proposedTime

structure ApplicationAttachments where
  applicableConstitutionDocument : Prop
  applicableCompanyCapitalPlanAndForecasts : Prop
  applicableAssociationPlanAndForecasts : Prop
  applicableCertifiedFederationResolution : Prop
  applicableCertifiedCorporateSpecialResolution : Prop
  ministerialDocuments : Prop
  governmentalFees : Prop

def ApplicationAttachments.compliant (facts : ApplicationAttachments) : Prop :=
  facts.applicableConstitutionDocument ∧ facts.applicableCompanyCapitalPlanAndForecasts ∧
    facts.applicableAssociationPlanAndForecasts ∧ facts.applicableCertifiedFederationResolution ∧
    facts.applicableCertifiedCorporateSpecialResolution ∧ facts.ministerialDocuments ∧ facts.governmentalFees

inductive ApplicantReport where
  | businessCorporation (companyFactors directorsAndOfficersCompetenceAndExperience : Prop)
  | mutualCompany (companyFactors : Prop)
  | association (directorDisqualificationsIfAny proposedName poolsSufficiency planningAndForecasts : Prop)

def ApplicantReport.compliant : ApplicantReport → Prop
  | .businessCorporation company competence => company ∧ competence
  | .mutualCompany company => company
  | .association disqualification name pools planning =>
    disqualification ∧ name ∧ pools ∧ planning

def ministerMayResetMeetingDeadline (ministerActs : Prop) : Prop := ministerActs

def reasonableMeetingExpensesReimbursementRequired (reasonablyIncurredToCallOrHoldMeeting : Prop) :
    Prop :=
  reasonablyIncurredToCallOrHoldMeeting

def organizationExtensionAvailable (entityApplied ministerGrants : Prop) (years : Nat) : Prop :=
  entityApplied ∧ ministerGrants ∧ years ≤ 1

def repurchasePrice (cashConsideration allocatedOrganizationExpense : Nat) : Nat :=
  cashConsideration - allocatedOrganizationExpense

def presentlyPayableRepurchase (price legalMaximumPayment : Nat) : Nat :=
  min price legalMaximumPayment

def unpaidShareRepurchaseClaim (repurchaseAmount paid : Nat) : Nat := repurchaseAmount - paid

def residualClaimPaidBeforeOtherShareholdersAfterOtherCreditors
    (unpaidShareRepurchaseClaimExists windingUp : Prop) : Prop :=
  unpaidShareRepurchaseClaimExists ∧ windingUp

inductive DeregulationForm where
  | corporation (allNonRefusedSharesRepurchased : Prop)
  | association (requiredMemberDistributionsCompleted : Prop)

def DeregulationForm.terminated : DeregulationForm → Prop
  | .corporation complete | .association complete => complete

def residualDebtRuleSurvivesCorporateDeregulation (corporateRegulationTerminated : Prop) : Prop :=
  corporateRegulationTerminated

inductive NamingRule where
  | section20 | section21 | section23 | numericDesignationUnder27 | other

def NamingRule.applies (rule : NamingRule) (mutualCompany inFederation federationByLawAllows : Prop) :
    Prop :=
  match rule with
  | .section20 => ¬ mutualCompany
  | .section21 => (mutualCompany ∧ inFederation) → federationByLawAllows
  | .section23 | .numericDesignationUnder27 => False
  | .other => True

/-- Section 207. Provisional secretary, formation documents, meeting within 60 days and federation resolution where applicable. -/
def promoterConstitutionDutiesSatisfied
    (secretaryDesignated documentsPreparedAndSigned organizationMeetingCalled intendsFederationMembership admissionResolutionObtained : Prop) (daysToCallFromConstitution : Nat) : Prop :=
  secretaryDesignated ∧ documentsPreparedAndSigned ∧ organizationMeetingCalled ∧ daysToCallFromConstitution ≤ 60 ∧ (intendsFederationMembership → admissionResolutionObtained)

/-- Section 208. Name and permitted by-law subject matter, with articles prevailing in conflict. -/
def mutualArticlesCompliant
    (namesCompany provisionsPermitted : Prop) : Prop :=
  namesCompany ∧ provisionsPermitted

/-- Section 208.1. Five parties, sole insurer purpose, section 188 measures and director qualification exception. -/
def associationMayApply
    (parties : Nat) (soleInsurerPurpose section188Measures directorsAlreadyDesignated partiesQualifiedAsDirectors : Prop) : Prop :=
  5 ≤ parties ∧ soleInsurerPurpose ∧ section188Measures ∧ (¬ directorsAlreadyDesignated → partiesQualifiedAsDirectors)

/-- Section 209. Notice contents, including name, form, promoters, activity classes and location, with filing. -/
def intentionNoticeCompliant
    (facts : IntentionNotice) : Prop :=
  facts.compliant

/-- Section 210. Prescribed information and optional later effective date or time. -/
def regulatedTitleApplicationInformationCompliant
    (prescribedMinisterialInformation noticeInformation : Prop) (proposedEffectiveTime : Option Nat) (ministerDecisionTime : Nat) : Prop :=
  prescribedMinisterialInformation ∧ noticeInformation ∧ laterEffectiveTimeCompliant proposedEffectiveTime ministerDecisionTime

/-- Section 211. Business corporation identifies significant interest holders. -/
def corporateApplicantInformationCompliant
    (businessCorporation eachSignificantHoldersNameAndAddress : Prop) : Prop :=
  businessCorporation → eachSignificantHoldersNameAndAddress

/-- Section 212. Mutual company application includes policy undertakers, promoters, secretary details and meeting procedure. -/
def mutualApplicantInformationCompliant
    (policyUndertakersAndPromotersNamesAddresses secretaryDetailsIfApplicable meetingMethodAndTimeLimit : Prop) : Prop :=
  policyUndertakersAndPromotersNamesAddresses ∧ secretaryDetailsIfApplicable ∧ meetingMethodAndTimeLimit

/-- Section 212.1. Association identifies preparer, members, contributions and required extra information. -/
def associationApplicantInformationCompliant
    (preparerNameAndAddress membersAndPlannedPoolPayments otherPrescribedInformation : Prop) : Prop :=
  preparerNameAndAddress ∧ membersAndPlannedPoolPayments ∧ otherPrescribedInformation

/-- Section 213. Constituting documents, three-year plans or forecasts, applicable resolutions, fees and ministerial documents. -/
def regulatedTitleApplicationAttachmentsCompliant
    (facts : ApplicationAttachments) : Prop :=
  facts.compliant

/-- Section 214. Submission to Authority with required documents and fees. -/
def applicationFiledCompliantly
    (filedWithAuthority includesRequiredDocumentsAndFees : Prop) : Prop :=
  filedWithAuthority ∧ includesRequiredDocumentsAndFees

/-- Section 215. Bulletin publication after complete application. -/
def intentionPublicationCompliant
    (completeApplicationReceived noticePublishedInBulletin : Prop) : Prop :=
  completeApplicationReceived → noticePublishedInBulletin

/-- Section 216. Report with reasons, consumer and market analysis and applicant-specific subjects. -/
def authorityReportCompliant
    (reasons consumerInterest quebecMarketImpact : Prop) (matter : ApplicantReport) : Prop :=
  reasons ∧ consumerInterest ∧ quebecMarketImpact ∧ matter.compliant

/-- Section 217. Transmission to Minister qualified by name compliance. -/
def ministerReferralCompliant
    (proposedNameCompliant sentReportApplicationAndDocuments : Prop) : Prop :=
  proposedNameCompliant → sentReportApplicationAndDocuments

/-- Section 218. Minister's discretionary decision for three applicant forms. -/
def ministerMaySubjectApplicantToTitle
    (businessCorporationMutualOrAssociation considersAdvisable : Prop) : Prop :=
  businessCorporationMutualOrAssociation ∧ considersAdvisable

/-- Section 219. Attestation recipients and both effective times when different. -/
def attestationCompliant
    (sentToApplicantAndAuthority statesDecisionDateTime requestedDateTimeDiffers statesRequestedDateTime : Prop) : Prop :=
  sentToApplicantAndAuthority ∧ statesDecisionDateTime ∧ (requestedDateTimeDiffers → statesRequestedDateTime)

/-- Section 220. Certificate, effective date and filing in enterprise register. -/
def mutualConstitutionRegistrationCompliant
    (ministerDocumentReceived processedArticles issuedCertificateUnderChapter18 effectiveTimeMatchesDocument copiesSentToRegistrarAndDeposited : Prop) : Prop :=
  ministerDocumentReceived → processedArticles ∧ issuedCertificateUnderChapter18 ∧ effectiveTimeMatchesDocument ∧ copiesSentToRegistrarAndDeposited

/-- Section 221. Constitution and legal personality start at certificate's effective time. -/
def mutualCompanyExistsAsLegalPerson
    (certificateIssued : Prop) (now effectiveDateTime : Nat) : Prop :=
  certificateIssued ∧ effectiveDateTime ≤ now

/-- Section 222. Organization means necessary post-regulation actions or their period, according to context. -/
def actionWithinOrganizationDefinition
    (atOrAfterBecomingRegulated requiredToObtainAuthorization : Prop) : Prop :=
  atOrAfterBecomingRegulated ∧ requiredToObtainAuthorization

/-- Section 223. Cash shares and pooled association sums placed with eligible institution. -/
def organizationMoneyDepositCompliant
    (coveredCashForSharesOrAssociationPool depositedWithBankOrAuthorizedDepositInstitution : Prop) : Prop :=
  coveredCashForSharesOrAssociationPool → depositedWithBankOrAuthorizedDepositInstitution

/-- Section 224. Secretary calls meeting under filed terms subject to Minister time adjustment. -/
def organizationMeetingCallCompliant
    (calledByProvisionalSecretary accordingToApplication procedureWithinApplicableTime : Prop) : Prop :=
  calledByProvisionalSecretary ∧ accordingToApplication ∧ procedureWithinApplicableTime

/-- Section 225. Invite all who had given a listed insurance undertaking when called. -/
def organizationMeetingInvitationsCompliant
    (eachUndertakingPolicyholderOnCallDateInvited : Prop) : Prop :=
  eachUndertakingPolicyholderOnCallDateInvited

/-- Section 226. Alternative caller and reimbursement of reasonable costs separately. -/
def alternateMeetingCallAvailable
    (secretaryAbsentOrUnable promoterCalled twoEligibleInviteesCalled : Prop) : Prop :=
  secretaryAbsentOrUnable ∧ (promoterCalled ∨ twoEligibleInviteesCalled)

/-- Section 227. Adopt by-laws and elect directors with other measures allowed. -/
def attendeeOrganizationDutiesSatisfied
    (byLawsAdopted directorsElected : Prop) : Prop :=
  byLawsAdopted ∧ directorsElected

/-- Section 228. Subsequent meeting, applicable share issue and residual organizing power. -/
def subsequentDirectorMeetingCompliant
    (directorsHeldMeeting subscribedAndPaidSharesIssuedIfApplicable measuresWithinDirectorAuthority : Prop) : Prop :=
  directorsHeldMeeting ∧ subscribedAndPaidSharesIssuedIfApplicable ∧ measuresWithinDirectorAuthority

/-- Section 229. Conclusion upon decision or expiry, with Minister extension of at most one year on request. -/
def organizationConcluded
    (authorizationGrantedOrRefused applicablePeriodExpired : Prop) : Prop :=
  authorizationGrantedOrRefused ∨ applicablePeriodExpired

/-- Section 230. Repurchase and allocated expense deduction with solvency limited payment and residual claim hierarchy. -/
def cashShareRepurchaseRequired
    (organizationEndedWithoutAuthorization sharesIssuedForCash holderRefused : Prop) : Prop :=
  organizationEndedWithoutAuthorization ∧ sharesIssuedForCash ∧ ¬ holderRefused

/-- Section 230.1. Deduct debts and distribute uncommitted pool funds. -/
def associationPoolDistributionCompliant
    (contractEndedWithoutAuthorization debtsDeducted uncommittedFundsSharedUnderCCQ2279 : Prop) : Prop :=
  contractEndedWithoutAuthorization → debtsDeducted ∧ uncommittedFundsSharedUnderCCQ2279

/-- Section 231. Corporate end after non-refused repurchases with residual debt rule preserved, or association after pool distributions. -/
def titleRegulationTerminates
    (applicant : DeregulationForm) : Prop :=
  applicant.terminated

/-- Section 232. Mutual company liquidates and dissolves if organization ends without authorization. -/
def mutualWindupRequired
    (organizationEndedWithoutAuthorization : Prop) : Prop :=
  organizationEndedWithoutAuthorization

/-- Section 233. Authority substitutes for registrar and Business Corporations Act sections 20,21,23,27 qualified. -/
def companyNamingRuleApplies
    (form : NamingRule) (mutualCompany inFederation federationByLawAllows : Prop) : Prop :=
  form.applies mutualCompany inFederation federationByLawAllows

end QuebecLaw.Insurers.InsuranceOrganization
