namespace QuebecLaw.Successions

inductive Article661DirectLineConfiguration where
  | descendantsOfRepresentedChildCompeteWithChildren
  | allChildrenPredeceasedOrUnworthy
  deriving Repr, DecidableEq

/-- No depth ceiling applies. The supplied configuration assumes that the
general requirements for representation are otherwise met. -/
def article661RepresentationPermitted (_configuration : Article661DirectLineConfiguration)
    (representingDescendantDepth : Nat) : Bool :=
  decide (2 ≤ representingDescendantDepth)

def article662NearerAscendantExcludes (sameAscendingLine : Bool)
    (nearerDegree moreDistantDegree : Nat) : Bool :=
  sameAscendingLine && decide (nearerDegree < moreDistantDegree)

def article662RepresentationForAscendantPermitted : Bool :=
  false

inductive Article663CollateralClass where
  | privileged
  | ordinary
  deriving Repr, DecidableEq

def article663RepresentationDepthQualifies (collateralClass : Article663CollateralClass)
    (degreesFromDeceasedSibling : Nat) : Bool :=
  match collateralClass with
  | .privileged => degreesFromDeceasedSibling == 1
  | .ordinary => decide (1 < degreesFromDeceasedSibling)

def article664RenunciationAllowsRepresentation (representedPersonRenouncedThisSuccession
    _representativeRenouncedRepresentedPersonsSuccession : Bool) : Bool :=
  !representedPersonRenouncedThisSuccession

structure SuccessionFraction where
  numerator : Nat
  denominator : Nat
  deriving Repr, DecidableEq

/-- Each count is the number of eligible roots or branches at that subdivision.
The last count is the number of eligible heads in the selected terminal branch.
The root and all branch shares must already be determined to be distributable. -/
def article665ShareAlongRootPath (rootAndBranchCounts : List Nat)
    (terminalHeads : Nat) : Option SuccessionFraction :=
  let denominator := rootAndBranchCounts.foldl (· * ·) terminalHeads
  if rootAndBranchCounts.isEmpty || denominator == 0 then none
  else some ⟨1, denominator⟩

structure Article666SpouseDescendantShares where
  spouse : SuccessionFraction
  descendants : SuccessionFraction
  deriving Repr, DecidableEq

def article666Shares (survivingSpouseAndDescendants : Bool) :
    Option Article666SpouseDescendantShares :=
  if survivingSpouseAndDescendants then some ⟨⟨1, 3⟩, ⟨2, 3⟩⟩ else none

def article667DescendantsShare (descendantsSurvive noQualifyingSpouse : Bool) :
    Option SuccessionFraction :=
  if descendantsSurvive && noQualifyingSpouse then some ⟨1, 1⟩ else none

inductive Article668Method where
  | perHead
  | byRoots
  deriving Repr, DecidableEq

def article668PartitionMethod (representation allInSameDegreeAndCalledInOwnRight : Bool) :
    Option Article668Method :=
  if representation then some .byRoots
  else if allInSameDegreeAndCalledInOwnRight then some .perHead
  else none

def article669CloserDescendantExcludes (representation : Bool)
    (closerDegree moreDistantDegree : Nat) : Bool :=
  !representation && decide (closerDegree < moreDistantDegree)

inductive Article670Relationship where
  | parent
  | sibling
  | descendantOfSibling (degreeFromSibling : Nat)
  | other
  deriving Repr, DecidableEq

inductive Article670Classification where
  | privilegedAscendant
  | privilegedCollateral
  deriving Repr, DecidableEq

def article670PrivilegedClass : Article670Relationship → Option Article670Classification
  | .parent => some .privilegedAscendant
  | .sibling | .descendantOfSibling 1 => some .privilegedCollateral
  | .descendantOfSibling _ | .other => none

end QuebecLaw.Successions
