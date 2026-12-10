namespace QuebecLaw.FinancialSector.FinalTransitions

def transitionalDuesApply (formerRuleGoverns amountModifiedByRegulation : Prop) : Prop :=
  formerRuleGoverns ∧ ¬ amountModifiedByRegulation

def syndicMayFileLegacyComplaint (securitiesRepresentative coveredOffence : Prop)
    (offenceDate : Nat) : Prop :=
  securitiesRepresentative ∧ coveredOffence ∧ offenceDate < 20040201

def legacyFinancialPlannerTitlePermitted (memberOnSpecifiedRegister agreementInForceOrRenewed
    meetsOrderRequirements compliesWithOrderRules : Prop) (date : Nat) : Prop :=
  memberOnSpecifiedRegister ∧ agreementInForceOrRenewed ∧ meetsOrderRequirements ∧
    compliesWithOrderRules ∧ date ≤ 20040531

inductive LegacyAct where
  | financialServicesCooperatives | distributionOfFinancialProductsAndServices
  | trustCompaniesAndSavingsCompanies | capitalRegionalEtCooperatifDesjardins | securities
  deriving DecidableEq

inductive LegacyAuthority where
  | inspectorGeneral | bureauDesServicesFinanciers | depositInsuranceBoard | securitiesCommission
  deriving DecidableEq

def legacyAuthoritySections : LegacyAct → List String
  | .financialServicesCooperatives => ["131.2", "131.3", "131.4", "131.5", "131.6"]
  | .distributionOfFinancialProductsAndServices =>
      ["59", "81", "103.1", "103.2", "103.3", "186.1", "189.1", "223", "224.1", "336"]
  | .trustCompaniesAndSavingsCompanies =>
      ["153.2", "153.3", "153.4", "153.5", "153.6", "226", "227", "244", "314.1", "315", "351"]
  | .capitalRegionalEtCooperatifDesjardins => ["20"]
  | .securities =>
      ["92", "151.1.1", "168.1.2", "168.1.3", "168.1.4", "195", "236", "273.1",
        "295.2", "331", "331.1", "334"]

def legacyAuthorityForAct : LegacyAct → LegacyAuthority
  | .financialServicesCooperatives | .trustCompaniesAndSavingsCompanies => .inspectorGeneral
  | .distributionOfFinancialProductsAndServices => .bureauDesServicesFinanciers
  | .capitalRegionalEtCooperatifDesjardins => .depositInsuranceBoard
  | .securities => .securitiesCommission

def legacyAuthorityDesignationApplies (act : LegacyAct) (sectionLabel : String)
    (december2002VersionApplies : Prop) (date : Nat) : Prop :=
  sectionLabel ∈ legacyAuthoritySections act ∧ december2002VersionApplies ∧ date < 20040201

def legacyOrganizationMayContinue (listedOrganizationKind recognizedOnTransitionDate
    exemptUnderSection263OnTransitionDate compliesWithPrescribedConditions : Prop) : Prop :=
  listedOrganizationKind ∧ (recognizedOnTransitionDate ∨ exemptUnderSection263OnTransitionDate) ∧
    compliesWithPrescribedConditions

def sections74Through91Apply (recognizedByCommissionBeforeJanuary31_2004 : Prop) : Prop :=
  recognizedByCommissionBeforeJanuary31_2004

def securitiesOrganizationWithinSixMonthContinuation (withinFormerSection351 : Prop)
    (date : Nat) : Prop :=
  withinFormerSection351 ∧ 20040201 ≤ date ∧ date < 20040801

def legacyOfficialTermEnds (listedOffice heldOnJanuary31_2004 : Prop) : Prop :=
  listedOffice ∧ heldOnJanuary31_2004

def legacyOfficialTermEndDate : Nat := 20040201

def legacyOfficialReturnsToPublicService (legacyTermEnds wasPublicServantAtAppointment : Prop) :
    Prop :=
  legacyTermEnds ∧ wasPublicServantAtAppointment

def legacyOfficialContinuesPendingDeterminations (legacyTermEnds
    personallyUndeterminedMattersRemain : Prop) : Prop :=
  legacyTermEnds ∧ personallyUndeterminedMattersRemain

def plannerTrainingRegulationDeemedMadeByAuthority (isOrder1451_2001Regulation : Prop) : Prop :=
  isOrder1451_2001Regulation

def predecessorRegulationContinues (listedEnablingProvision inForceOnJanuary31_2004
    replacedOrRepealedByAuthority : Prop) : Prop :=
  listedEnablingProvision ∧ inForceOnJanuary31_2004 ∧ ¬ replacedOrRepealedByAuthority

def boardTermExtensionDurationYears : Nat := 1

def chamberMayExtendBoardTerm (heldOfficeOnDecember11_2002 extensionInByLaws : Prop) :
    Prop :=
  heldOfficeOnDecember11_2002 ∧ extensionInByLaws

def governmentMayAdoptTransitionalRegulation (expedientForImplementation : Prop)
    (makingDate : Nat) : Prop :=
  expedientForImplementation ∧ makingDate < 20041211

def transitionalRegulationEffectiveDate (gazetteDate : Nat) (expressDate : Option Nat) : Nat :=
  max gazetteDate (expressDate.getD gazetteDate)

def transitionalRegulationMayApplyRetroactively (expressRetroactivity : Prop)
    (proposedDate : Nat) : Prop :=
  expressRetroactivity ∧ 20021211 ≤ proposedDate

def governmentMayOrderTransfer (transfersFinancialRegulationPowersToAuthority
    furthersObjectOfAct : Prop) (orderDate : Nat) : Prop :=
  transfersFinancialRegulationPowersToAuthority ∧ furthersObjectOfAct ∧ orderDate < 20041211

def chargeConsolidatedRevenueFund (neededForActInFiscalYear2002_2003
    withinGovernmentDetermination : Prop) : Prop :=
  neededForActInFiscalYear2002_2003 ∧ withinGovernmentDetermination

inductive ResponsibleMinister where
  | finance
  deriving DecidableEq

def ministerResponsible : ResponsibleMinister := .finance

end QuebecLaw.FinancialSector.FinalTransitions
