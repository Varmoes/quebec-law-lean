import QuebecLaw.CivilProcedure.SecuritiesAndTechnologicalMedia

open QuebecLaw.CivilProcedure

example : article723SecuritiesSeizureRoute .issuedCertificate =
    .serveHolderAndIssuerOrQuebecTransferAgent := rfl
example : article723SecuritiesSeizureRoute .securityEntitlement =
    .serveIntermediaryMaintainingDebtorAccount := rfl
example : article724MayServeSecuredCreditor false .possessesCertificate = false := rfl
example : article724MayServeSecuredCreditor true .possessesCertificate = true := rfl
example : article725SeizureExtendsToAttachedRight true .dividend = true := rfl
example : article726IssuerDeclarationCompliant ⟨true, false, true⟩ = false := rfl
example : article727TransferIntentionNoticeRequirementMet true true 15 = true := rfl
example : article727TransferIntentionNoticeRequirementMet true true 16 = false := rfl
example : article728PreSaleDestructionAndMinutesRequired .unresolvedOrUpheld = false := rfl
example : article728ProfessionalOrderRepresentativeRequired .dismissed true = true := rfl
