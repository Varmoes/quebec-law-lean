import QuebecLaw.MunicipalContracts.ProcurementThresholds2026

namespace QuebecLaw.MunicipalContracts.ProcurementThresholds2026

example : ordinaryDeadlineStart .writtenInvitation = some .transmissionOfInvitations := rfl
example : treatAsLocalMunicipality False := id
example : serviceCoveredByCeta .architecture = true := rfl
example : serviceCoveredByCeta .engineeringForSingleTransportDesignAndConstruction = false := rfl
example : openProcedureThreshold [130, 120, 140] = some 120 := rfl
example : openProcedureThreshold [] = none := rfl
example : meetsOpenProcedureThreshold 120 [130, 120, 140] := ⟨120, rfl, by decide⟩
example : openSupplyConstructionOrPartnershipDays 99 100 false = 15 := rfl
example : openSupplyConstructionOrPartnershipDays 100 100 true = 25 := rfl
example : openSupplyConstructionOrPartnershipDays 100 100 false = 30 := rfl
example : openServicesDays .other 120 100 false = 15 := rfl
example : openServicesDays .realEstate 120 100 false = 30 := rfl
example : writtenInvitationDays = 8 := rfl
example : qualifiedQuotationDays (some 7) = 7 := rfl
example : qualifiedQuotationDays (some 12) = 10 := rfl
example : qualifiedQuotationDays none = 10 := rfl
example : revokedC19R5Sections = [1, 2] := rfl
example : regulationCommencementDate = 20260401 := rfl

end QuebecLaw.MunicipalContracts.ProcurementThresholds2026
