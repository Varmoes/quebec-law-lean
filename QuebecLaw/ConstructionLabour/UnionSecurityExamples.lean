import QuebecLaw.ConstructionLabour.UnionSecurity

namespace QuebecLaw.ConstructionLabour

example : constructionUnionSecurityClauseProhibited true true = true := by decide
example : constructionUnionSecurityClauseProhibited true false = false := by decide
example : constructionUnionSecurityClauseProhibited false true = false := by decide

end QuebecLaw.ConstructionLabour
