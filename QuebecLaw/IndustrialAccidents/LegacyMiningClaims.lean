namespace QuebecLaw.IndustrialAccidents.LegacyMiningClaims

/-- Claims classified by filing authority. The filing date uses YYYYMMDD for a valid civil date. -/
inductive MiningClaim where
  | underFormerIndemnitiesAct (filingDate : Nat)
  | underSection576FirstParagraph
  | other

/-- Section 506 preserves the legacy regime for either specified claim class. -/
def legacyProcessingApplies : MiningClaim → Bool
  | .underFormerIndemnitiesAct filingDate => filingDate < 19850819
  | .underSection576FirstParagraph => true
  | .other => false

inductive ProcessingLaw where
  | formerMiningIndemnitiesAct
  | workersCompensationActAsAmendedBy479To483
  | workersCompensationRegulations
  deriving DecidableEq

def preservedProcessingLaws (claim : MiningClaim) : List ProcessingLaw :=
  if legacyProcessingApplies claim then
    [.formerMiningIndemnitiesAct, .workersCompensationActAsAmendedBy479To483,
      .workersCompensationRegulations]
  else []

inductive LegacyReference where
  | wholeAct
  | provision (identifier : String)
  deriving DecidableEq

inductive ReferenceEffect where
  | section506Preservation
  | currentAct
  | correspondingProvision (identifier : String)
  | correspondencePending (formerIdentifier : String)
  deriving DecidableEq

/-- Section 505 redirects covered references to I-7, subject to the section 506 exception.
The correspondence supplied for a specific provision is a classified external fact. -/
def redirectMiningIndemnitiesReference (claimContext : MiningClaim) (reference : LegacyReference)
    (correspondence : String → Option String) : ReferenceEffect :=
  if legacyProcessingApplies claimContext then .section506Preservation
  else match reference with
    | .wholeAct => .currentAct
    | .provision formerId =>
      match correspondence formerId with
      | some currentId => .correspondingProvision currentId
      | none => .correspondencePending formerId

end QuebecLaw.IndustrialAccidents.LegacyMiningClaims
