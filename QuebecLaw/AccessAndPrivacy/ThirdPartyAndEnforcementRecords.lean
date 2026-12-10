namespace QuebecLaw.AccessAndPrivacy.ThirdPartyAndEnforcementRecords

/-- Section 23. Confidential third-party information and consent. -/
def thirdPartySecretRefusalRequired (thirdPartyIndustrialSecret listedConfidentialInformation suppliedByThirdPerson ordinarilyTreatedAsConfidential thirdPersonConsented : Prop) : Prop :=
  (thirdPartyIndustrialSecret ∨ (listedConfidentialInformation ∧ suppliedByThirdPerson ∧ ordinarilyTreatedAsConfidential)) ∧ ¬ thirdPersonConsented

/-- Section 24. Likely third-party harm and consent. -/
def thirdPartyHarmRefusalRequired (suppliedByThirdPerson likelyHampersContractNegotiations likelyCausesThirdPartyLoss likelyCreatesConsiderableProfitForAnother likelySubstantiallyReducesCompetitiveMargin thirdPersonConsented : Prop) : Prop :=
  suppliedByThirdPerson ∧ (likelyHampersContractNegotiations ∨ likelyCausesThirdPartyLoss ∨ likelyCreatesConsiderableProfitForAnother ∨ likelySubstantiallyReducesCompetitiveMargin) ∧ ¬ thirdPersonConsented

/-- Section 25. Notice before release and exceptions. -/
def thirdPartyNoticeRequired (listedInformationSuppliedByThirdPerson suppliedUnderActProvidingForRelease waiverByConsentOrOtherwise : Prop) : Prop :=
  listedInformationSuppliedByThirdPerson ∧ ¬ suppliedUnderActProvidingForRelease ∧ ¬ waiverByConsentOrOtherwise

/-- Section 27. Discretionary temporary withholding of negotiation material and studies. -/
def negotiationOrStudyRefusalAvailable (disclosureLikelyRevealsNegotiationMandateOrStrategy withinEightYearsOfOpening studyForTaxationTariffingOrDues withinTenYearsOfStudyDate : Prop) : Prop :=
  (disclosureLikelyRevealsNegotiationMandateOrStrategy ∧ withinEightYearsOfOpening) ∨ (studyForTaxationTariffingOrDues ∧ withinTenYearsOfStudyDate)

/-- Section 28. The nine consequences supplied as statutory classifications. -/
inductive EnforcementConsequence where
  | impedesAdjudicativeProceedings
  | hampersInvestigation
  | revealsProtectedInvestigationInformation
  | endangersPerson
  | prejudicesSourceOrSubject
  | revealsProtectedCommunicationsComponents
  | revealsOutsidePoliceConfidentialInformation
  | facilitatesEscape
  | prejudicesFairHearing
  deriving DecidableEq

/-- Section 28. Mandatory refusal to release or confirm enforcement information. -/
def enforcementRefusalRequired
    (keptInStatutoryEnforcementDuty keptForCooperation qualifiedDesignatedBodyInternalInvestigation : Prop)
    (likelyConsequence : EnforcementConsequence → Prop) : Prop :=
  (keptInStatutoryEnforcementDuty ∨ keptForCooperation ∨ qualifiedDesignatedBodyInternalInvestigation) ∧
    ∃ consequence, likelyConsequence consequence

/-- Section 28.1. Mandatory refusal to release or confirm state-security information. -/
def stateSecurityRefusalRequired (disclosureWouldJeopardizeStateSecurity : Prop) : Prop :=
  disclosureWouldJeopardizeStateSecurity

/-- Section 29. Mandatory refusal to release or confirm protected safety information. -/
def protectiveSecurityRefusalRequired (informationAboutLikelyCriminalMethodOrWeapon releaseImpairsProtectiveProgramPlanOrSystem : Prop) : Prop :=
  informationAboutLikelyCriminalMethodOrWeapon ∨ releaseImpairsProtectiveProgramPlanOrSystem

/-- Section 29.1. Adjudicative decisions public subject to information-specific refusal. -/
def adjudicativeInformationRefusalRequired (closedHearingInformationReleaseBar nondisclosurePublicationOrDistributionOrder wouldRevealInformationSubjectToMandatoryRefusal likelyRevealsSubstanceOfAdjudicativeDeliberations : Prop) : Prop :=
  closedHearingInformationReleaseBar ∨ nondisclosurePublicationOrDistributionOrder ∨ wouldRevealInformationSubjectToMandatoryRefusal ∨ likelyRevealsSubstanceOfAdjudicativeDeliberations

/-- Section 30. Discretionary withholding or nonconfirmation of executive records. -/
def executiveDecisionRefusalAvailable (conseilExecutifDeferredOrder executiveOrCabinetCommitteeDecision treasuryBoardDecision publicAdministrationActAllowsTreasuryRefusal withinTwentyFiveYearsOfDecision : Prop) : Prop :=
  conseilExecutifDeferredOrder ∨ (withinTwentyFiveYearsOfDecision ∧ (executiveOrCabinetCommitteeDecision ∨ (treasuryBoardDecision ∧ publicAdministrationActAllowsTreasuryRefusal)))

/-- Section 30.1. Discretionary refusal before policy publication. -/
def budgetPolicyRefusalAvailable (disclosureWouldRevealGovernmentBudgetPolicy ministerOfFinanceMadePublic : Prop) : Prop :=
  disclosureWouldRevealGovernmentBudgetPolicy ∧ ¬ ministerOfFinanceMadePublic

/-- Section 31. Discretionary refusal of specified legal opinions and drafts. -/
def legalOpinionOrDraftRefusalAvailable (opinionOnApplicationOfLawToParticularCase opinionOnConstitutionalityOrValidity legislativeOrRegulatoryDraft : Prop) : Prop :=
  opinionOnApplicationOfLawToParticularCase ∨ opinionOnConstitutionalityOrValidity ∨ legislativeOrRegulatoryDraft


/-- Section 28, second paragraph. The designated internal-security route. -/
def designatedInternalInvestigationQualifies
    (bodyDesignatedByGovernmentRegulation obtainedThroughInternalSecurityInvestigation
      committedOrPossibleWithinBody byListedAffiliatedPerson : Prop) : Prop :=
  bodyDesignatedByGovernmentRegulation ∧ obtainedThroughInternalSecurityInvestigation ∧
    committedOrPossibleWithinBody ∧ byListedAffiliatedPerson

/-- Section 29.1. Public status does not remove information-specific restrictions. -/
def adjudicativeDecisionInformationPublic
    (decisionOfPublicBodyInAdjudicativeFunctions informationSubjectToRefusal : Prop) : Prop :=
  decisionOfPublicBodyInAdjudicativeFunctions ∧ ¬ informationSubjectToRefusal

end QuebecLaw.AccessAndPrivacy.ThirdPartyAndEnforcementRecords
