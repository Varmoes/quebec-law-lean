namespace QuebecLaw.HistoricalEconomicDevelopmentMinistry.Provisions151To200

/-- Date of the relevant historical application of the rule, with the verified applicable version. -/
def historicalScope (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableVersion ∧ 20040323 ≤ dateYYYYMMDD ∧ dateYYYYMMDD < 20191211

inductive AmendmentArchiveStatus where
  | integrated
  | markedNotInForce
  | expresslyInoperative
  deriving DecidableEq

/-- M-30.01, s. 135. Paired archive labels for paragraphs 1–37. -/
def section135ParagraphArchiveStatus (paragraph : Nat) : Option AmendmentArchiveStatus :=
  if paragraph = 31 then some .expresslyInoperative
  else if (7 ≤ paragraph ∧ paragraph ≤ 17) ∨ paragraph = 20 ∨ paragraph = 21 ∨
      paragraph = 24 ∨ paragraph = 30 ∨ (35 ≤ paragraph ∧ paragraph ≤ 37) then
    some .markedNotInForce
  else if 1 ≤ paragraph ∧ paragraph ≤ 37 then some .integrated
  else none

inductive PredecessorMinistry where
  | industryAndTrade
  | researchScienceAndTechnology
  | regions
  deriving DecidableEq

/-- Historical chapter associated with each predecessor ministry. -/
def PredecessorMinistry.chapter : PredecessorMinistry → String
  | .industryAndTrade => "M-17"
  | .researchScienceAndTechnology => "M-19.1.2"
  | .regions => "M-25.001"

inductive ReferenceKind where
  | minister
  | deputyMinister
  | department
  | wholeAct
  | provision (number : String)
  deriving DecidableEq

/-- M-30.01, s. 170. The successor reference must retain the role or refer to the adapted provision. -/
def historicalReferenceSubstitution (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (predecessor : PredecessorMinistry) (oldReference newReference : ReferenceKind)
    (oldChapter newChapter : String)
    (coveredDocument contextRequiresOtherwise adaptationVerified : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ coveredDocument ∧
    ¬ contextRequiresOtherwise ∧ oldChapter = predecessor.chapter ∧ newChapter = "M-30.01" ∧
    (match oldReference, newReference with
     | .minister, .minister | .deputyMinister, .deputyMinister | .department, .department => True
     | .wholeAct, .wholeAct => True
     | .provision _, .wholeAct | .provision _, .provision _ => adaptationVerified
     | _, _ => False)

end QuebecLaw.HistoricalEconomicDevelopmentMinistry.Provisions151To200
