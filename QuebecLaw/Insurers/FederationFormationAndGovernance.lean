namespace QuebecLaw.Insurers.FederationFormationAndGovernance

/-- Section 376. Minister may request records and information useful to assess applications within the Title. -/
def ministerRequestAvailable
    (ministerConsidersUsefulForApplicationWithinTitle requestToAuthority : Prop) : Prop :=
  ministerConsidersUsefulForApplicationWithinTitle ∧ requestToAuthority

/-- Section 377. A federation has legal personality; residual mutual-company rules apply subject to specified exclusions. -/
def federationHasLegalPersonality
    (federationOfMutualCompanies : Prop) : Prop :=
  federationOfMutualCompanies

/-- Section 378. Federation has no share capital. -/
def federationCapitalCompliant
    (federation shareCapitalExists : Prop) : Prop :=
  federation → ¬ shareCapitalExists

/-- Section 378.1. Applies Chapter XII of Title II to federations with necessary modifications. -/
def supervisoryInformationChapterApplies
    (federation : Prop) : Prop :=
  federation

/-- Section 379. Five authorized mutual-company promoters and available contributions to distinct autonomous guarantee fund; fund created on constitution. -/
def federationConstitutionEligible
    (authorizedMutualCompaniesCommitToMembership guaranteeFundAmountsAvailable : Prop) (committedCompanies : Nat) : Prop :=
  authorizedMutualCompaniesCommitToMembership ∧ guaranteeFundAmountsAvailable ∧ 5 ≤ committedCompanies

/-- Section 380. Mutual members authorize a director by special resolution for federation formation and organization. -/
def promoterRepresentationAuthorized
    (promotingMutualCompany mutualMembersSpecialResolution authorizesDirectorForConstitutionAndOrganization : Prop) : Prop :=
  promotingMutualCompany ∧ mutualMembersSpecialResolution ∧ authorizesDirectorForConstitutionAndOrganization

/-- Section 381. Existing federation receives notice; its representative may attend and be heard. -/
def existingFederationMeetingNoticeDutyMet
    (companyInFederationPromotesOtherFederation notifiedExistingFederationOfSection380Meeting : Prop) : Prop :=
  companyInFederationPromotesOtherFederation → notifiedExistingFederationOfSection380Meeting

/-- Section 382. Authority sends time-limit notice and attaches received observations to §216 report. -/
def existingFederationObservationsProcessCompliant
    (receivedConstitutionApplication existingFederationsApplicable noticeWithTimeLimitSent receivedObservationsAttachedToReport : Prop) : Prop :=
  (receivedConstitutionApplication ∧ existingFederationsApplicable) → noticeWithTimeLimitSent ∧ receivedObservationsAttachedToReport

/-- Section 383. Original promoting mutual companies become members by operation of law on constitution. -/
def promotersBecomeMembers
    (promotingMutualCompanies federationConstituted : Prop) : Prop :=
  promotingMutualCompanies ∧ federationConstituted

/-- Section 384. All authorized representatives must be called to organization meeting. -/
def organizationMeetingCallDutyMet
    (section380Representatives calledToOrganizationMeeting : Prop) : Prop :=
  section380Representatives → calledToOrganizationMeeting

/-- Section 385. Required statutory words and common member-name expression. -/
def federationNameCompliant
    (containsStatutoryFederationWords expressionIncludedInEveryMemberMutualCompanyName : Prop) : Prop :=
  containsStatutoryFederationWords ∧ expressionIncludedInEveryMemberMutualCompanyName

/-- Section 386. Auxiliary-company definition, mutual-member deeming and federation functions grouped separately. -/
def auxiliaryCompany
    (constitutedAndAuthorizedAsInsurerOutsideQuebec oneMemberOneVoteAnalogousToMutualCompany admittedAsAuxiliaryCompany : Prop) : Prop :=
  constitutedAndAuthorizedAsInsurerOutsideQuebec ∧ oneMemberOneVoteAnalogousToMutualCompany ∧ admittedAsAuxiliaryCompany

