namespace QuebecLaw.AccessAndPrivacy.AdministrationAndPublicSafetyRecords

/-- Section 32. Refusal is discretionary when disclosure of a study might affect a proceeding. -/
def litigationStudyMayBeWithheld (heldByPublicBody isStudy disclosureMightAffectJudicialOutcome :
    Prop) : Prop :=
  heldByPublicBody ∧ isStudy ∧ disclosureMightAffectJudicialOutcome

inductive ExecutiveRecordKind where
  | executiveCouncilCommunication
  | communicationByExecutiveCouncilMembers
  | treasuryOrCabinetRecommendationToExecutiveCouncil
  | executiveCouncilMemberRecommendation
  | qualifyingStudyOpinionOrRecommendation
  | deliberationRecordOrReport
  | recommendationDocumentTitleList
  | meetingAgenda
  | municipalExecutiveDeliberation
  | municipalExecutiveMemberRecommendation
  | municipalExecutiveMemberCommunication
  deriving DecidableEq

/-- Section 33. The municipal adaptations of the respective override powers are classified
as valid only after evaluating the authority of the municipal actors. -/
def executiveOverrideAvailable : ExecutiveRecordKind → Bool
  | .executiveCouncilCommunication | .communicationByExecutiveCouncilMembers
  | .treasuryOrCabinetRecommendationToExecutiveCouncil | .executiveCouncilMemberRecommendation
  | .municipalExecutiveMemberRecommendation | .municipalExecutiveMemberCommunication => true
  | _ => false

/-- Section 33. A legally permitted override must be established from the statute and
the identity of the decision-maker, not just from the type of document. -/
def executiveRecordReleaseProhibited (kind : ExecutiveRecordKind)
    (twentyFiveYearsExpired dulyAuthorizedOverride : Prop) : Prop :=
  ¬ twentyFiveYearsExpired ∧
    ¬ (executiveOverrideAvailable kind = true ∧ dulyAuthorizedOverride)

/-- Section 34. Office or Assembly-services origin must be classified under the section. -/
def officeDocumentAccessProhibited (coveredOfficeOrMemberDocument memberDeemsReleaseExpedient :
    Prop) : Prop :=
  coveredOfficeOrMemberDocument ∧ ¬ memberDeemsReleaseExpedient

/-- Section 35. The record is a deliberation of the board or the body's members in their duties. -/
def boardDeliberationsMayBeWithheld (publicBody coveredDeliberationRecord fifteenYearsExpired :
    Prop) : Prop :=
  publicBody ∧ coveredDeliberationRecord ∧ ¬ fifteenYearsExpired

/-- Section 36. The related-study ground is distinct from the executive record prohibition. -/
def preliminaryDraftMayBeWithheld (publicBody preliminaryBillOrRegulationDraft
    tenYearsExpired : Prop) : Prop :=
  publicBody ∧ preliminaryBillOrRegulationDraft ∧ ¬ tenYearsExpired

def draftStudyMayBeWithheld (publicBody studyDirectlyRelatesToDraft draftMadePublicAsSpecified
    tenYearsExpired : Prop) : Prop :=
  publicBody ∧ studyDirectlyRelatesToDraft ∧
    ¬ draftMadePublicAsSpecified ∧ ¬ tenYearsExpired

/-- Section 37. Internal-source and body-requested adviser grounds are independent. -/
def recentAdviceMayBeWithheld (publicBody recommendationOrOpinion tenYearsExpired
    obtainedFromCoveredMemberOrStaffInDuties consultantOrAdviserRequestedWithinJurisdiction :
    Prop) : Prop :=
  publicBody ∧ recommendationOrOpinion ∧ ¬ tenYearsExpired ∧
    (obtainedFromCoveredMemberOrStaffInDuties ∨ consultantOrAdviserRequestedWithinJurisdiction)

/-- Section 38. This refusal lasts until publication of the final decision by the proper authority. -/
def agencyAdviceMayBeWithheld (coveredBodyOrMinisterAdvice
    competentAuthorityMadeFinalDecisionPublic : Prop) : Prop :=
  coveredBodyOrMinisterAdvice ∧ ¬ competentAuthorityMadeFinalDecisionPublic

/-- Section 39. A recommendation study loses this protection on decision or the five-year expiry. -/
def decisionProcessStudyMayBeWithheld (publicBody studyConnectedToRecommendation
    decisionMade fiveYearsExpired : Prop) : Prop :=
  publicBody ∧ studyConnectedToRecommendation ∧ ¬ decisionMade ∧ ¬ fiveYearsExpired

/-- Section 40. A comparative assessment test can be withheld while it remains in use. -/
def comparativeTestMayBeWithheld (publicBody testForComparativeAssessment stillUsed : Prop) :
    Prop :=
  publicBody ∧ testForComparativeAssessment ∧ stillUsed

