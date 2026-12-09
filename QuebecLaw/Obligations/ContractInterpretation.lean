namespace QuebecLaw.Obligations

inductive InterpretationCandidate where
  | first
  | second
  deriving Repr, DecidableEq

private def preferUniqueMatchingCandidate (firstMatches secondMatches : Bool) :
    Option InterpretationCandidate :=
  match firstMatches, secondMatches with
  | true, false => some .first
  | false, true => some .second
  | _, _ => none

/--
For art. 1425, the classified fit with common intention gives the preference,
even if the literal reading differs.
Assessing that fit requires interpretation of the evidence.
-/
def article1425CommonIntentionPreference (firstFitsCommonIntention secondFitsCommonIntention : Bool) :
    Option InterpretationCandidate :=
  preferUniqueMatchingCandidate firstFitsCommonIntention secondFitsCommonIntention

structure Article1426InterpretationFactors where
  consideredNatureOfContract : Bool
  consideredFormationCircumstances : Bool
  consideredApplicablePriorInterpretation : Bool
  consideredApplicableUsage : Bool
  deriving Repr

/--
The prior-interpretation and usage checks are satisfied when the applicable
material was considered or no material of that kind applies.
-/
def Article1426InterpretationFactors.consideredRequiredFactors
    (facts : Article1426InterpretationFactors) : Bool :=
  facts.consideredNatureOfContract && facts.consideredFormationCircumstances &&
    facts.consideredApplicablePriorInterpretation && facts.consideredApplicableUsage

theorem Article1426InterpretationFactors.consideredRequiredFactors_iff
    (facts : Article1426InterpretationFactors) :
    facts.consideredRequiredFactors = true ↔
      facts.consideredNatureOfContract = true ∧ facts.consideredFormationCircumstances = true ∧
        facts.consideredApplicablePriorInterpretation = true ∧
        facts.consideredApplicableUsage = true := by
  simp [consideredRequiredFactors, and_assoc]

def article1427ReadsClauseInContext (readInLightOfOtherClauses
    derivesMeaningFromContractAsWhole : Bool) : Bool :=
  readInLightOfOtherClauses && derivesMeaningFromContractAsWhole

/-- Between assessed readings, art. 1428 prefers an effective reading to an ineffective one. -/
def article1428EffectPreference (firstHasSomeEffect secondHasSomeEffect : Bool) :
    Option InterpretationCandidate :=
  preferUniqueMatchingCandidate firstHasSomeEffect secondHasSomeEffect

/--
In art. 1429, the comparison represents the first meaning's conformity to the
contract's subject matter relative to the second meaning's conformity.
-/
def article1429SubjectMatterPreference (wordsHaveTwoMeanings : Bool)
    (firstComparedWithSecond : Ordering) : Option InterpretationCandidate :=
  if wordsHaveTwoMeanings then
    match firstComparedWithSecond with
    | .gt => some .first
    | .lt => some .second
    | .eq => none
  else
    none

/--
Article 1430 prevents treating a clause intended to resolve doubt about a
specific case as narrowing the otherwise general contract.
-/
def article1430ClarificationDoesNotNarrow (otherwiseGeneral
    clauseIntendedToClarifySpecificCase : Bool) : Bool :=
  otherwiseGeneral && clauseIntendedToClarifySpecificCase

/--
The parties' apparent intended subject limits a clause under art. 1431,
including where the wording is general.
-/
def article1431CoversSubject (appearsSubjectWasWithinPartiesIntention : Bool) : Bool :=
  appearsSubjectWasWithinPartiesIntention

structure Article1432Directions where
  favoursObligorAgainstStipulator : Bool
  favoursAdheringParty : Bool
  favoursConsumer : Bool
  deriving Repr, DecidableEq

/-- Record the directions from art. 1432 without resolving conflicts between interpretations. -/
def article1432Directions (doubt adheringPartyExists consumerExists : Bool) :
    Article1432Directions :=
  { favoursObligorAgainstStipulator := doubt
    favoursAdheringParty := adheringPartyExists
    favoursConsumer := consumerExists }

theorem article1432_consumerDirectionIndependentOfDoubt (doubt adhering consumer : Bool) :
    (article1432Directions doubt adhering consumer).favoursConsumer = consumer := rfl

theorem article1432_adheringPartyDirectionIndependentOfDoubt (doubt adhering consumer : Bool) :
    (article1432Directions doubt adhering consumer).favoursAdheringParty = adhering := rfl

end QuebecLaw.Obligations
