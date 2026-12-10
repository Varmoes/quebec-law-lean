namespace QuebecLaw.Securities.AccessAndExtraProvincialDelegation

/-- Section 294.1. Models the two routes for AMF authorization of a substitute document or attestation. -/
def mayAllowSubstituteDocument
    (requiredByOtherLegislativeAuthority containsEquivalentInformation : Prop) : Prop :=
  requiredByOtherLegislativeAuthority ∨ containsEquivalentInformation

/-- Section 296. Models general access, the registrant exception and AMF inaccessibility determination. -/
def requiredFilingAccessible
    (requiredFiling registrantFilingOutsideTitleIII declaredInaccessibleByAuthority : Prop) :
    Prop :=
  requiredFiling ∧ ¬ registrantFilingOutsideTitleIII ∧ ¬ declaredInaccessibleByAuthority

/-- Section 297. Models the statutory authorization gate. -/
def inspectionMaterialMayBeAccessed
    (coveredInvestigationOrInspectionMaterial authorityAuthorized : Prop) : Prop :=
  coveredInvestigationOrInspectionMaterial ∧ authorityAuthorized

/-- Section 297.1. Models four statutory disclosure bases using verified legal purpose and recipient facts. -/
def disclosureWithoutConsentAuthorized
    (qualifyingForeignEnforcementPurpose qualifyingSecuritiesOversightOrCentralBankPurpose
    qualifyingPoliceInvestigationPurpose qualifyingRevenueEnforcementPurpose : Prop) : Prop :=
  qualifyingForeignEnforcementPurpose ∨ qualifyingSecuritiesOversightOrCentralBankPurpose ∨
    qualifyingPoliceInvestigationPurpose ∨ qualifyingRevenueEnforcementPurpose

/-- Section 297.2. Models the judicial authorization route for other police disclosures. -/
def alternativePoliceDisclosureAuthorized
    (outside297_1 quebecCourtJudgeAuthorized qualifyingPoliceRecipient : Prop) : Prop :=
  outside297_1 ∧ quebecCourtJudgeAuthorized ∧ qualifyingPoliceRecipient

/-- Section 297.2. Required presentation and confidentiality safeguards. -/
def policeDisclosureApplicationSafeguardsMet
    (written reasonableCauseAffidavit exParteAndInCamera applicationAndRecordConfidential
     recordSealedAndInaccessible : Prop) : Prop :=
  written ∧ reasonableCauseAffidavit ∧ exParteAndInCamera ∧ applicationAndRecordConfidential ∧
    recordSealedAndInaccessible

/-- Section 297.3. Models disclosure authority based on a statutory agreement or treaty. -/
def agreementDisclosureWithoutConsentAuthorized
    (pursuantToAgreementOrTreatyEnteredUnderAct : Prop) : Prop :=
  pursuantToAgreementOrTreatyEnteredUnderAct

/-- Section 297.4. Models the information-sharing agreement authority. -/
def mayEnterInformationSharingAgreement
    (departmentOrBody compliesWithAccessAct68 applicableEnforcementPurpose : Prop) : Prop :=
  departmentOrBody ∧ compliesWithAccessAct68 ∧ applicableEnforcementPurpose

/-- Section 297.6. Models the section 59 override for current provisions in the list. -/
def section59OverrideApplies
    (disclosureUnder297_1 disclosureUnder297_2 : Prop) : Prop :=
  disclosureUnder297_1 ∨ disclosureUnder297_2

/-- Section 298. Models publication, audience and required particulars. -/
def authorityBulletinRequirementsMet
    (periodicallyPublished informsFinancialCircles
    includesApplicationsDecisionsPoliciesAndFilings : Prop) : Prop :=
  periodicallyPublished ∧ informsFinancialCircles ∧
    includesApplicationsDecisionsPoliciesAndFilings

/-- Section 302.1. Models annual language exemption reporting. -/
def annualLanguageExemptionsReportComplies
    (atFiscalYearEnd sentToOQLF reportsExemptionsUnder263Regarding40_1 usesOfficeSpecifiedForm :
    Prop) : Prop :=
  atFiscalYearEnd ∧ sentToOQLF ∧ reportsExemptionsUnder263Regarding40_1 ∧
    usesOfficeSpecifiedForm

/-- Section 305.1. Models the primary extra-provincial regulator definition. -/
def outsideQuebecSecuritiesCommissionQualifies
    (legallyEmpoweredByProvinceOrTerritory regulatesMarketsOrAdministersLaws : Prop) : Prop :=
  legallyEmpoweredByProvinceOrTerritory ∧ regulatesMarketsOrAdministersLaws

/-- Section 306. Models the reciprocal agreement route. -/
def delegationAgreementAuthorized
    (governmentOrAuthorizedAuthority otherGovernmentOrExtraProvincialCommission
    accordingToLawAndChapter : Prop) : Prop :=
  governmentOrAuthorizedAuthority ∧ otherGovernmentOrExtraProvincialCommission ∧
    accordingToLawAndChapter

