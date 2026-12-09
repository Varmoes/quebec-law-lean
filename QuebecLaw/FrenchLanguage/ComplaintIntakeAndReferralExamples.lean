import QuebecLaw.FrenchLanguage.ComplaintIntakeAndReferral

open QuebecLaw.FrenchLanguage

example : section165_15OfficeMustReceive true = true := rfl
example : section165_16ReceiptNoticeRequired false = false := rfl
example : section165_16FormulationAssistanceRequired true false = true := rfl
example : section165_16FormulationAssistanceRequired true true = false := rfl
example : section165_17ComplaintRoute .labourSections45_45_1Or46 true =
    .referComplainantToRepresentingWorkersAssociation := rfl
example : section165_17ComplaintRoute .parliamentaryInstitution false =
    .forwardToFrenchLanguageCommissionerAndNotifyComplainant := rfl
example : section165_17LabourCommissionMustForwardToRightsCommission true true false true =
    false := rfl
example : section165_17OfficeMustProvideStatus true true = true := rfl
example : section165_18FilingTimeSuspended true false = true := rfl
example : section165_18FilingTimeSuspended true true = false := rfl
example : section165_19MustNotifyAndCollaborateWithMinister .municipalBody false = false := rfl
example : section165_19MustNotifyAndCollaborateWithMinister .governmentBody true = true := rfl
