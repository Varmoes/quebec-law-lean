/-! Partial A-32.1 model of authorization, commercial practices and distribution. -/
namespace QuebecLaw.Insurers.AuthorizationAndCommercialPractices

inductive HomeRegulatorRoute where
  | ordinary (competentForInsuranceUnderConstitutingLaw : Prop)
  | outsideQuebecReciprocalUnion
      (otherCompetentAuthorityDesignated issuedSimilarLicenceOrAuthorization selectedIsAuthority
        selectedIsDesignatedOtherAuthority : Prop)

def HomeRegulatorRoute.compliant : HomeRegulatorRoute → Prop
  | .ordinary competent => competent
  | .outsideQuebecReciprocalUnion designated licensed selectedIsAuthority selectedOther =>
    ((designated ∧ licensed) → selectedOther) ∧
    (¬ (designated ∧ licensed) → selectedIsAuthority)

def reciprocalUnionMayUseRepresentativeAddress (reciprocalUnion : Prop) : Prop :=
  reciprocalUnion

structure OrdinaryAttachments where
  directorsAndOfficersNamesAndDomiciliaryAddresses : Prop
  eachResume : Prop
  constitutionAndByLawsOrEquivalent : Prop
  applicableFinancialStatements : Prop
  threeYearPlanWithClientMethodsAndActivities : Prop
  otherAuthorityDocuments : Prop
  governmentPrescribedFeesAndCharges : Prop

def OrdinaryAttachments.compliant (facts : OrdinaryAttachments) : Prop :=
  facts.directorsAndOfficersNamesAndDomiciliaryAddresses ∧ facts.eachResume ∧
    facts.constitutionAndByLawsOrEquivalent ∧ facts.applicableFinancialStatements ∧
    facts.threeYearPlanWithClientMethodsAndActivities ∧ facts.otherAuthorityDocuments ∧
    facts.governmentPrescribedFeesAndCharges

structure SroAttachments where
  insurerOperatingPlan : Prop
  requiredInsuranceAct : Prop
  applicableFundManagementContract : Prop
  insuranceDecisionCommitteeMemberResumes : Prop

def SroAttachments.compliant (facts : SroAttachments) : Prop :=
  facts.insurerOperatingPlan ∧ facts.requiredInsuranceAct ∧
    facts.applicableFundManagementContract ∧ facts.insuranceDecisionCommitteeMemberResumes

def professionalOrderDraftActPermitted (professionalOrder pendingProfessionalCodeApproval : Prop) :
    Prop :=
  professionalOrder ∧ pendingProfessionalCodeApproval

inductive SroCoverage where
  | personalProfessionalLiability (subjectAtInjuriousActOrOmission : Prop)
  | trustMisappropriationAndLegalCosts (subject qualifiesWithoutInsuredComplicity authorizedOnRequest : Prop)
  | organizationProfessionalLiability (eligibleOrganization governedAuthorizedPractitioner authorizedOnRequest : Prop)
  | other

def SroCoverage.authorized : SroCoverage → Prop
  | .personalProfessionalLiability subject => subject
  | .trustMisappropriationAndLegalCosts subject qualifying authority => subject ∧ qualifying ∧ authority
  | .organizationProfessionalLiability organization practitioner authority =>
    organization ∧ practitioner ∧ authority
  | .other => False

inductive AuthorizationOutcome where
  | refusal | grantUnrestricted | grantRestricted (conditionsOrRestrictionsRequested : Prop)

def AuthorizationOutcome.requiresPriorNotice : AuthorizationOutcome → Prop
  | .refusal => True
  | .grantUnrestricted => False
  | .grantRestricted requested => ¬ requested

inductive ComplaintReviewBody where
  | authority | federation
  deriving DecidableEq

def complaintReviewBody (belongsToFinancialGroupOfFederation : Bool) : ComplaintReviewBody :=
  if belongsToFinancialGroupOfFederation then .federation else .authority

