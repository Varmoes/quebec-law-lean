import QuebecLaw.ResidentialLease.DwellingLeaseTerms

namespace QuebecLaw.ResidentialLease

example : (Article1898NoticeFacts.mk true true true true false).passesFormalityRule .other =
    true := rfl
example : (Article1898NoticeFacts.mk true true false true false).passesFormalityRule .other =
    false := rfl
example : (Article1898NoticeFacts.mk true false true true true).passesFormalityRule .other =
    true := rfl
example : (Article1898NoticeFacts.mk false false false false false).passesFormalityRule
    .lessorSeekingAccess = true := rfl

example : article1899Prohibits .refusesToEnterLease .pregnancyOrChildren false = true := rfl
example : article1899Prohibits .refusesToEnterLease .pregnancyOrChildren true = false := rfl
example : article1899Prohibits .imposesMoreOnerousConditions .pregnancyOrChildren true =
    true := rfl
example : article1899Prohibits .refusesToMaintainRights .exerciseOfCoveredRight true =
    true := rfl

example : DwellingLeaseClauseUnderArticle1900.limitsOrExemptsLessorLiability.withoutEffect =
    true := rfl
example : DwellingLeaseClauseUnderArticle1900.imposesLesseeLiabilityWithoutFault.withoutEffect =
    true := rfl
example : DwellingLeaseClauseUnderArticle1900.withoutEffect
    (.changesRightsBecauseOfMoreOccupants true) = false := rfl
example : DwellingLeaseClauseUnderArticle1900.withoutEffect
    (.changesRightsBecauseOfMoreOccupants false) = true := rfl
example : DwellingLeaseClauseUnderArticle1900.limitsChoiceOfSupplierOrTerms.withoutEffect =
    true := rfl

example : (Article1901ClauseFacts.mk (some 2000) 1000 false).isAbusive = true := by decide
example : (Article1901ClauseFacts.mk (some 1000) 1000 false).isAbusive = false := by decide
example : (Article1901ClauseFacts.mk none 0 true).isAbusive = true := rfl
example : (Article1901ClauseFacts.mk none 0 false).isAbusive = false := rfl

example : article1902ProhibitsHarassment true true false = true := rfl
example : article1902ProhibitsHarassment true false true = true := rfl
example : article1902ProhibitsHarassment true false false = false := rfl
example : article1902ProhibitsHarassment false true true = false := rfl

end QuebecLaw.ResidentialLease
