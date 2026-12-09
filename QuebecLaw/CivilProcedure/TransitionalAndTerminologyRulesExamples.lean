import QuebecLaw.CivilProcedure.TransitionalAndTerminologyRules

namespace QuebecLaw.CivilProcedure

example : article833FormerCodeGovernsPendingFirstInstanceIssue true .conductAgreement = true := by
  decide
example : article833FormerCodeGovernsPendingFirstInstanceIssue true .other = false := by decide
example : article833AlreadySeizedForumContinues .toSmallClaimsDivisionOfCourtOfQuebec true = true :=
  rfl
example : article833ExistingAppealRecordTimeLimitsContinue false = false := rfl
example : article833FormerCodeGovernsExistingExecution true true = false := rfl
example : article833TransitionalSaleNoticeRequirements false false .precedingSale =
    some ⟨true, true, false, false⟩ := rfl
example : article833TransitionalSaleNoticeRequirements true true .cancelledOrSuspendedSale =
    some ⟨false, false, true, false⟩ := by decide
example : article833TransitionalSaleNoticeRequirements true false .followingSale = none := rfl
example : article834GovernmentRegulationAuthority .necessaryImplementationMeasure false true =
    false := rfl
example : article835AttendanceTerminologyEquivalent .writ true = true := rfl
example : article835ServicePleadingCannotBeInvalidatedForLabel true true = false := rfl
example : article835ServicePleadingCannotBeInvalidatedForLabel false true = true := rfl

end QuebecLaw.CivilProcedure