def complaintReferralCompliant (eligibleRequest fileSent : Prop)
    (belongsToFinancialGroupOfFederation : Bool) (recipient : ComplaintReviewBody) : Prop :=
  eligibleRequest → fileSent ∧ recipient = complaintReviewBody belongsToFinancialGroupOfFederation

def authorityMustExamineReceivedComplaintFile (fileSentToAuthority : Prop) : Prop :=
  fileSentToAuthority

def facilitatorNotCompellable (conciliatorOrMediator protectedMaterial adjudicativeForum : Prop) :
    Prop :=
  conciliatorOrMediator ∧ protectedMaterial ∧ adjudicativeForum

def sessionFileAccessBarApplies (documentContainedInConciliationOrMediationRecord : Prop) :
    Prop :=
  documentContainedInConciliationOrMediationRecord

inductive UnderwritingChannel where
  | directWithoutNaturalPerson
  | insuranceRepresentative (certifiedOrDeemed authorizedForContract : Prop)
  | distributorRoute (damageOrIndividualPersonsInsurance distributorOrAssigned titleEightProduct : Prop)
  | other

def UnderwritingChannel.allowed : UnderwritingChannel → Prop
  | .directWithoutNaturalPerson => True
  | .insuranceRepresentative certified authorized => certified ∧ authorized
  | .distributorRoute qualifying distributor titleEight => qualifying ∧ distributor ∧ titleEight
  | .other => False

inductive DeemedRepresentativeBasis where
  | section3Paragraph3Subparagraph1Or2 | section4Paragraph2 | section7 | other

def DeemedRepresentativeBasis.qualifies : DeemedRepresentativeBasis → Prop
  | .other => False
  | _ => True

/-- Section 31. Home regulator by constituting law, with separate non-Québec reciprocal-union rule. -/
def homeRegulatorCompliant
    (route : HomeRegulatorRoute) : Prop :=
  route.compliant

/-- Section 32. Reciprocal-union and representative names required, with representative address permitted. -/
def reciprocalUnionApplicationNamesCompliant
    (reciprocalUnion applicantAndSection188RepresentativeNamed : Prop) : Prop :=
  reciprocalUnion → applicantAndSection188RepresentativeNamed

/-- Section 33. Reduced information for already authorized insurer. -/
def authorizedInsurerInformationCompliant
    (requestedRestrictionsAndConditionsIfApplicable section30AttorneyDetailsIfApplicable section176RegisterUpdateInformation : Prop) : Prop :=
  requestedRestrictionsAndConditionsIfApplicable ∧ section30AttorneyDetailsIfApplicable ∧ section176RegisterUpdateInformation

/-- Section 34. Seven classes of attachments or fees, including three-year plan. -/
def ordinaryAuthorizationFilingCompliant
    (attachments : OrdinaryAttachments) : Prop :=
  attachments.compliant

/-- Section 35. Substitute SRO materials, with professional-order draft option separately. -/
def sroAuthorizationFilingCompliant
    (facts : SroAttachments) : Prop :=
  facts.compliant

/-- Section 36. Required reciprocal-union member list. -/
def reciprocalUnionMemberListCompliant
    (reciprocalUnion memberListFiled : Prop) : Prop :=
  reciprocalUnion → memberListFiled

/-- Section 37. Limited documents for existing insurer, with SRO fund and act requirements. -/
def existingInsurerDocumentsCompliant
    (section34FinancialStatementsAndApplicablePlanAndDocuments selfRegulatoryOrganization fundStatementsAndSection35Act : Prop) : Prop :=
  section34FinancialStatementsAndApplicablePlanAndDocuments ∧ (selfRegulatoryOrganization → fundStatementsAndSection35Act)

/-- Section 38. Authority discretion to exempt specified information and documents for non-Québec reinsurance-only applicant. -/
def reinsurerExemptionAvailable
    (constitutedOutsideQuebec requestedReinsuranceOnlyAuthorization : Prop) : Prop :=
  constitutedOutsideQuebec ∧ requestedReinsuranceOnlyAuthorization

