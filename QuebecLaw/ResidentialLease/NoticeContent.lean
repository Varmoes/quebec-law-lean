namespace QuebecLaw.ResidentialLease

/-- The basis stated in a notice proposing a rent increase. -/
inductive RentIncreaseExpression where
  | newRentInDollars
  | increaseInDollars
  | percentageOfCurrentRent
  | percentageOfRentToBeDetermined
  deriving Repr, DecidableEq

/-- Classified facts about the proposed changes and the contents of the notice. -/
structure NoticeContentFacts where
  informsOfArticle1945 : Bool
  informsOfArticle1947 : Bool
  containsPrescribedParticulars : Bool
  proposesTermChange : Bool
  statesProposedTerm : Bool
  proposesRentIncrease : Bool
  rentIncreaseExpression : Option RentIncreaseExpression
  rentFixingOrReviewAlreadyFiled : Bool
  deriving Repr

abbrev RentIncreaseExpression.permitted (expression : RentIncreaseExpression)
    (alreadyFiled : Bool) : Prop :=
  expression = .percentageOfRentToBeDetermined → alreadyFiled = true

/--
Content requirements in art. 1943 for classified facts. The caller supplies
whether the applicable regulatory particulars are present.
-/
abbrev NoticeContentFacts.satisfiesArticle1943 (facts : NoticeContentFacts) : Prop :=
  facts.informsOfArticle1945 = true ∧
  facts.informsOfArticle1947 = true ∧
  facts.containsPrescribedParticulars = true ∧
  (facts.proposesTermChange = true → facts.statesProposedTerm = true) ∧
  (facts.proposesRentIncrease = true →
    match facts.rentIncreaseExpression with
    | none => False
    | some expression => expression.permitted facts.rentFixingOrReviewAlreadyFiled)

def NoticeContentFacts.checkArticle1943 (facts : NoticeContentFacts) : Bool :=
  let rentContent := match facts.rentIncreaseExpression with
    | none => false
    | some expression => decide (expression.permitted facts.rentFixingOrReviewAlreadyFiled)
  facts.informsOfArticle1945 && facts.informsOfArticle1947 &&
    facts.containsPrescribedParticulars &&
    (!facts.proposesTermChange || facts.statesProposedTerm) &&
    (!facts.proposesRentIncrease || rentContent)

theorem NoticeContentFacts.checkArticle1943_eq_true_iff (facts : NoticeContentFacts) :
    facts.checkArticle1943 = true ↔ facts.satisfiesArticle1943 := by
  cases facts with
  | mk a b c d e f expression g =>
    cases d <;> cases f <;> cases expression <;>
      simp [checkArticle1943, satisfiesArticle1943, and_assoc]
    all_goals
      rename_i expression
      cases expression <;> simp [RentIncreaseExpression.permitted]

end QuebecLaw.ResidentialLease
