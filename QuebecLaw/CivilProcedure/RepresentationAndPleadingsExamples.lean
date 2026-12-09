import QuebecLaw.CivilProcedure.RepresentationAndPleadings

namespace QuebecLaw.CivilProcedure

example : article90CourtMayOrderRepresentation true (.adult false true) = false := rfl
example : article91CommonInterestMandateMeetsRequirements true true true 2 = true := rfl
example : article91MayRevoke false = false := rfl
example : article92RepresentationalIrregularityHasEffect true true = false := rfl
example : article93DesignationSufficient (.syndicateOfCoOwners false true true) = true := rfl
example : article94AlternativeDesignationSufficient true true false false = true := rfl
example : article95ProtectedDomicileElection true false = some .courtOffice := rfl
example : article95MayCommunicateAddress true false = false := rfl
example : article95AddressAccompaniesJudgmentOrStatement false true = true := rfl
example : article96Defendant false true = .concernedBodyOrPerson := rfl
example : article97OrdinarySuccessionDefendant true =
    .collectivelyDesignatedHeirsLegateesAndSuccessors := rfl
example : article97ForeignOpeningImmovableActionRoute true false true = none := rfl
example : article98PropertyDescriptionRequirementsMet true true true false = false := rfl
example : CivilPleadingFormFacts.article99RequirementsMet ⟨true, true, true, true, true, false, true⟩ =
    false := rfl
example : article100OriginatingApplicationMeetsRequirements true true true false = false := rfl
example : article101FormRequirementsMet (.written true false) = false := rfl
example : article101UnsupportedFactsRequirementsMet true false true = false := rfl
example : article101ContestationFormAllowed false true = true := rfl
example : article102ReplyMeetsRequirements true (.denies true) = false := rfl
example : article102SilenceIsAdmission = false := rfl
example : article103ProfessionalIdentificationComplete true true false = false := rfl

end QuebecLaw.CivilProcedure
