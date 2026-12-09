import QuebecLaw.Obligations.ContractValidity

namespace QuebecLaw.Obligations

example : article1408MayMaintainContract true .reductionOfDefendantsClaim = true := rfl
example : article1408MayMaintainContract true .equitablePecuniarySupplement = true := rfl
example : article1408MayMaintainContract true .noQualifyingOffer = false := rfl
example : article1408MayMaintainContract false .reductionOfDefendantsClaim = false := rfl

example : article1409PrimarySource = .bookOnPersons := rfl
example : article1410CauseMustBeExpressed = false := rfl
example : article1411NullForCause ⟨false, true⟩ = true := rfl
example : article1411NullForCause ⟨false, false⟩ = false := rfl

private def exampleObject : Article1412ContractObject String String String :=
  ⟨"lease", ["use of property"], ["pay rent"]⟩
example : exampleObject.operationEnvisagedAtFormation = "lease" := rfl
example : article1413NullForObject ⟨true, false⟩ = true := rfl

example : contractFormRequired true .formation = true := rfl
example : contractFormRequired true .modifiesOtherThanAccessoryStipulations = true := rfl
example : contractFormRequired true .modifiesOnlyAccessoryStipulations = false := rfl
example : contractFormRequired true .promiseToContract = false := rfl
example : contractFormRequired false .formation = false := rfl

example : article1416MayBeAnnulled false = true := rfl
example : article1417IsAbsolutelyNull true true = true := rfl
example : article1417IsAbsolutelyNull true false = false := rfl
example : article1417IsAbsolutelyNull false true = false := rfl

example : article1418PersonMayInvokeAbsoluteNullity true = true := rfl
example : article1418PersonMayInvokeAbsoluteNullity false = false := rfl
example : article1418CourtRaisesOfOwnMotion = true := rfl
example : article1418AbsoluteNullityMayBeConfirmed = false := rfl

example : article1419IsRelativelyNull true true = true := rfl
example : article1419IsRelativelyNull false true = false := rfl
example : article1420MayInvokeRelativeNullity .protectedPerson = true := rfl
example : article1420MayInvokeRelativeNullity (.otherContractingParty true true) = true := rfl
example : article1420MayInvokeRelativeNullity (.otherContractingParty true false) = false := rfl
example : article1420MayInvokeRelativeNullity (.otherContractingParty false true) = false := rfl
example : article1420MayInvokeRelativeNullity .courtOfOwnMotion = false := rfl
example : article1420RelativeNullityMayBeConfirmed = true := rfl

example : article1421Classification true none = some .relative := rfl
example : article1421Classification true (some .absolute) = some .absolute := rfl
example : article1421Classification false none = none := rfl
example : article1422Effects true = ⟨true, true⟩ := rfl
example : article1422Effects false = ⟨false, false⟩ := rfl

example : article1423HasConfirmationIntent .tacitWaiver true = true := rfl
example : article1423HasConfirmationIntent .expressWaiver false = false := rfl
example : article1423HasConfirmationIntent .noWaiver true = false := rfl
example : article1424ConfirmationDoesNotBarOtherHolder true true true = true := rfl
example : article1424ConfirmationDoesNotBarOtherHolder true true false = false := rfl

end QuebecLaw.Obligations
