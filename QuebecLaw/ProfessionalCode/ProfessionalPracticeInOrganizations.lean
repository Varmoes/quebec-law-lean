namespace QuebecLaw.ProfessionalCode.ProfessionalPracticeInOrganizations

/-- Section 187.11. Purpose and legal requirements for organizational practice and liability security for legal persons and LLPs. -/
def professionalPracticeWithinOrganizationPermitted
    (constitutedMainlyForProfessionalActivities otherActsPermit compliesChapter
    applicableOfficeRequirementsMet applicableBoardRequirementsMet legalPersonOrLLP
    securityRequirementsMet : Prop) : Prop :=
  constitutedMainlyForProfessionalActivities ∧ otherActsPermit ∧ compliesChapter ∧
    applicableOfficeRequirementsMet ∧ applicableBoardRequirementsMet ∧ (legalPersonOrLLP →
    securityRequirementsMet)

/-- Section 187.11.1. Members comply and ensure the organization permits compliance. -/
def organizationalProfessionalCompliance
    (codeActAndRegulatoryObligationsMet ensuredOrganizationPermitsCompliance : Prop) : Prop :=
  codeActAndRegulatoryObligationsMet ∧ ensuredOrganizationPermitsCompliance

/-- Section 187.12. Ordinary partnership rules apply to LLPs subject to Chapter VI.3. -/
def civilCodeGeneralPartnershipRulesApply
    (isLLP chapterProvidesContraryRule : Prop) : Prop :=
  isLLP ∧ ¬ chapterProvidesContraryRule

/-- Section 187.13. Prescribed LLP naming options, represented in both archive languages. -/
def llpNameComplies
    (nameIncludesPrescribedExpressionOrAbbreviation : Prop) : Prop :=
  nameIncludesPrescribedExpressionOrAbbreviation

/-- Section 187.14. Personal liability shield for covered obligations arising from another professional's fault, including through their servant or mandatary. -/
def llpMemberShieldApplies
    (memberPractisesWithinLLP partnershipOrOtherProfessionalObligation
    faultOfOtherProfessionalOrTheirAgentOrEmployee arisesInProfessionalActivitiesWithinLLP :
    Prop) : Prop :=
  memberPractisesWithinLLP ∧ partnershipOrOtherProfessionalObligation ∧
    faultOfOtherProfessionalOrTheirAgentOrEmployee ∧ arisesInProfessionalActivitiesWithinLLP

/-- Section 187.15. Express written agreement for forming, continuing as or ceasing to be an LLP. -/
def llpChangeDocumented
    (coveredFormationContinuationOrCessation expressWrittenAgreement : Prop) : Prop :=
  coveredFormationContinuationOrCessation → expressWrittenAgreement

/-- Section 187.16. Transfer of pre-existing rights and obligations and continuing Civil Code liability of prior partners. -/
def continuationConsequencesComply
    (continuedGeneralPartnershipAsLLP existingRightsAndObligationsTransfer
    priorPartnersRemainLiableUnderCCQ2221 : Prop) : Prop :=
  continuedGeneralPartnershipAsLLP → existingRightsAndObligationsTransfer ∧
    priorPartnersRemainLiableUnderCCQ2221

/-- Section 187.17. Personal liability shield in joint-stock company for covered obligations arising from another professional's fault. -/
def jointStockMemberShieldApplies
    (memberPractisesWithinJointStockCompany companyOrOtherProfessionalObligation
    faultOfOtherProfessionalOrTheirAgentOrEmployee arisesInProfessionalActivitiesWithinCompany :
    Prop) : Prop :=
  memberPractisesWithinJointStockCompany ∧ companyOrOtherProfessionalObligation ∧
    faultOfOtherProfessionalOrTheirAgentOrEmployee ∧ arisesInProfessionalActivitiesWithinCompany

/-- Section 187.18. Prohibition on helping or inducing a member to violate governing professional law. -/
def organizationalInducementProhibited
    (directorOfficerOrRepresentative memberPractisesWithinOrganization
    aidedOrInducedContravention : Prop) : Prop :=
  directorOfficerOrRepresentative ∧ memberPractisesWithinOrganization ∧
    aidedOrInducedContravention

/-- Section 187.19. Organizational acts or decisions cannot justify a member's professional contravention. -/
def organizationActionJustificationBarred
    (invokesHostingOrganizationsDecisionOrAct toJustifyProfessionalContravention : Prop) : Prop
    :=
  invokesHostingOrganizationsDecisionOrAct ∧ toJustifyProfessionalContravention

/-- Section 187.20. Organizational practice under other law subject to local conditions and Québec personal liability law for local professional activities. -/
def nonQuebecOrganizationalPracticePermitted
    (nonQuebecConstitutedOrganization practisingInQuebec section187_11Complied isLLP
    namingRuleCompliedInQuebec : Prop) : Prop :=
  nonQuebecConstitutedOrganization ∧ practisingInQuebec ∧ section187_11Complied ∧ (isLLP →
    namingRuleCompliedInQuebec)

/-- Section 187.11(3). A higher applicable regulatory requirement controls. -/
def organizationalLiabilitySecurityComplies (higherRequirementApplies
    meetsHigherRequirement meetsOrdinaryRequirement : Prop) : Prop :=
  (higherRequirementApplies → meetsHigherRequirement) ∧
    (¬ higherRequirementApplies → meetsOrdinaryRequirement)

/-- Section 187.13. Alternative required designations as printed in the French edition. -/
def frenchLlpDesignationRecognized (designation : String) : Prop :=
  designation = "société en nom collectif à responsabilité limitée" ∨
    designation = "S.E.N.C.R.L."

/-- Section 187.13. Alternative required designations as printed in the English edition. -/
def englishLlpDesignationRecognized (designation : String) : Prop :=
  designation = "limited liability partnership" ∨ designation = "L.L.P."

/-- Section 187.20. Québec law governs personal liability for Québec professional activities
as if the organization had been constituted under the Code. -/
def quebecProfessionalLiabilityLawApplies (nonQuebecConstitutedOrganization memberPractisesInQuebec
    matterConcernsLocalProfessionalActivities : Prop) : Prop :=
  nonQuebecConstitutedOrganization ∧ memberPractisesInQuebec ∧
    matterConcernsLocalProfessionalActivities

end QuebecLaw.ProfessionalCode.ProfessionalPracticeInOrganizations
