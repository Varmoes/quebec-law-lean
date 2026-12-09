namespace QuebecLaw.Successions

def article652CreditorsMayChallengeRenunciation
    (claimantIsCreditorOfRenouncingSuccessor renunciationPrejudicesClaimantRights
      withinOneYear : Bool) : Bool :=
  claimantIsCreditorOfRenouncingSuccessor && renunciationPrejudicesClaimantRights && withinOneYear

structure CreditorSuccessionAcceptanceEffect where
  creditorBenefitCeiling : Nat
  successorBenefits : Bool
  deriving Repr, DecidableEq

/-- Assumes the creditor has validly accepted in the renouncing debtor's place. -/
def article652CreditorsAcceptanceEffect (claimAmount : Nat) : CreditorSuccessionAcceptanceEffect :=
  ⟨claimAmount, false⟩

inductive IntestateDevolutionRoute where
  | governedByTestamentaryDisposition
  | eligibleSurvivingSpouseAndRelativesUnderStatutoryOrder
  | fallsToStateForWantOfHeir
  deriving Repr, DecidableEq

/-- Applied to the part of the succession for which the testamentary status is known. -/
def article653DevolutionRoute (testamentaryProvisionGoverns qualifyingHeirExists : Bool) :
    IntestateDevolutionRoute :=
  if testamentaryProvisionGoverns then .governedByTestamentaryDisposition
  else if qualifyingHeirExists then .eligibleSurvivingSpouseAndRelativesUnderStatutoryOrder
  else .fallsToStateForWantOfHeir

inductive SurvivingSpouseRelationship where
  | marriage
  | civilUnion
  | parentalUnion
  | other
  deriving Repr, DecidableEq

def article653CoveredSpouseRelationship (relationship : SurvivingSpouseRelationship) : Bool :=
  relationship != .other

def article654SpouseHeirshipNotDependentOnRenunciation
    (relationship : SurvivingSpouseRelationship) : Bool :=
  article653CoveredSpouseRelationship relationship

inductive StatutoryKinshipBasis where
  | birthFiliation
  | adoptiveFiliation
  | other
  deriving Repr, DecidableEq

def article655KinshipBasedOnFiliation (basis : StatutoryKinshipBasis) : Bool :=
  basis != .other

inductive SuccessionKinshipDistance where
  | direct (generationsBetweenSuccessorAndDeceased : Nat)
  | collateral (generationsFromSuccessorToCommonAncestor generationsFromAncestorToDeceased : Nat)
  deriving Repr, DecidableEq

/-- Each generation counts one degree under article 656. The two branches implement
articles 657 and 659 for the direct and collateral lines respectively. -/
def SuccessionKinshipDistance.degrees : SuccessionKinshipDistance → Nat
  | .direct generations => generations
  | .collateral up down => up + down

inductive SuccessionDirectLineDirection where
  | descentToDescendants
  | ascentToAncestors
  deriving Repr, DecidableEq

def article658DirectLineDirection (towardDescendants : Bool) : SuccessionDirectLineDirection :=
  if towardDescendants then .descentToDescendants else .ascentToAncestors

def article658_1FirstDegreeDescendantTreatment (childBornAsResultOfProvedSexualAssault
    successionIsOfPerpetratorOrPerpetratorsRelative : Bool) : Bool :=
  childBornAsResultOfProvedSexualAssault && successionIsOfPerpetratorOrPerpetratorsRelative

/-- A judgment recognizing the assault is one statutory means of proof. -/
def article658_1JudgmentIsRecognizedMeansOfProof (judgmentRecognizesAssault : Bool) : Bool :=
  judgmentRecognizesAssault

def article658_2CourtMayOrderAnalysis (forArticle658_1 assaultProved : Bool) : Bool :=
  forArticle658_1 && assaultProved

structure SuccessionAnalysisOrderConditions where
  respectsIntegrityOrBodyAsFarAsPossible : Bool
  natureDateAndPlaceSpecified : Bool
  expertIdentified : Bool
  sampleUseSpecified : Bool
  confidentialityOfResultsAddressed : Bool
  deriving Repr

def SuccessionAnalysisOrderConditions.article658_2MeetsModeledRequirements
    (facts : SuccessionAnalysisOrderConditions) : Bool :=
  facts.respectsIntegrityOrBodyAsFarAsPossible && facts.natureDateAndPlaceSpecified &&
    facts.expertIdentified && facts.sampleUseSpecified && facts.confidentialityOfResultsAddressed

def article658_2CourtMayDrawNegativePresumption
    (analysisOrderedByCourt unjustifiedRefusalToSubmit : Bool) : Bool :=
  analysisOrderedByCourt && unjustifiedRefusalToSubmit

inductive SuccessionRepresentationGround where
  | ascendantDiedBeforeDeceased
  | ascendantDiedAtSameTimeAsDeceased
  | ascendantUnworthy
  | other
  deriving Repr, DecidableEq

/-- Tests the definition in article 660. Further limits on representation apply separately. -/
def article660RepresentationGroundMet
    (claimantIsRelative ascendantIsCloserRelativeAndWouldHaveInherited : Bool)
    (ground : SuccessionRepresentationGround) : Bool :=
  claimantIsRelative && ascendantIsCloserRelativeAndWouldHaveInherited && ground != .other

end QuebecLaw.Successions
