namespace QuebecLaw.ResidentialLease

/-- Classified facts about a change of destination for art. 1955.1. -/
structure SeniorsDwellingConversion where
  wasInQualifyingSeniorsFacility : Bool
  changedDestination : Bool
  remainsOfferedAsDwelling : Bool
  deriving Repr

def SeniorsDwellingConversion.isArticle1955_1Conversion (facts : SeniorsDwellingConversion) :
    Bool :=
  facts.wasInQualifyingSeniorsFacility && facts.changedDestination &&
    facts.remainsOfferedAsDwelling

theorem SeniorsDwellingConversion.isArticle1955_1Conversion_eq_true_iff
    (facts : SeniorsDwellingConversion) :
    facts.isArticle1955_1Conversion = true ↔
      facts.wasInQualifyingSeniorsFacility = true ∧ facts.changedDestination = true ∧
        facts.remainsOfferedAsDwelling = true := by
  simp [isArticle1955_1Conversion, and_assoc]

/-- Classified facts about the restrictions described in art. 1955. -/
structure RentFixingRestrictionFacts where
  leasedByHousingCooperative : Bool
  qualifyingBuildingWithinFiveYears : Bool
  restrictedTermsSetOutInLease : Bool
  maximumRentIndicatedForFiveYears : Bool
  seniorsDwellingConversion : SeniorsDwellingConversion
  deriving Repr

/-- Whether the dwelling falls within a restriction in art. 1955. -/
def RentFixingRestrictionFacts.restrictedDwelling (facts : RentFixingRestrictionFacts) :
    Bool :=
  (!facts.seniorsDwellingConversion.isArticle1955_1Conversion) &&
    (facts.leasedByHousingCooperative || facts.qualifyingBuildingWithinFiveYears)

/-- Whether the lessor can invoke the restriction against the lessee. -/
def RentFixingRestrictionFacts.lessorMayInvoke (facts : RentFixingRestrictionFacts) : Bool :=
  facts.restrictedDwelling && facts.restrictedTermsSetOutInLease &&
    (!facts.qualifyingBuildingWithinFiveYears || facts.maximumRentIndicatedForFiveYears)

theorem RentFixingRestrictionFacts.lessorMayInvoke_eq_true_iff
    (facts : RentFixingRestrictionFacts) :
    facts.lessorMayInvoke = true ↔
      facts.restrictedDwelling = true ∧ facts.restrictedTermsSetOutInLease = true ∧
        (facts.qualifyingBuildingWithinFiveYears = true →
          facts.maximumRentIndicatedForFiveYears = true) := by
  cases h : facts.qualifyingBuildingWithinFiveYears <;>
    simp [lessorMayInvoke, h, and_assoc]

theorem RentFixingRestrictionFacts.not_restricted_of_conversion
    (facts : RentFixingRestrictionFacts)
    (conversion : facts.seniorsDwellingConversion.isArticle1955_1Conversion = true) :
    facts.restrictedDwelling = false := by
  simp [restrictedDwelling, conversion]

end QuebecLaw.ResidentialLease
