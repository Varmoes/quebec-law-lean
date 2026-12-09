import QuebecLaw.Obligations.MarineInsuranceDisclosure

namespace QuebecLaw.Obligations

example : article2545OtherPartyMaySeekNullity true = true := rfl
example : article2545OtherPartyMaySeekNullity false = false := rfl

private def circumstance : Article2546DisclosureFacts := ⟨true, true, true⟩

example : circumstance.mustDisclose .absenceOfInquiryRequiredForAllExceptions false
    .noEstablishedException = true := rfl
example : circumstance.mustDisclose .absenceOfInquiryRequiredForAllExceptions false
    .circumstanceDiminishesRisk = false := rfl
example : circumstance.mustDisclose .absenceOfInquiryRequiredForAllExceptions true
    .circumstanceDiminishesRisk = true := rfl

example : article2547DisclosureExcused .absenceOfInquiryRequiredForAllExceptions true
    .insurerWaivedInformation = false := by decide
example : article2547DisclosureExcused .absenceRequiredForRiskReductionAndWarrantyOnly true
    .insurerWaivedInformation = true := by decide

example : (Article2548Representation.statementOfFact false).deemedTrue = true := rfl
example : (Article2548Representation.statementOfFact true).deemedTrue = false := rfl
example : (Article2548Representation.expectationOrBelief true).deemedTrue = true := rfl
example : (Article2548Representation.expectationOrBelief false).deemedTrue = false := rfl

example : article2549RepresentativeEffect true true = ⟨true, true⟩ := rfl
example : article2549RepresentativeEffect true false = ⟨true, false⟩ := rfl
example : article2549RepresentativeEffect false true = ⟨false, false⟩ := rfl

example : article2550KnowledgeImputed .insurerRepresentative true = true := by decide
example : article2550KnowledgeImputed .insured false = false := by decide

example : article2551MayCorrectOrWithdrawRepresentation false = false := rfl
example : article2552NullityGround true false = false := rfl
example : article2552NullityGround true true = true := rfl

example : article2553WarrantyEffect true .deniesStateOfFacts = ⟨true, true⟩ := rfl
example : article2553WarrantyEffect true .promisesActWillNotBeDone = ⟨true, false⟩ := rfl
example : article2553WarrantyEffect false .affirmsStateOfFacts = ⟨false, false⟩ := rfl

example : article2554InsurerDischargedForLoss true false true = true := rfl
example : article2554InsurerDischargedForLoss true false false = false := rfl
example : article2554InsurerDischargedForLoss true true true = false := rfl
example : article2554CureBeforeLossAvailableAsDefense = false := rfl

example : Article2555WarrantyStatus.becameUnlawful.complianceRequired = false := rfl
example : Article2555WarrantyStatus.ceasedToApplyFollowingChangeOfCircumstances.complianceRequired =
    false := rfl
example : Article2555WarrantyStatus.neitherExceptionEstablished.complianceRequired = true := rfl

example : Article2556ExpressWarrantyLocation.documentIncorporatedByRider.meetsFormRequirement =
    true := rfl
example : Article2556ExpressWarrantyLocation.elsewhere.meetsFormRequirement = false := rfl
example : article2556ImpliedWarrantyDisplaced true false = false := rfl
example : article2556ImpliedWarrantyDisplaced true true = true := rfl

end QuebecLaw.Obligations
