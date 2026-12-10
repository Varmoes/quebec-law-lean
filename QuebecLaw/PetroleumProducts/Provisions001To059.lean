namespace QuebecLaw.PetroleumProducts.Provisions001To059

/-- Applicability to an event depends on independent verification of the provision version. -/
def archivedEditionApplies (verifiedApplicableVersion : Prop) : Prop := verifiedApplicableVersion

/-- Section 1. Objects expressly identified in the Act. -/
inductive ActObject where
  | supplyContinuityAndSecurity | productQualityAndImpactReduction | salePriceControl
  deriving DecidableEq

def actObjects : List ActObject :=
  [.supplyContinuityAndSecurity, .productQualityAndImpactReduction, .salePriceControl]

/-- Section 2. Explicit classes and the delegated inclusion of other mixtures. -/
inductive ProductClass where
  | gasoline | diesel | biodiesel | fuelEthanol | heatingOil | otherLiquidHydrocarbonMixture
  deriving DecidableEq

def includedPetroleumProduct (applicableEdition : Prop) (product : ProductClass)
    (designatedByGovernmentRegulation : Prop) : Prop :=
  applicableEdition ∧
    (product = .otherLiquidHydrocarbonMixture → designatedByGovernmentRegulation)

/-- Section 3. Binding effect extends to the Government, departments and State mandataries. -/
def governmentEntityBound (applicableEdition government department stateMandataryBody : Prop) :
    Prop :=
  applicableEdition ∧ (government ∨ department ∨ stateMandataryBody)

/-- Section 4. Standards are assessed for normal conditions and intended use. -/
def manufactureAndDistributionComplies (applicableEdition isPetroleumProduct
    manufacturedOrDistributed satisfactoryPerformanceUnderNormalIntendedUse
    minimizesNegativeImpactsOnPersonsPropertyAndEnvironment : Prop) : Prop :=
  (applicableEdition ∧ isPetroleumProduct ∧ manufacturedOrDistributed) →
    satisfactoryPerformanceUnderNormalIntendedUse ∧
    minimizesNegativeImpactsOnPersonsPropertyAndEnvironment

/-- Section 5. The duty covers manufacture, distribution and sale. -/
def productStandardsComplianceRequired (applicableEdition isPetroleumProduct manufactured
    distributed sold : Prop) : Prop :=
  applicableEdition ∧ isPetroleumProduct ∧ (manufactured ∨ distributed ∨ sold)

/-- Section 5. The credit mechanism is prescribed by regulation subject to government terms. -/
def creditMechanismRouteAuthorized (applicableEdition governmentPrescribesByRegulation
    promotesComplianceWithRegulatoryStandardsAndSpecifications : Prop) : Prop :=
  applicableEdition ∧ governmentPrescribesByRegulation ∧
    promotesComplianceWithRegulatoryStandardsAndSpecifications

/-- Section 5. Special requirements for environmental impacts and renewable fuel integration. -/
def environmentalRenewableFuelRegulationPrerequisiteMet (applicableEdition
    coveredEnvironmentalAndRenewableIntegrationStandards
    jointRecommendationOfResponsibleMinisters : Prop) : Prop :=
  (applicableEdition ∧ coveredEnvironmentalAndRenewableIntegrationStandards) →
    jointRecommendationOfResponsibleMinisters

/-- Section 15. The rule reaches part of a petroleum-product manufacturing plant. -/
def plantDemolitionComplies (applicableEdition demolishingAllOrPartOfCoveredPlant
    priorMinisterialAuthorization ministerialConditionsMetIfAny : Prop) : Prop :=
  (applicableEdition ∧ demolishingAllOrPartOfCoveredPlant) →
    priorMinisterialAuthorization ∧ ministerialConditionsMetIfAny

end QuebecLaw.PetroleumProducts.Provisions001To059
