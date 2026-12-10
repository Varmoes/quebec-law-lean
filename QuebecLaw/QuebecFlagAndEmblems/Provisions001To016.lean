namespace QuebecLaw.QuebecFlagAndEmblems.Provisions001To016

/-- Independently verify the applicable statutory edition and any delegated instrument. -/
structure Context where
  sectionApplies : Nat → Prop

/-- Section 1. Length and width use the same unit. -/
def flagConformsToStatutoryDescription (c : Context)
    (blueField whiteCross whiteFleurDeLisInEachCanton : Prop) (length width : Nat) : Prop :=
  c.sectionApplies 1 ∧ blueField ∧ whiteCross ∧ whiteFleurDeLisInEachCanton ∧
    0 < width ∧ 2 * length = 3 * width

def quebecFlagIsNationalEmblem (c : Context) : Prop :=
  c.sectionApplies 2

def flagDisplayRequired (c : Context)
    (centralParliamentTower officialEvent placeCaseOrCircumstanceFixedByRegulation : Prop) :
    Prop :=
  c.sectionApplies 2 ∧
    (centralParliamentTower ∨ officialEvent ∨ placeCaseOrCircumstanceFixedByRegulation)

def quebecFlagHasPrecedence (c : Context) (otherFlagOrEmblemCompared : Prop) : Prop :=
  c.sectionApplies 2 ∧ otherFlagOrEmblemCompared

/-- Section 3. The publisher records commencement on November 5, 1999. -/
def isQuebecFlagDay (c : Context) (year month day : Nat) : Prop :=
  c.sectionApplies 3 ∧ 2000 ≤ year ∧ month = 1 ∧ day = 21

def quebecCoatOfArmsEstablishedByGovernment (c : Context) : Prop :=
  c.sectionApplies 4

def governmentMayAuthorizeCoatOfArmsUse (c : Context) (useOfQuebecCoatOfArms : Prop) : Prop :=
  c.sectionApplies 4 ∧ useOfQuebecCoatOfArms

inductive EmblemKind
  | tree
  | flower
  | bird

/-- Section 5. Common names are from the English Act and scientific names
    follow the spelling in both archived editions. -/
def statutoryEmblemNames : EmblemKind → String × String
  | .tree => ("yellow birch", "Betula alleghaniensis")
  | .flower => ("blue flag", "Iris versicolor")
  | .bird => ("snowy owl", "Nyctea scandiaca")

def isNamedStatutoryEmblem (c : Context) (kind : EmblemKind) (common scientific : String) : Prop :=
  c.sectionApplies 5 ∧ statutoryEmblemNames kind = (common, scientific)

inductive RegulationSubject
  | conditionsOfUse
  | manufactureAndReproductionStandards
  | standardizationOfRepresentation

def governmentRegulatoryAuthorityAvailable (c : Context) (_subject : RegulationSubject) : Prop :=
  c.sectionApplies 6

def emblemUseProhibited (c : Context)
    (quebecEmblemUsed falselyImpliesUserStateAuthorityAgencyAuthorizationOrApproval
     falselyImpliesStateOrInstitutionSource : Prop) : Prop :=
  c.sectionApplies 7 ∧ quebecEmblemUsed ∧
    (falselyImpliesUserStateAuthorityAgencyAuthorizationOrApproval ∨
      falselyImpliesStateOrInstitutionSource)

def emblemOffenceFineWithinBounds (c : Context)
    (section7ContraventionEstablished profitAndDamageConsidered : Prop) (fineDollars : Nat) : Prop :=
  c.sectionApplies 8 ∧ section7ContraventionEstablished ∧ profitAndDamageConsidered ∧
    250 ≤ fineDollars ∧ fineDollars ≤ 50000

def historicalArmsRemainStateProperty (c : Context) (armsGrantedMay26_1868 : Prop) : Prop :=
  c.sectionApplies 9 ∧ armsGrantedMay26_1868

/-- Section 11 repeals C-19, s. 318.1. -/
def formerCitiesAndTownsFlagProvisionRepealed (c : Context) : Prop :=
  c.sectionApplies 11

/-- Section 12 repeals C-27.1, art. 146. -/
def formerMunicipalCodeFlagProvisionRepealed (c : Context) : Prop :=
  c.sectionApplies 12

inductive FormerOrder
  | coatOfArmsD13R1
  | flagD13R2
  | flagAndCoatOfArmsUseD13R3

def formerOrderDeemedMadeUnderAct (c : Context) (_order : FormerOrder) : Prop :=
  c.sectionApplies 14

/-- Section 15 assigns the designation to the Government. The particular
    minister occupying the role is verified under the applicable order. -/
def governmentDesignationRequired (c : Context) : Prop :=
  c.sectionApplies 15

end QuebecLaw.QuebecFlagAndEmblems.Provisions001To016
