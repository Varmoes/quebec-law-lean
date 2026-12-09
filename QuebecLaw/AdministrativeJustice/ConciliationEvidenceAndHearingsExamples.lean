import QuebecLaw.AdministrativeJustice.ConciliationEvidenceAndHearings

namespace QuebecLaw.AdministrativeJustice.ConciliationEvidenceAndHearings

example : conciliationEvidenceBar true true false = true := by decide
example : conciliationEvidenceBar true true true = false := by decide
example : conciliatorCannotBeCompelled true true = true := by decide
example : conciliationAgreementEffect true true true true false false = .binding := by decide
example : conciliationAgreementEffect true true true true false true = .bindingAndEnforceable :=
  by decide
example : conferenceMinutesGovern true true true true true = false := by decide
example : schedulingFacilitationComplies true false = false := by decide
example : journalistAdmittedInCamera true true = false := by decide
example : witnessMustAnswer true false true = false := by decide
example : adjournmentPermitted false true = false := by decide
example : mustPreserveDepositions (.municipalTaxation true) false false = true := by decide
example : mustPreserveDepositions (.municipalTaxation true) true true = false := by decide
example : mustPreserveDepositions .agriculturalLandPreservation false true = true := by decide
example : substituteMemberMayContinue true true false = false := by decide
example : presumedIrrelevant true (.sexualBehaviour true false) = false := by decide
example : presumedIrrelevant true .reportingDelay = true := by decide
example : presumedIrrelevant false .reportingDelay = false := by decide

end QuebecLaw.AdministrativeJustice.ConciliationEvidenceAndHearings