/-- Section 41. The same grounds support refusing to release or confirm existence of information. -/
def auditInformationMayBeWithheld (auditorGeneralOrPersonPerformingAudit likelyHamperCurrentAudit
    likelyRevealAuditPlan likelyRevealConfidentialSource likelySeriouslyImpairAppraisal : Prop) :
    Prop :=
  auditorGeneralOrPersonPerformingAudit ∧
    (likelyHamperCurrentAudit ∨ likelyRevealAuditPlan ∨
      likelyRevealConfidentialSource ∨ likelySeriouslyImpairAppraisal)

inductive DisclosureRestriction where
  | section23 | section24 | section28 | section28_1 | section29 | section30
  | section33 | section34 | section41 | otherInDivision
  deriving DecidableEq

/-- Section 41.1(1). The override does not extend to the specifically enumerated grounds. -/
def hazardOverrideEligible : DisclosureRestriction → Bool
  | .section28 | .section28_1 | .section29 | .section30 | .section33 | .section34 | .section41 =>
    false
  | _ => true

def hazardDisappliesRestriction (restriction : DisclosureRestriction)
    (immediatePersonalHazardOrSeriousEnvironmentalViolation
      likelySeriousInterferenceWithResponse : Prop) : Prop :=
  hazardOverrideEligible restriction = true ∧
    immediatePersonalHazardOrSeriousEnvironmentalViolation ∧ ¬ likelySeriousInterferenceWithResponse

/-- Section 41.1(2). An Auditor General document retains the section 41 protection. -/
def contaminantInformationDisappliesRestriction (restriction : DisclosureRestriction)
    (qualifyingContaminantInformation filedByOrForAuditorGeneral : Prop) : Prop :=
  qualifyingContaminantInformation ∧ restriction ≠ .section28 ∧
    (restriction ≠ .section41 ∨ ¬ filedByOrForAuditorGeneral)

def hazardDisclosureRequiresThirdPartyNotice (firstParagraphAccessGranted suppliedByThirdPerson :
    Prop) : Prop :=
  firstParagraphAccessGranted ∧ suppliedByThirdPerson

inductive LimitedDisclosurePurpose where
  | publicBodyOffenceCounsel | directorOfProsecutions | otherJudicialProceedingsCounsel
  | statutoryEnforcementAuthority | applicationOfActInQuebec | serviceToThirdPersonByPublicBody
  | entrustedMandateOrWorkOrServiceContract | betweenPoliceForces
  deriving DecidableEq

/-- Section 41.2. The service-to-third-person branch is restricted to sections 23 and 24. -/
def limitedReleaseRestrictionCovered (purpose : LimitedDisclosurePurpose) :
    DisclosureRestriction → Bool
  | .section23 | .section24 => true
  | .section28 | .section28_1 | .section29 => purpose != .serviceToThirdPersonByPublicBody
  | _ => false

/-- Professional-order members are exempt from the second paragraph. Another public
body is exempt from its second subparagraph but the writing requirement remains. -/
def mandateReleaseSafeguardsMet (professionalOrderMember otherPublicBody writtenMandateOrContract
    applicableProvisionsAndPurposeRetentionSafeguards : Prop) : Prop :=
  professionalOrderMember ∨
    (writtenMandateOrContract ∧ (otherPublicBody ∨ applicableProvisionsAndPurposeRetentionSafeguards))

/-- Recipient and mandatory necessity facts are classified for the applicable purpose.
The inter-police route does not incorporate a separate necessity requirement. -/
def limitedReleaseAuthorized (purpose : LimitedDisclosurePurpose)
    (restriction : DisclosureRestriction) (qualifiedDiscloserAndRecipient
      necessaryForStatutoryPurpose mandateSafeguardsWhereApplicable
      revealsConfidentialSourceOrIndustrialSecret : Prop) : Prop :=
  limitedReleaseRestrictionCovered purpose restriction = true ∧
    qualifiedDiscloserAndRecipient ∧ ¬ revealsConfidentialSourceOrIndustrialSecret ∧
    (purpose = .betweenPoliceForces ∨ necessaryForStatutoryPurpose) ∧
    (purpose = .entrustedMandateOrWorkOrServiceContract → mandateSafeguardsWhereApplicable)

/-- Section 41.3. Registration is limited to section 23 or 24 information released under
the first paragraph of section 41.2. -/
def releaseMustBeRecorded (restriction : DisclosureRestriction)
    (releasedUnderFirstParagraphOf41_2 : Prop) : Prop :=
  (restriction = .section23 ∨ restriction = .section24) ∧
    releasedUnderFirstParagraphOf41_2

end QuebecLaw.AccessAndPrivacy.AdministrationAndPublicSafetyRecords