/-- Section 387. Statutory suretyship toward insureds and contract holders capped by guarantee-fund assets. -/
def statutoryFederationSuretyCoverage
    (memberCompanyUnderwroteOrInsured : Prop) (guaranteeFundAssets liabilityAmount : Nat) : Prop :=
  memberCompanyUnderwroteOrInsured ∧ liabilityAmount ≤ guaranteeFundAssets

/-- Section 388. Control barred for same-activity group except reinsurer. -/
def federationMayControlGroup
    (sameInsurerActivitiesAsMembers reinsurer : Prop) : Prop :=
  ¬ sameInsurerActivitiesAsMembers ∨ reinsurer

/-- Section 389. Adopt complaint record examination policy for financial-group insurer clients. -/
def federationComplaintPolicyDutyMet
    (policyForClientComplaintsOfAuthorizedGroupInsurersAdopted : Prop) : Prop :=
  policyForClientComplaintsOfAuthorizedGroupInsurersAdopted

/-- Section 390. Keep register of all submitted complaint records. -/
def complaintRegisterCompliant
    (keepsRegisterOfRecordsSubmittedForExamination : Prop) : Prop :=
  keepsRegisterOfRecordsSubmittedForExamination

/-- Section 391. Notice within ten days stating receipt date and right to seek Authority review. -/
def complaintNoticeCompliant
    (noticeStatesReceiptDateAndReviewRight : Prop) (daysAfterReceipt : Nat) : Prop :=
  noticeStatesReceiptDateAndReviewRight ∧ daysAfterReceipt ≤ 10

/-- Section 392. Federation must transmit complaint record to Authority on qualifying request. -/
def complaintReviewTransmissionDutyMet
    (recordSentToFederation complainantDissatisfied requestsAuthorityReview recordSentToAuthority : Prop) : Prop :=
  (recordSentToFederation ∧ complainantDissatisfied ∧ requestsAuthorityReview) → recordSentToAuthority

/-- Section 393. Adapted §§55–57 for review and specified conciliation or mediation. -/
def modifiedComplaintReviewProvisionsApply
    (reviewOrConciliationOrMediationWithFederationAsRequired : Prop) : Prop :=
  reviewOrConciliationOrMediationWithFederationAsRequired

/-- Section 394. Report policy, number and nature of files on fixed date for specified period. -/
def complaintPolicyReportCompliant
    (sentOnAuthorityDate coversAuthorityPeriod statesNumberAndNatureOfRegisteredRecords : Prop) : Prop :=
  sentOnAuthorityDate ∧ coversAuthorityPeriod ∧ statesNumberAndNatureOfRegisteredRecords

/-- Section 395. Sound prudence supports governance and legal compliance. -/
def federationManagementCompliant
    (soundPrudentPractices fostersGovernance compliesWithGoverningLaws : Prop) : Prop :=
  soundPrudentPractices ∧ fostersGovernance ∧ compliesWithGoverningLaws

/-- Section 396. Federation must be able to demonstrate compliance to Authority. -/
def federationManagementDemonstrable
    (canShowAuthoritySoundPrudentPractices : Prop) : Prop :=
  canShowAuthoritySoundPrudentPractices

/-- Section 397. Strict majority from mutual members, limits on any auxiliary-director cap and no more than one-third managers. -/
def federationBoardCompositionCompliant
    (electionFollowsBylaws managerEligibilityProvidedOrNoManagers : Prop) (total mutualMemberDirectors memberCompanyMutualDirectors managers : Nat) (auxiliaryMutualMemberCap : Option Nat) : Prop :=
  electionFollowsBylaws ∧ managerEligibilityProvidedOrNoManagers ∧ total < 2 * mutualMemberDirectors ∧ (∀ cap, auxiliaryMutualMemberCap = some cap → cap < memberCompanyMutualDirectors) ∧ 3 * managers ≤ total

/-- Section 398. Maximum three-year term of office. -/
def directorTermWithinLimit
    (termYears : Nat) : Prop :=
  termYears ≤ 3

