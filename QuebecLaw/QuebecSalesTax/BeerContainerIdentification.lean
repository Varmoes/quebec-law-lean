namespace QuebecLaw.QuebecSalesTax.BeerContainerIdentification

def caseInscriptionRequired (applies habituallySellsAndDeliversInCases casesIdentifyContents : Prop) : Prop :=
  applies ∧ habituallySellsAndDeliversInCases ∧ casesIdentifyContents

def caseInscription : String := "QUÉBEC DROITS ACQUITTÉS"

structure CaseMarking where
  firstLinePoints : Nat
  secondLinePoints : Nat
  borderPoints : Nat
  minimumWidthMm : Nat
  minimumHeightMm : Nat
  bothEndsRequired : Bool
  deriving DecidableEq

/-- Sections 2–4, in points and millimetres. All three require Helvetica bold. -/
def caseMarking (reusable : Bool) (beerCount : Nat) : CaseMarking :=
  if !reusable && 24 ≤ beerCount then
    ⟨60, 60, 4, 220, 50, true⟩
  else if !reusable && 12 ≤ beerCount then
    ⟨40, 40, 4, 130, 30, true⟩
  else
    ⟨24, 16, 2, 60, 15, false⟩

inductive ResponsibleParty where
  | producer | saq
  deriving DecidableEq

/-- Sections 5 and 6, subject to the independently verified sales facts. -/
def responsibleParty (soldBySAQ : Bool) : ResponsibleParty :=
  if soldBySAQ then .saq else .producer

def identificationRequired (applies : Prop) (soldBySAQ : Bool) (party : ResponsibleParty) : Prop :=
  applies ∧ responsibleParty soldBySAQ = party

/-- Section 7. Border thickness is represented in half-points. -/
def mainLabelMarkComplies
    (applies correctUppercaseHelveticaBoldText blackOnOpaqueWhite : Prop)
    (typePoints borderHalfPoints widthMm heightMm : Nat) : Prop :=
  applies ∧ correctUppercaseHelveticaBoldText ∧ blackOnOpaqueWhite ∧
    typePoints = 9 ∧ borderHalfPoints = 3 ∧ 50 ≤ widthMm ∧ 5 ≤ heightMm

/-- Section 8. The mark's graphic itself requires separate source verification. -/
def inkJetDimensions (letterWidthPoints squareWidthPoints heightPoints totalWidthMm : Nat) : Prop :=
  10 ≤ letterWidthPoints ∧ 5 ≤ squareWidthPoints ∧ 7 ≤ heightPoints ∧ 30 ≤ totalWidthMm

def inkJetMarkComplies (applies contrastingInkJetUppercaseMark : Prop)
    (letterWidthPoints squareWidthPoints heightPoints totalWidthMm : Nat) : Prop :=
  applies ∧ contrastingInkJetUppercaseMark ∧
    inkJetDimensions letterWidthPoints squareWidthPoints heightPoints totalWidthMm

/-- Section 9. Label obstruction is a verified exception to the two specified positions. -/
def bottleGlassPlacement (applies directlyOnGlass labelPrecludesPosition : Prop)
    (capacityMl heightFromBottomMm : Nat) : Prop :=
  applies ∧ directlyOnGlass ∧
    (capacityMl = 341 → labelPrecludesPosition ∨ (115 ≤ heightFromBottomMm ∧ heightFromBottomMm ≤ 130)) ∧
    (capacityMl = 625 → labelPrecludesPosition ∨ (155 ≤ heightFromBottomMm ∧ heightFromBottomMm ≤ 170))

def alternateMainLabelPlacement (applies printedWithOtherInformation correctGraphic : Prop)
    (letterWidthPoints squareWidthPoints heightPoints totalWidthMm : Nat) : Prop :=
  applies ∧ printedWithOtherInformation ∧ correctGraphic ∧
    inkJetDimensions letterWidthPoints squareWidthPoints heightPoints totalWidthMm

def laserMarkComplies (applies contrastingUppercaseHelveticaLaserMark : Prop)
    (typePoints widthMm heightMm : Nat) : Prop :=
  applies ∧ contrastingUppercaseHelveticaLaserMark ∧ typePoints = 5 ∧ 5 ≤ widthMm ∧ 5 ≤ heightMm

def stampDimensions (paperPounds backingPounds widthMm heightMm : Nat) : Prop :=
  37 ≤ paperPounds ∧ 40 ≤ backingPounds ∧ widthMm = 20 ∧ heightMm = 15

structure StampFacts where
  paperPounds : Nat
  backingPounds : Nat
  widthMm : Nat
  heightMm : Nat
  matteWhitePaper : Prop
  pregluedWithRH1OrEquivalent : Prop
  entireSurfaceAdheresDirectly : Prop
  adhesiveWithstandsDistribution : Prop
  redPrescribedInscription : Prop
  firstLineHelveticaBold12Point : Prop
  secondLineHelveticaCondensedBold7Point : Prop
  interveningBlackVendorRegistrationNumber : Prop
  dottedCruciformCutPreventsIntactRemoval : Prop

/-- Section 12, ordinary stamp route. Section 13's SAQ option is modeled separately. -/
def ordinaryStampComplies (applies : Prop) (stamp : StampFacts) : Prop :=
  applies ∧ stampDimensions stamp.paperPounds stamp.backingPounds stamp.widthMm stamp.heightMm ∧
    stamp.matteWhitePaper ∧ stamp.pregluedWithRH1OrEquivalent ∧
    stamp.entireSurfaceAdheresDirectly ∧ stamp.adhesiveWithstandsDistribution ∧
    stamp.redPrescribedInscription ∧ stamp.firstLineHelveticaBold12Point ∧
    stamp.secondLineHelveticaCondensedBold7Point ∧
    stamp.interveningBlackVendorRegistrationNumber ∧ stamp.dottedCruciformCutPreventsIntactRemoval

def saqMayUseStatutoryStamp (applies soldBySAQ isStampUnderAlcoholicBeverageOffencesAct : Prop) : Prop :=
  applies ∧ soldBySAQ ∧ isStampUnderAlcoholicBeverageOffencesAct

def ministerStampApprovalRequired (applies ordinaryStamp : Prop) : Prop :=
  applies ∧ ordinaryStamp

def ministerMustApproveStamp (applies ordinaryStamp satisfiesSectionTwelve : Prop) : Prop :=
  ministerStampApprovalRequired applies ordinaryStamp ∧ satisfiesSectionTwelve

def normalPositionVisibilityRequired (applies inscriptionRequired containerIsCan : Prop) : Prop :=
  applies ∧ inscriptionRequired ∧ ¬ containerIsCan

end QuebecLaw.QuebecSalesTax.BeerContainerIdentification