/-- Section 39. Completeness and Authority findings for authorization. -/
def authorityMustGrantAuthorization
    (allRequiredInformationDocumentsAndFees abilityToComplyShown noSeriousConcernAboutSignificantHolder nonMisleadingName : Prop) : Prop :=
  allRequiredInformationDocumentsAndFees ∧ abilityToComplyShown ∧ noSeriousConcernAboutSignificantHolder ∧ nonMisleadingName

/-- Section 40. Authority may impose necessary undertakings, conditions or restrictions. -/
def authorizationRequirementMayBeImposed
    (undertakingConditionOrRestriction necessaryInAuthorityOpinionForActCompliance : Prop) : Prop :=
  undertakingConditionOrRestriction ∧ necessaryInAuthorityOpinionForActCompliance

/-- Section 41. Professional liability at time of injury and two application-based exceptions. -/
def sroInsuranceAuthorized
    (coverage : SroCoverage) : Prop :=
  coverage.authorized

/-- Section 42. Reciprocal union authorization covers members only. -/
def reciprocalUnionCoverageCompliant
    (insuredIsMember : Prop) : Prop :=
  insuredIsMember

/-- Section 43. Insurer must maintain existence until full and final revocation. -/
def existenceMaintenanceCompliant
    (authorizationFullyAndFinallyRevoked insurerMaintainsExistence : Prop) : Prop :=
  ¬ authorizationFullyAndFinallyRevoked → insurerMaintainsExistence

/-- Section 44. Written decision, with prior notice and at least ten days for observations where applicable. -/
def decisionNotificationCompliant
    (writtenDecisionNotified requiredPriorNoticeServedInWriting : Prop) (outcome : AuthorizationOutcome) (daysAllowed : Nat) : Prop :=
  writtenDecisionNotified ∧ (outcome.requiresPriorNotice → requiredPriorNoticeServedInWriting ∧ 10 ≤ daysAllowed)

/-- Section 45. Outsourcing alone does not alter obligations. -/
def outsourcingPreservesInsurerObligation
    (otherwiseObliged _coveredActivityOutsourced : Prop) : Prop :=
  otherwiseObliged

/-- Section 46. Controlled group follows prohibitions, including aggregated acts, with regulated group activity exception. -/
def groupProhibitionApplies
    (groupControlled insurerProhibited individualOrAggregateActsOrOmissionsWouldContravene financialInstitutionOrMutualFederationSupervised itsGoverningActAllowsActivity : Prop) : Prop :=
  groupControlled ∧ insurerProhibited ∧ individualOrAggregateActsOrOmissionsWouldContravene ∧ ¬ (financialInstitutionOrMutualFederationSupervised ∧ itsGoverningActAllowsActivity)

/-- Section 47. Attributed statutory failures of controlled group or controller acting for insurer. -/
def failureAttributedToInsurer
    (statutoryFailure controlledGroupFailure controllerFailureWhilePerformingInsurerObligation : Prop) : Prop :=
  statutoryFailure ∧ (controlledGroupFailure ∨ controllerFailureWhilePerformingInsurerObligation)

/-- Section 48. Extends inspection to affiliated group irrespective of its own activities. -/
def affiliateInspectionPowerExtends
    (inspectorAuthorized affiliatedGroup necessaryForCompletingInsurerComplianceInspection _affiliateCarriesOnCoveredActivities : Prop) : Prop :=
  inspectorAuthorized ∧ affiliatedGroup ∧ necessaryForCompletingInsurerComplianceInspection

/-- Section 49. Authority may prohibit outsourcing after prior notice and at least fifteen days for observations. -/
def thirdPersonPerformanceProhibitionAvailable
    (authorityConsidersApplicationDifficultOrIneffective writtenPriorNoticeUnderJ3 : Prop) (daysForObservations : Nat) : Prop :=
  authorityConsidersApplicationDifficultOrIneffective ∧ writtenPriorNoticeUnderJ3 ∧ 15 ≤ daysForObservations