/-- Section 399. Board creates audit committee with functions matching insurer committee. -/
def federationAuditCommitteeCompliant
    (committeeEstablishedWithinBoard performsSection103AuditFunctions : Prop) : Prop :=
  committeeEstablishedWithinBoard ∧ performsSection103AuditFunctions

/-- Section 400. General managers and auxiliary equivalents barred from four senior federation roles. -/
def seniorOfficeCombinationBar
    (generalManagerOfFederationOrMemberOrAuxiliaryEquivalent presidentOrVicePresidentOrBoardChairOrViceChair : Prop) : Prop :=
  generalManagerOfFederationOrMemberOrAuxiliaryEquivalent ∧ presidentOrVicePresidentOrBoardChairOrViceChair

/-- Section 401. Member class limitation and consistent single line of insurance throughout federation. -/
def sameFederationMembershipPermitted
    (mutualQuebecInsurerOrAuxiliaryCompany allOnlyInsuranceOfPersonsOrAllOnlyDamageInsurance : Prop) : Prop :=
  mutualQuebecInsurerOrAuxiliaryCompany ∧ allOnlyInsuranceOfPersonsOrAllOnlyDamageInsurance

/-- Section 402. Approved bylaws, admission at least five years, biennial examination and prescribed information. -/
def auxiliaryMembershipBylawsCompliant
    (admissionWithdrawalExpulsionRightsAndDutiesDefined requiredNameExpressionIfAuthorized requiredInformationAndDocuments authorityApproval : Prop) (admissionYears examinationIntervalYears : Nat) : Prop :=
  admissionWithdrawalExpulsionRightsAndDutiesDefined ∧ requiredNameExpressionIfAuthorized ∧ requiredInformationAndDocuments ∧ authorityApproval ∧ 5 ≤ admissionYears ∧ examinationIntervalYears ≤ 2

/-- Section 403. Mutual-company application requires its own special resolution; auxiliary application requires two-thirds authorization by federation mutual members. -/
def admissionAuthorizationMet
    (mutualCompany : Bool) (mutualCompanySpecialResolution : Prop) (affirmativeVotes eligibleVoteBase : Nat) : Prop :=
  if mutualCompany then mutualCompanySpecialResolution else 0 < eligibleVoteBase ∧ 2 * eligibleVoteBase ≤ 3 * affirmativeVotes

/-- Section 404. Existing text deems a promoted mutual company a federation member on constitution of federation after undertaking to promoters. -/
def preconstitutionMembershipDeemed
    (admissionUndertakingToPromoters federationConstituted : Prop) : Prop :=
  admissionUndertakingToPromoters ∧ federationConstituted

/-- Section 377. Title III supplements federation law outside the specifically excluded provisions. -/
def supplementaryMutualCompanyRuleApplies (federation appliesToMutualCompany expresslyExcluded : Prop) :
    Prop :=
  federation ∧ appliesToMutualCompany ∧ ¬ expresslyExcluded

/-- Section 386. The members of an auxiliary company count as mutual members under this Title. -/
def auxiliaryMemberDeemedMutualMember (memberOfAuxiliaryCompany : Prop) : Prop :=
  memberOfAuxiliaryCompany

def federationMandatePerformed (promotesAndSupportsMemberCompanies coordinatesGroupObjectives
    conductsStatutorySupervision administersGuaranteeFund providesGroupServices
    supportsAuxiliaryCompanies promotesMutuality : Prop) : Prop :=
  promotesAndSupportsMemberCompanies ∧ coordinatesGroupObjectives ∧ conductsStatutorySupervision ∧
    administersGuaranteeFund ∧ providesGroupServices ∧ supportsAuxiliaryCompanies ∧ promotesMutuality

/-- Section 387. The federation may owe less than the claim because of the guarantee-fund ceiling. -/
def maximumStatutorySuretyPayment (guaranteeFundAssets coveredClaim : Nat) : Nat :=
  min guaranteeFundAssets coveredClaim

end QuebecLaw.Insurers.FederationFormationAndGovernance
