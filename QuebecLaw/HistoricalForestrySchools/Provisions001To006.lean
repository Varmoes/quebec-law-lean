namespace QuebecLaw.HistoricalForestrySchools.Provisions001To006

/-- Chapter R-1 was replaced by the Forest Act on April 1, 1987. -/
def historicalApplicability (verifiedApplicableEdition : Prop) (dateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableEdition ∧ dateYYYYMMDD < 19870401

/-- Section 1. Government arrangements require ministerial recommendation. -/
def governmentArrangementAuthorized (historical ministerRecommended rangerSchoolRecruitmentPurpose
    forestResearchFacilityPurpose : Prop) : Prop :=
  historical ∧ ministerRecommended ∧ (rangerSchoolRecruitmentPurpose ∨ forestResearchFacilityPurpose)

/-- Section 2. Government authorization and necessity support either acquisition route. -/
def ministerialAcquisitionAuthorized (historical governmentAuthorized
    landNecessaryForSection1 mutualAgreementOrExpropriation : Prop) : Prop :=
  historical ∧ governmentAuthorized ∧ landNecessaryForSection1 ∧ mutualAgreementOrExpropriation

/-- Section 3. A qualifying contribution goes into the fund of its designated institution. -/
def specialFundContributionComplies (historical qualifyingDonorAndContribution
    eligibleInstitution specialFundNamedForDonorDesignatedInstitution
    administeredByEnergyAndResourcesMinister : Prop) : Prop :=
  historical ∧ qualifyingDonorAndContribution ∧ eligibleInstitution ∧
    specialFundNamedForDonorDesignatedInstitution ∧ administeredByEnergyAndResourcesMinister

/-- Section 4. The annual Laval grant is discretionary and subject to agreed conditions. -/
def annualLavalGrantAuthorized (historical governmentGrantToSyndicat agreedConditionsMet
    maintainsForestryAndSurveyingChairOrSchool : Prop) (dollars : Nat) : Prop :=
  historical ∧ governmentGrantToSyndicat ∧ agreedConditionsMet ∧
    maintainsForestryAndSurveyingChairOrSchool ∧ dollars = 15000

/-- Section 5. Both offices attach ex officio. -/
inductive ExOfficioForestryOffice where
  | inspectorGeneralOfForestryInstruction | directorGeneralOfForestResearchFacilities

def holdsOfficeExOfficio (historical headOfQuebecForestryService : Prop)
    (_ : ExOfficioForestryOffice) : Prop :=
  historical ∧ headOfQuebecForestryService

/-- Section 6. Distinguish the archived scope from verified constitutional effect over time. -/
def notwithstandingClauseApplies (historical constitutionalEffectVerified : Prop)
    (constitutionalSection : Nat) : Prop :=
  historical ∧ constitutionalEffectVerified ∧
    (constitutionalSection = 2 ∨ (7 ≤ constitutionalSection ∧ constitutionalSection ≤ 15))

end QuebecLaw.HistoricalForestrySchools.Provisions001To006