/-- Section 50. Sound commercial practices including fair treatment, complaint policy and register. -/
def soundCommercialPracticesCompliant
    (conductOtherwiseSound authorizedFinancialInstitutionActivity fairTreatmentAndAppropriateInformation complaintAndDisputePolicy complaintsRegister : Prop) : Prop :=
  conductOtherwiseSound ∧ (authorizedFinancialInstitutionActivity → fairTreatmentAndAppropriateInformation ∧ complaintAndDisputePolicy ∧ complaintsRegister)

/-- Section 51. Insurer must show sound practice compliance. -/
def soundCommercialPracticesDemonstrable
    (canDemonstrateToAuthority : Prop) : Prop :=
  canDemonstrateToAuthority

/-- Section 52. Complaint criteria, record creation and rules, public summary and dissemination. -/
def complaintPolicyAndSummaryCompliant
    (policyDefinesRegistrableComplaints andRequiresFilesAndRecordRules publicSummaryIncludesRequiredElements onWebsite disseminatedToClientele : Prop) : Prop :=
  policyDefinesRegistrableComplaints ∧ andRequiresFilesAndRecordRules ∧ publicSummaryIncludesRequiredElements ∧ onWebsite ∧ disseminatedToClientele

/-- Section 53. Notice within ten days of registration. -/
def complaintNoticeCompliant
    (sentWithRegistrationDateAndReviewRight : Prop) (daysAfterRegistration : Nat) : Prop :=
  sentWithRegistrationDateAndReviewRight ∧ daysAfterRegistration ≤ 10

/-- Section 54. Dissatisfied complainant route, transfer to Authority or federation as applicable. -/
def complainantMayRequestReview
    (complaintRegistered dissatisfiedWithProcessingOrOutcome : Prop) : Prop :=
  complaintRegistered ∧ dissatisfiedWithProcessingOrOutcome

/-- Section 55. Authority examines files; consensual free conciliation or mediation within duration unless extended by consent. -/
def conciliationOrMediationCompliant
    (partiesConsent consensualExtension noFee : Prop) (daysSinceFirstSession : Nat) : Prop :=
  partiesConsent ∧ noFee ∧ (daysSinceFirstSession ≤ 60 ∨ consensualExtension)

/-- Section 56. Evidence bar, non-compellability and file access restriction separately. -/
def sessionEvidenceBarApplies
    (saidOrWrittenInSession coveredAdjudicativeForum partiesAgreeOtherwise : Prop) : Prop :=
  saidOrWrittenInSession ∧ coveredAdjudicativeForum ∧ ¬ partiesAgreeOtherwise

/-- Section 57. Authority communication requires sending insurer authorization. -/
def complaintRecordCommunicationAllowed
    (sendingInsurerAuthorizesCommunication : Prop) : Prop :=
  sendingInsurerAuthorizesCommunication

/-- Section 58. Report date, period and required statistics. -/
def insurerComplaintReportCompliant
    (sentOnAuthorityDate includesPolicyAndComplaintNumberAndNature coversAuthorityPeriod : Prop) : Prop :=
  sentOnAuthorityDate ∧ includesPolicyAndComplaintNumberAndNature ∧ coversAuthorityPeriod

/-- Section 59. Direct or authorized representative channels, distributor exception and premium-only renewal exclusion. -/
def underwritingContactCompliant
    (premiumOnlyRenewal : Prop) (channel : UnderwritingChannel) : Prop :=
  premiumOnlyRenewal ∨ channel.allowed

/-- Section 60. Three statutory deeming routes for insurance representatives. -/
def deemedCertifiedRepresentative
    (basis : DeemedRepresentativeBasis) : Prop :=
  basis.qualifies

end QuebecLaw.Insurers.AuthorizationAndCommercialPractices