/-- Section 307. Models delegation and acceptance through regulation. -/
def delegationByRegulationAuthorized
    (authorityRegulation withinStatutoryLimits : Prop) : Prop :=
  authorityRegulation ∧ withinStatutoryLimits

/-- Section 307.1. Models delegation and acceptance by order or decision. -/
def delegationByOrderOrDecisionAuthorized
    (authorityOrderOrDecision meetsRegulatoryExtentAndConditions withinStatutoryLimits : Prop) :
    Prop :=
  authorityOrderOrDecision ∧ meetsRegulatoryExtentAndConditions ∧ withinStatutoryLimits

/-- Section 307.2. Models the categories of nondelegable powers. -/
def powerExcludedFromDelegation
    (titleXOutsideListedExceptions e61OutsideListedExceptions
    e61Section61Paragraph3RegulationPower d92TitleVOrVI specifiedDerivativesPowers : Prop) :
    Prop :=
  titleXOutsideListedExceptions ∨ e61OutsideListedExceptions ∨
    e61Section61Paragraph3RegulationPower ∨ d92TitleVOrVI ∨ specifiedDerivativesPowers

/-- Section 307.3. Models the reciprocal subdelegation gate. -/
def subdelegationQualifies
    (originalDelegationUnder306_307_307_1 recipientStaffOrSelfRegulatoryOrganization
    equivalentDomesticSubdelegationPermitted originatorRestrictionsMet : Prop) : Prop :=
  originalDelegationUnder306_307_307_1 ∧ recipientStaffOrSelfRegulatoryOrganization ∧
    equivalentDomesticSubdelegationPermitted ∧ originatorRestrictionsMet

/-- Section 307.4. Models local assumption of the matter and delegated power. -/
def mayCallMatterBeforeLocalAuthority
    (authorityOrTribunal matterBeforeExtraProvincialCommission
    exercisingOrIntendingDelegatedQuebecPower : Prop) : Prop :=
  authorityOrTribunal ∧ matterBeforeExtraProvincialCommission ∧
    exercisingOrIntendingDelegatedQuebecPower

/-- Section 307.5. Models the gate to the adapted review regime. -/
def localReviewFrameworkApplies
    (extraProvincialCommissionDecision underQuebecLaw qualifiesUnderListedDelegationSections :
    Prop) : Prop :=
  extraProvincialCommissionDecision ∧ underQuebecLaw ∧ qualifiesUnderListedDelegationSections

/-- Section 307.6. Models appellate treatment as a Tribunal decision. -/
def tribunalAppealFrameworkApplies
    (outsideCommissionDecision exercisesQuebecAuthorityDelegatedUnder306_307_307_1 : Prop) :
    Prop :=
  outsideCommissionDecision ∧ exercisesQuebecAuthorityDelegatedUnder306_307_307_1

/-- Section 307.7. Models recognition preconditions. -/
def superiorCourtMayRecognizeOutsideAppealDecision
    (interestedApplicant authenticatedByIssuingCourt decisionOnQualifyingDelegatedQuebecAppeal :
    Prop) : Prop :=
  interestedApplicant ∧ authenticatedByIssuingCourt ∧ decisionOnQualifyingDelegatedQuebecAppeal

/-- Section 307.7. Recognition gives the decision enforceability. -/
def recognizedDecisionEnforceable (superiorCourtRecognized : Prop) : Prop :=
  superiorCourtRecognized

/-- Section 307.8. Models the local appellate route and exemption-refusal exclusion. -/
def appealOfTribunalExtraProvincialDecisionAvailable
    (tribunalExercisesDelegatedExtraProvincialPower refusalOfOutsideLawExemption : Prop) : Prop
    :=
  tribunalExercisesDelegatedExtraProvincialPower ∧ ¬ refusalOfOutsideLawExemption

/-- Section 308. Models the incorporation-by-reference power. -/
def mayIncorporateExtraProvincialLawByRegulation
    (authorityRegulation provisionsOfExtraProvincialSecuritiesLaw : Prop) : Prop :=
  authorityRegulation ∧ provisionsOfExtraProvincialSecuritiesLaw

/-- Section 308.0.1. Models targeted incorporation by order or decision. -/
def mayIncorporateByOrderForPrimaryJurisdiction
    (authorityOrderOrDecision regulatoryConditionsMet primaryJurisdictionMatchesOriginalAdoption
    targetPersonOrRelatedSecurityInstrumentTransaction : Prop) : Prop :=
  authorityOrderOrDecision ∧ regulatoryConditionsMet ∧
    primaryJurisdictionMatchesOriginalAdoption ∧
    targetPersonOrRelatedSecurityInstrumentTransaction

/-- Section 308.0.2. Models dynamic incorporation of amended provisions. -/
def incorporationMayIncludeAmendments
    (qualifiedInstrumentUnder308Or308_0_1 provisionAsAmendedFromTimeToTime : Prop) : Prop :=
  qualifiedInstrumentUnder308Or308_0_1 ∧ provisionAsAmendedFromTimeToTime

end QuebecLaw.Securities.AccessAndExtraProvincialDelegation
