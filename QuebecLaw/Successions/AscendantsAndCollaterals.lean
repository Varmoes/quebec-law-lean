namespace QuebecLaw.Successions

/-- Class shares in sixths of the succession. Further distribution within classes is separate. -/
structure PrivilegedClassShares where
  survivingSpouse : Nat
  privilegedAscendants : Nat
  privilegedCollaterals : Nat
  deriving DecidableEq, Repr

def article671_survivingSpouseShares
    (survivingSpouse hasDescendants hasPrivilegedAscendants hasPrivilegedCollaterals : Bool) :
    Option PrivilegedClassShares :=
  if survivingSpouse && !hasDescendants && !hasPrivilegedAscendants && !hasPrivilegedCollaterals then
    some ⟨6, 0, 0⟩
  else none

def article672_spouseAndPrivilegedAscendantsShares
    (survivingSpouse hasDescendants hasPrivilegedAscendants : Bool) : Option PrivilegedClassShares :=
  if survivingSpouse && !hasDescendants && hasPrivilegedAscendants then some ⟨4, 2, 0⟩ else none

def article673_spouseAndPrivilegedCollateralsShares
    (survivingSpouse hasDescendants hasPrivilegedAscendants hasPrivilegedCollaterals : Bool) :
    Option PrivilegedClassShares :=
  if survivingSpouse && !hasDescendants && !hasPrivilegedAscendants && hasPrivilegedCollaterals then
    some ⟨4, 0, 2⟩
  else none

def article674_privilegedClassSharesWithoutSpouse
    (survivingSpouse hasDescendants hasPrivilegedAscendants hasPrivilegedCollaterals : Bool) :
    Option PrivilegedClassShares :=
  if survivingSpouse || hasDescendants then none
  else match hasPrivilegedAscendants, hasPrivilegedCollaterals with
    | true, true => some ⟨0, 3, 3⟩
    | true, false => some ⟨0, 6, 0⟩
    | false, true => some ⟨0, 0, 6⟩
    | false, false => none

/-- The eligible ascendants divide the class share equally. Multiplication expresses the
proportion without choosing a currency or a rounding rule. -/
def article675_eligibleAscendantShare (eligible : Prop)
    (eligibleCount classShare personalShare : Nat) : Prop :=
  eligible ∧ 0 < eligibleCount ∧ eligibleCount * personalShare = classShare

inductive KinshipLine where
  | firstParent | secondParent
  deriving DecidableEq, Repr

inductive PrivilegedCollateralKinship where
  | fullyRelated | halfRelated (line : KinshipLine)
  deriving DecidableEq, Repr

def article676_partakesInLine (kinship : PrivilegedCollateralKinship) (line : KinshipLine) : Prop :=
  match kinship with
  | .fullyRelated => True
  | .halfRelated ownLine => ownLine = line

inductive PrivilegedCollateralDistribution where
  | equalOrByRoots | splitEquallyBetweenParentLines | singleLine
  deriving DecidableEq, Repr

def article676_distributionMode
    (allInheritingCollateralsFullyRelated privilegedCollateralsInOneLineOnly : Bool) :
    PrivilegedCollateralDistribution :=
  if allInheritingCollateralsFullyRelated then .equalOrByRoots
  else if privilegedCollateralsInOneLineOnly then .singleLine
  else .splitEquallyBetweenParentLines

def article676_singleLineExcludesOtherLine
    (privilegedCollateralsInOneLineOnly otherLineAscendantOrOrdinaryCollateral : Prop) : Prop :=
  privilegedCollateralsInOneLineOnly ∧ otherLineAscendantOrOrdinaryCollateral

def article677_ordinaryClassesMayBeCalled
    (survivingSpouse hasDescendants hasPrivilegedAscendants hasPrivilegedCollaterals : Prop) :
    Prop :=
  ¬ survivingSpouse ∧ ¬ hasDescendants ∧ ¬ hasPrivilegedAscendants ∧ ¬ hasPrivilegedCollaterals

/-- Shares in halves for the ordinary succession under article 678. -/
structure OrdinaryClassShares where
  descendantsOfPrivilegedCollaterals : Nat
  ascendantsAndOtherCollaterals : Nat
  deriving DecidableEq, Repr

def article678_ordinaryClassShares (hasDescendantsOfPrivilegedCollaterals
    hasAscendantsOrOtherCollaterals : Bool) : Option OrdinaryClassShares :=
  match hasDescendantsOfPrivilegedCollaterals, hasAscendantsOrOtherCollaterals with
  | true, true => some ⟨1, 1⟩
  | true, false => some ⟨2, 0⟩
  | false, true => some ⟨0, 2⟩
  | false, false => none

def article679_equalLineShares (classShare firstLineShare secondLineShare : Nat) : Prop :=
  firstLineShare = secondLineShare ∧ firstLineShare + secondLineShare = classShare

def article679_shareByHeads (inheritsInLine : Prop)
    (qualifiedHeads lineShare personalShare : Nat) : Prop :=
  inheritsInLine ∧ 0 < qualifiedHeads ∧ qualifiedHeads * personalShare = lineShare

def article680_secondDegreeAscendantTakesLineShare (eligibleAscendantInSecondDegree : Prop)
    (lineShare ascendantShare : Nat) : Prop :=
  eligibleAscendantInSecondDegree ∧ ascendantShare = lineShare

/-- A qualifying collateral's degree is compared only to eligible descendants of the same
second-degree ascendant in this line. -/
def article680_ordinaryCollateralMayTake {Person : Type} (hasSecondDegreeAscendant : Prop)
    (eligibleOrdinaryCollateralDescendedFromAscendant : Person → Prop)
    (kinshipDegree : Person → Nat) (claimant : Person) : Prop :=
  ¬ hasSecondDegreeAscendant ∧ eligibleOrdinaryCollateralDescendedFromAscendant claimant ∧
    ∀ other, eligibleOrdinaryCollateralDescendedFromAscendant other →
      kinshipDegree claimant ≤ kinshipDegree other

end QuebecLaw.Successions
