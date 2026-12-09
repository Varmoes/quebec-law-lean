import QuebecLaw.Obligations.ContractInterpretation

namespace QuebecLaw.Obligations

example : article1425CommonIntentionPreference true false = some .first := rfl
example : article1425CommonIntentionPreference false true = some .second := rfl
example : article1425CommonIntentionPreference true true = none := rfl
example : article1425CommonIntentionPreference false false = none := rfl

example : (Article1426InterpretationFactors.mk true true true true).consideredRequiredFactors =
    true := rfl
example : (Article1426InterpretationFactors.mk true true false true).consideredRequiredFactors =
    false := rfl

example : article1427ReadsClauseInContext true true = true := rfl
example : article1427ReadsClauseInContext true false = false := rfl

example : article1428EffectPreference false true = some .second := rfl
example : article1428EffectPreference true true = none := rfl
example : article1428EffectPreference false false = none := rfl

example : article1429SubjectMatterPreference true .gt = some .first := rfl
example : article1429SubjectMatterPreference true .lt = some .second := rfl
example : article1429SubjectMatterPreference true .eq = none := rfl
example : article1429SubjectMatterPreference false .gt = none := rfl

example : article1430ClarificationDoesNotNarrow true true = true := rfl
example : article1430ClarificationDoesNotNarrow true false = false := rfl
example : article1430ClarificationDoesNotNarrow false true = false := rfl

example : article1431CoversSubject true = true := rfl
example : article1431CoversSubject false = false := rfl

example : article1432Directions true false false = ⟨true, false, false⟩ := rfl
example : article1432Directions false false true = ⟨false, false, true⟩ := rfl
example : article1432Directions false true false = ⟨false, true, false⟩ := rfl
example : article1432Directions true true true = ⟨true, true, true⟩ := rfl

end QuebecLaw.Obligations
