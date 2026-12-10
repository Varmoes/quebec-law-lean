namespace QuebecLaw.FinancialCooperatives.OriginalShareAcquisition

/-- Section 8. The original text ties commencement to these parent Act provisions. -/
structure HistoricalApplicability where
  sections468Through475InForce : Prop
  section599FirstParagraphItems13And14InForce : Prop
  section689InForce : Prop
  originalVersionApplicableToTransaction : Prop

def HistoricalApplicability.permitsUse (facts : HistoricalApplicability) : Prop :=
  facts.sections468Through475InForce ∧
    facts.section599FirstParagraphItems13And14InForce ∧ facts.section689InForce ∧
    facts.originalVersionApplicableToTransaction

inductive AcquisitionRoute where
  | direct
  | controlledLegalPersonOrPartnership
  | other
  deriving DecidableEq

def eligibleAcquisitionRoute (route : AcquisitionRoute) : Prop :=
  route = .direct ∨ route = .controlledLegalPersonOrPartnership

def designatedCooperative (federation caisseCentraleDesjardinsDuQuebec : Prop) : Prop :=
  federation ∨ caisseCentraleDesjardinsDuQuebec

/-- Section 1. Direct and controlled-entity acquisitions of trust company or insurer shares. -/
def trustOrInsuranceShareAcquisition (facts : HistoricalApplicability)
    (eligibleCooperative trustCompanyOrInsurer : Prop) (route : AcquisitionRoute) : Prop :=
  facts.permitsUse ∧ eligibleCooperative ∧ trustCompanyOrInsurer ∧ eligibleAcquisitionRoute route

def controlledEntityShareAcquisition (facts : HistoricalApplicability)
    (eligibleCooperative controlledEntity holdsSimilarActivityCompanyShares trustCompanyOrInsurer :
      Prop) : Prop :=
  facts.permitsUse ∧ eligibleCooperative ∧ controlledEntity ∧ holdsSimilarActivityCompanyShares ∧
    trustCompanyOrInsurer

/-- Section 2. Federation purchases a Québec sole-purpose holding company interest. -/
def domesticHoldingAcquisition (facts : HistoricalApplicability)
    (federation quebecHoldingCompany solePurpose qualifyingImmovableOrCommercialTargets
      qualifyingSecondTierQuebecHolding : Prop) : Prop :=
  facts.permitsUse ∧ federation ∧ quebecHoldingCompany ∧ solePurpose ∧
    (qualifyingImmovableOrCommercialTargets ∨ qualifyingSecondTierQuebecHolding)

/-- Section 3. Foreign holding company with similar-activity or qualifying second-tier purpose. -/
def foreignHoldingAcquisition (facts : HistoricalApplicability)
    (eligibleCooperative foreignHoldingCompany establishedForQualifyingPurpose
      similarActivityTarget secondTierTargetUnderSectionOneOrThree : Prop) : Prop :=
  facts.permitsUse ∧ eligibleCooperative ∧ foreignHoldingCompany ∧
    establishedForQualifyingPurpose ∧ (similarActivityTarget ∨ secondTierTargetUnderSectionOneOrThree)

def inThirtyToFiftyPercentBand (basisPoints : Nat) : Prop :=
  3000 ≤ basisPoints ∧ basisPoints ≤ 5000

/-- Section 4. Federation can acquire a 30–50% stake in a qualifying Québec holding company. -/
def minorityHoldingAcquisition (facts : HistoricalApplicability)
    (federation quebecHoldingCompany solePurposeCommercialOrIndustrialSecurities
      controlledByLegalPersonInSameGroup : Prop) (equityBasisPoints votingBasisPoints : Nat) :
    Prop :=
  facts.permitsUse ∧ federation ∧ quebecHoldingCompany ∧
    solePurposeCommercialOrIndustrialSecurities ∧ controlledByLegalPersonInSameGroup ∧
    (inThirtyToFiftyPercentBand equityBasisPoints ∨ inThirtyToFiftyPercentBand votingBasisPoints)

inductive JointVentureActivity where
  | financialProductsOrServices
  | valuablesTransport
  | payments
  | payroll
  | financialInstitutionTechnologyOrTelecom
  | financialInstitutionManagementConsultingOrSupply
  deriving DecidableEq

/-- Section 5. A qualifying joint venture is controlled by its partners and conducts listed activities. -/
def jointVentureAcquisition (facts : HistoricalApplicability)
    (eligibleCooperative businessPartnership partnersControl ventureIsLegalPerson
      principalActivitiesWithinListedCategories : Prop)
    (route : AcquisitionRoute) (listedPrincipalActivities : List JointVentureActivity)
    (equityBasisPoints votingBasisPoints : Nat) : Prop :=
  facts.permitsUse ∧ eligibleCooperative ∧ eligibleAcquisitionRoute route ∧ ventureIsLegalPerson ∧
    businessPartnership ∧ partnersControl ∧ principalActivitiesWithinListedCategories ∧
    listedPrincipalActivities ≠ [] ∧
    (inThirtyToFiftyPercentBand equityBasisPoints ∨ inThirtyToFiftyPercentBand votingBasisPoints)

/-- Section 6. One-year acquisition routes differ by share percentage and target activities. -/
def temporaryShareAcquisition (facts : HistoricalApplicability)
    (eligibleCooperative legalPersonTarget activitiesExclusivelyCommercialOrIndustrial
      periodNoLongerThanOneYear : Prop) (route : AcquisitionRoute) (sharesBasisPoints : Nat) :
    Prop :=
  facts.permitsUse ∧ eligibleCooperative ∧ eligibleAcquisitionRoute route ∧ legalPersonTarget ∧
    periodNoLongerThanOneYear ∧ 0 < sharesBasisPoints ∧ sharesBasisPoints ≤ 10000 ∧
    (inThirtyToFiftyPercentBand sharesBasisPoints ∨ activitiesExclusivelyCommercialOrIndustrial)

/-- Sections 4–6 allow more than one-third of directors to be elected. -/
def enhancedDirectorElectionNotExcluded (qualifiesUnderSectionFourFiveOrSix : Prop)
    (directors electableDirectors : Nat) : Prop :=
  qualifiesUnderSectionFourFiveOrSix ∧ electableDirectors ≤ directors ∧
    directors < 3 * electableDirectors

/-- Section 7. Exceptions refer to the first paragraph of original Act section 475. -/
def originalControlConditionDisapplied (facts : HistoricalApplicability)
    (holdingAcquiresSecondTierUnderSectionTwo commercialOrIndustrialLegalPerson
      jointVentureAcquisitionUnderSectionFive temporaryAcquisitionUnderSectionSix : Prop) : Prop :=
  facts.permitsUse ∧ (holdingAcquiresSecondTierUnderSectionTwo ∨ commercialOrIndustrialLegalPerson ∨
    jointVentureAcquisitionUnderSectionFive ∨ temporaryAcquisitionUnderSectionSix)

end QuebecLaw.FinancialCooperatives.OriginalShareAcquisition
