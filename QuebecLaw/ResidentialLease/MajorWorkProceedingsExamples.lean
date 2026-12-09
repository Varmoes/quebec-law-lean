import QuebecLaw.ResidentialLease.MajorWorkProceedings

namespace QuebecLaw.ResidentialLease

example : (Article1926ApplicationFacts.mk false false 10 true).mayApply = true := by decide
example : (Article1926ApplicationFacts.mk true true 10 true).mayApply = true := by decide
example : (Article1926ApplicationFacts.mk true false 10 true).mayApply = false := by decide
example : (Article1926ApplicationFacts.mk false false 11 true).mayApply = false := by decide
example : (Article1926ApplicationFacts.mk false false 10 false).mayApply = false := by decide

example : article1927ApplicationEffects true false = ⟨true, true, true⟩ := rfl
example : article1927ApplicationEffects true true = ⟨true, false, true⟩ := rfl
example : article1927ApplicationEffects false false = ⟨false, false, false⟩ := rfl

example : (Article1928LessorProof.mk true true true true).satisfiesBurden = true := rfl
example : (Article1928LessorProof.mk true true true false).satisfiesBurden = false := rfl
example : (Article1928LessorProof.mk true true false false).satisfiesBurden = true := rfl
example : (Article1928LessorProof.mk true false true true).satisfiesBurden = false := rfl
example : (Article1928LessorProof.mk false true true true).satisfiesBurden = false := rfl

example : article1929ExemptsNoticeAndContestation true true = true := rfl
example : article1929ExemptsNoticeAndContestation true false = false := rfl
example : article1929ExemptsNoticeAndContestation false true = false := rfl

end QuebecLaw.ResidentialLease
