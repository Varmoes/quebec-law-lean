namespace QuebecLaw.Obligations

def article2231ContinuationPermitted (constitutedForSpecifiedTerm allPartnersConsent : Bool) :
    Bool :=
  constitutedForSpecifiedTerm && allPartnersConsent

/-- Elapsed days are measured from the combination of all shares in one partner's hands. -/
def article2232ConcentrationDoesNotDissolve
    (allSharesUnitedInOnePartner anotherPartnerJoined : Bool) (elapsedDays : Nat) : Bool :=
  allSharesUnitedInOnePartner && anotherPartnerJoined && decide (elapsedDays ≤ 120)

/-- Applies to a partner acting for the partnership after dissolution. -/
def article2233PartnerPowerRetained (actNecessaryConsequenceOfPendingDealings : Bool) : Bool :=
  actNecessaryConsequenceOfPendingDealings

def article2233OrdinaryCourseActBinds
    (ordinaryCourse partnerUnawareOfDissolution partnerInGoodFaith : Bool) : Bool :=
  ordinaryCourse && partnerUnawareOfDissolution && partnerInGoodFaith

def article2234ThirdPersonRightsPreserved
    (contractsAfterDissolution withPartnerOrMandataryOnPartnershipsBehalf
      thirdPersonInGoodFaith : Bool) : Bool :=
  contractsAfterDissolution && withPartnerOrMandataryOnPartnershipsBehalf &&
    thirdPersonInGoodFaith

inductive PartnershipLiquidationRequirement where
  | adaptedCivilCodeArticles358To364
  | requiredNoticeFiledUnderLegalPublicityAct
  deriving Repr, DecidableEq

def article2235LiquidationRequirements : List PartnershipLiquidationRequirement :=
  [.adaptedCivilCodeArticles358To364, .requiredNoticeFiledUnderLegalPublicityAct]

inductive LimitedPartnershipRole where
  | generalPartner
  | specialPartner
  deriving Repr, DecidableEq

def article2236HasRequiredPartnerRoles (generalPartners specialPartners : Nat) : Bool :=
  decide (0 < generalPartners ∧ 0 < specialPartners)

def LimitedPartnershipRole.article2236MayAdministerAndBind : LimitedPartnershipRole → Bool
  | .generalPartner => true
  | .specialPartner => false

def LimitedPartnershipRole.article2236ContributionRequired : LimitedPartnershipRole → Bool
  | .specialPartner => true
  | .generalPartner => false

inductive LimitedPartnershipFinancing where
  | publicOfferingToEstablishCommonStock
  | publicOfferingToIncreaseCommonStock
  | publicOfferingForOtherPurpose
  | issueNegotiableInstruments
  deriving Repr, DecidableEq

/-- Identifies the methods authorized under this article, subject to applicable securities law. -/
def article2237FinancingCovered : LimitedPartnershipFinancing → Bool
  | .publicOfferingForOtherPurpose => false
  | _ => true

def article2237ThirdPersonBecomesSpecialPartner (undertakesContribution : Bool) : Bool :=
  undertakesContribution

inductive GeneralPartnerRoleRequirement where
  | powersRightsAndObligationsOfGeneralPartnershipPartners
  | renderAccountToSpecialPartners
  | fullAdministrationObligationsTowardSpecialPartners
  deriving Repr, DecidableEq

def article2238GeneralPartnerRequirements : List GeneralPartnerRoleRequirement :=
  [.powersRightsAndObligationsOfGeneralPartnershipPartners, .renderAccountToSpecialPartners,
    .fullAdministrationObligationsTowardSpecialPartners]

def article2238RestrictionInopposable
    (clauseRestrictsGeneralPartnerPowers thirdPersonInGoodFaith : Bool) : Bool :=
  clauseRestrictsGeneralPartnerPowers && thirdPersonInGoodFaith

structure LimitedPartnershipRegisterFacts where
  generalPartnersKeepRegister : Bool
  keptAtPrincipalEstablishment : Bool
  eachSpecialPartnersNameAndDomicile : Bool
  allInformationOnSpecialPartnersContributions : Bool
  deriving Repr

def LimitedPartnershipRegisterFacts.article2239MeetsRequirement
    (facts : LimitedPartnershipRegisterFacts) : Bool :=
  facts.generalPartnersKeepRegister && facts.keptAtPrincipalEstablishment &&
    facts.eachSpecialPartnersNameAndDomicile && facts.allInformationOnSpecialPartnersContributions

inductive SpecialPartnerPropertyContributionTiming where
  | establishmentOfCommonStock
  | additionalCommonStockContribution
  | other
  deriving Repr, DecidableEq

def article2240PropertyContributionTimingCovered
    (moneyOrOtherProperty : Bool) (timing : SpecialPartnerPropertyContributionTiming) : Bool :=
  moneyOrOtherProperty && timing != .other

def article2240SpecialPartnerBearsLossRisk
    (agreedContributionLostBySuperiorForce alreadyDelivered : Bool) : Bool :=
  agreedContributionLostBySuperiorForce && !alreadyDelivered

end QuebecLaw.Obligations
