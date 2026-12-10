namespace QuebecLaw.FinancialDistribution.HistoricalSecuritiesEthics

inductive DealerRepresentative
  | mutualFund | scholarshipPlan | other
  deriving DecidableEq

/-- The identification note preserves sections 2–20 as they read on 27 September 2009.
Assess equivalent rules for the representative's own category under Securities Act section 331.1. -/
def retainedApplication (sectionNumber : Nat) (category : DealerRepresentative)
    (registeredUnderSecuritiesActTitleV equivalentRulesDeterminedForCategory verifiedSavedText :
      Prop) : Prop :=
  2 ≤ sectionNumber ∧ sectionNumber ≤ 20 ∧ category ≠ .other ∧
    registeredUnderSecuritiesActTitleV ∧ ¬ equivalentRulesDeterminedForCategory ∧ verifiedSavedText

/-- Verify case-specific historical applicability. For the savings rule, verify that the
modeled rule reflects the text as it read on 27 September 2009. -/
structure HistoricalScope where
  editionApplies : Prop

def loyalty2 (scope : HistoricalScope)
    (loyal tradeForClient prioritizesClientInterest : Prop) : Prop :=
  scope.editionApplies ∧ (loyal ∧ (tradeForClient → prioritizesClientInterest))

def clientInquiry3 (scope : HistoricalScope)
    (diligentProfessionalEffort coversSituationAndGoals describesSituationAndDevelopments : Prop) : Prop :=
  scope.editionApplies ∧ (diligentProfessionalEffort ∧ coversSituationAndGoals ∧ describesSituationAndDevelopments)

def recommendationBasis4 (scope : HistoricalScope)
    (inDepthAnalysisOfClientData inDepthAnalysisOfTrade : Prop) : Prop :=
  scope.editionApplies ∧ (inDepthAnalysisOfClientData ∧ inDepthAnalysisOfTrade)

def warningRequired5 (scope : HistoricalScope)
    (unsolicitedOrder appearsIncompatibleWithSituation : Prop) : Prop :=
  scope.editionApplies ∧ (unsolicitedOrder ∧ appearsIncompatibleWithSituation)

def capitalUse6 (scope : HistoricalScope)
    (remainsExclusiveClientProperty usedForClientAuthorizedTradesOnly : Prop) : Prop :=
  scope.editionApplies ∧ (remainsExclusiveClientProperty ∧ usedForClientAuthorizedTradesOnly)

def investmentInformation7 (scope : HistoricalScope)
    (reasonableStepsForAccuracy reasonableStepsForCompleteness : Prop) : Prop :=
  scope.editionApplies ∧ (reasonableStepsForAccuracy ∧ reasonableStepsForCompleteness)

def disclosureBar8 (scope : HistoricalScope)
    (clientTradeOrAccountInformation clientPermission exemptedByLaw competentCourtOrderExempts : Prop) : Prop :=
  scope.editionApplies ∧ (clientTradeOrAccountInformation ∧ ¬ (clientPermission ∨ exemptedByLaw ∨ competentCourtOrderExempts))

def orderInformationBar9 (scope : HistoricalScope)
    (clientOrderInformation disclosedOrUsedForOwnOrOtherClientTrade : Prop) : Prop :=
  scope.editionApplies ∧ (clientOrderInformation ∧ disclosedOrUsedForOwnOrOtherClientTrade)

def businessMethods10 (scope : HistoricalScope)
    (solicitationAndBusinessMethodsInspireRespectAndConfidence : Prop) : Prop :=
  scope.editionApplies ∧ (solicitationAndBusinessMethodsInspireRespectAndConfidence)

def executionGate11 (scope : HistoricalScope)
    (clientAuthorizedRepresentative : Prop) : Prop :=
  scope.editionApplies ∧ (clientAuthorizedRepresentative)

def traderQualification12 (scope : HistoricalScope)
    (tradeRequestedByClient traderAuthorizedByLaw : Prop) : Prop :=
  scope.editionApplies ∧ (tradeRequestedByClient ∧ traderAuthorizedByLaw)

def firmConsiderations13 (scope : HistoricalScope)
    (considersFinancialIntegrity considersFirmResponsibilities : Prop) : Prop :=
  scope.editionApplies ∧ (considersFinancialIntegrity ∧ considersFirmResponsibilities)

def professionalConduct14 (scope : HistoricalScope)
    (responsible respectful honestAndPrincipled skilled : Prop) : Prop :=
  scope.editionApplies ∧ (responsible ∧ respectful ∧ honestAndPrincipled ∧ skilled)

def educationRequirement15 (scope : HistoricalScope)
    (requirementInApplicableEditionSatisfied : Prop) : Prop :=
  scope.editionApplies ∧ (requirementInApplicableEditionSatisfied)

def governingRequirements16 (scope : HistoricalScope)
    (compliesWithLaw compliesWithFirmGoverningBody : Prop) : Prop :=
  scope.editionApplies ∧ (compliesWithLaw ∧ compliesWithFirmGoverningBody)

def privilegedInformationBar17 (scope : HistoricalScope)
    (privilegedOrConfidentialInformationFromCoveredSource disclosedOrUsedToTrade : Prop) : Prop :=
  scope.editionApplies ∧ (privilegedOrConfidentialInformationFromCoveredSource ∧ disclosedOrUsedToTrade)

def misrepresentationBar18 (scope : HistoricalScope)
    (falseDeclarationAboutSkillOrOwnOrFirmServiceEffectiveness : Prop) : Prop :=
  scope.editionApplies ∧ (falseDeclarationAboutSkillOrOwnOrFirmServiceEffectiveness)

def clientInformation19 (scope : HistoricalScope)
    (objective complete includesRequestedAndInvestmentStatusAndTradeInformation : Prop) : Prop :=
  scope.editionApplies ∧ (objective ∧ complete ∧ includesRequestedAndInvestmentStatusAndTradeInformation)

def enforcementCooperation20 (scope : HistoricalScope)
    (authorizedEnforcer collaborated respondedWithoutDelay : Prop) : Prop :=
  scope.editionApplies ∧ (authorizedEnforcer ∧ collaborated ∧ respondedWithoutDelay)

end QuebecLaw.FinancialDistribution.HistoricalSecuritiesEthics
