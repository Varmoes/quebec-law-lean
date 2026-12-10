namespace QuebecLaw.MunicipalPowers.Provisions176To210

/-- Case-specific evidence that the archived provision is applicable on the relevant date. -/
def ArchivedRuleApplies (archiveVersionVerified rule : Prop) : Prop :=
  archiveVersionVerified ∧ rule

def TechnicalAssistance122 (privateSectorEnterprise providesEconomicDevelopmentAgent : Prop) :
    Prop :=
  privateSectorEnterprise ∧ providesEconomicDevelopmentAgent

def NonprofitAssistance123 (nonprofitBody providesTechnicalSupportToEnterpriseInTerritory : Prop) :
    Prop :=
  nonprofitBody ∧ providesTechnicalSupportToEnterpriseInTerritory

def SolidarityCooperativeAssistance123_1 (solidarityCooperative
    articlesRestrictRebatesAndPreferredShareInterestToNamedRecipients : Prop) : Prop :=
  solidarityCooperative ∧ articlesRestrictRebatesAndPreferredShareInterestToNamedRecipients

def InvestmentFund125 (supportsStartupOrDevelopingEnterprises administeredByMunicipality
    administeredByPurposeEstablishedNonprofit resolutionStatesMaximum : Prop)
    (commitmentDollars : Nat) : Prop :=
  supportsStartupOrDevelopingEnterprises ∧
    (administeredByMunicipality ∨ administeredByPurposeEstablishedNonprofit) ∧
    resolutionStatesMaximum ∧ commitmentDollars ≤ 500000

def LandDevelopmentFund126 (supportsEligibleLandOrResourceDevelopment
    administeredByMunicipalityWithAnyDelegation : Prop) : Prop :=
  supportsEligibleLandOrResourceDevelopment ∧ administeredByMunicipalityWithAnyDelegation

def DevelopmentFundInterest126_1 (createdInMunicipalTerritory fierRegions supportFunds : Prop) :
    Prop :=
  createdInMunicipalTerritory ∧ (fierRegions ∨ supportFunds)

def DevelopmentMeasure126_2 (promotesLocalAndRegionalDevelopmentWithinTerritory : Prop) : Prop :=
  promotesLocalAndRegionalDevelopmentWithinTerritory

def SelectionCommittee126_2 (municipalityEstablishedCommittee
    municipalityDeterminesConditionsCompositionAndOperation : Prop) : Prop :=
  municipalityEstablishedCommittee ∧ municipalityDeterminesConditionsCompositionAndOperation

def DevelopmentAgreement126_3 (partnerIncludesGovernmentDepartmentOrBody
    concernsRoleAndResponsibilitiesForSection126_2 : Prop) : Prop :=
  partnerIncludesGovernmentDepartmentOrBody ∧ concernsRoleAndResponsibilitiesForSection126_2

/-- Amounts are in cents. The case must supply the same-beneficiary total for every
relevant rolling 12-month period. The higher limit is a legal authorization, if any. -/
def AgreementAidLimit126_3 (totalInPeriodCents : Nat) (jointlyAuthorizedLimitCents : Option Nat) :
    Prop :=
  totalInPeriodCents ≤ max 15000000 (jointlyAuthorizedLimitCents.getD 15000000)

def DelegationAuthorization126_4 (section126_3Agreement nonprofitDelegate
    ministerConsultedEconomyMinister ministerAuthorized : Prop) : Prop :=
  section126_3Agreement ∧ nonprofitDelegate ∧ ministerConsultedEconomyMinister ∧ ministerAuthorized

def DelegationTerms126_4 (purposeDescribed powerTermsStated durationAndApplicableRenewalStated
    complianceMechanismProvided endOfAgreementAssetAndLiabilitySharingStated : Prop) : Prop :=
  purposeDescribed ∧ powerTermsStated ∧ durationAndApplicableRenewalStated ∧
    complianceMechanismProvided ∧ endOfAgreementAssetAndLiabilitySharingStated

def DeemedRegionalCountyMunicipality126_5 (divisionIV3Permits jamesBayRegionalAdministration
    creeNationGovernment eligibleCategoryILandsIILandsOrResidents : Prop) : Prop :=
  divisionIV3Permits ∧
    (jamesBayRegionalAdministration ∨ creeNationGovernment ∧ eligibleCategoryILandsIILandsOrResidents)

def CategoryIIIProjectCollaboration126_5 (eligibleCategoryIIIEntrepreneurProject
    approvedByEeyouIstcheeJamesBayRegionalGovernment : Prop) : Prop :=
  eligibleCategoryIIIEntrepreneurProject ∧ approvedByEeyouIstcheeJamesBayRegionalGovernment

end QuebecLaw.MunicipalPowers.Provisions176To210
