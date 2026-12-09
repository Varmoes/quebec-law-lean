import QuebecLaw.PrivateInternationalLaw.ForeignJurisdiction

namespace QuebecLaw.PrivateInternationalLaw

example : article3164GeneralForeignJurisdiction true false = false := rfl
example : article3165ForeignJurisdictionExcluded false false true = true := rfl
example : article3166FiliationForeignJurisdiction false true = true := rfl

example : ForeignUnionDissolutionJurisdictionFacts.article3167ForeignJurisdiction
    ⟨false, true, false, false⟩ .divorce = true := rfl
example : ForeignUnionDissolutionJurisdictionFacts.article3167ForeignJurisdiction
    ⟨true, false, false, false⟩ (.civilUnionDissolution false) = false := rfl

example : ForeignPatrimonialJurisdictionFacts.article3168ForeignJurisdiction
    ⟨false, false, false, true, false, false, false, false, false⟩ = false := rfl
example : ForeignPatrimonialJurisdictionFacts.article3168ForeignJurisdiction
    ⟨false, false, false, true, true, false, false, false, false⟩ = true := rfl
example : ForeignPatrimonialJurisdictionFacts.article3168ForeignJurisdiction
    ⟨false, false, false, false, false, false, true, true, false⟩ = false := rfl
example : ForeignPatrimonialJurisdictionFacts.article3168ForeignJurisdiction
    ⟨false, false, false, false, false, true, true, true, false⟩ = true := rfl

end QuebecLaw.PrivateInternationalLaw
