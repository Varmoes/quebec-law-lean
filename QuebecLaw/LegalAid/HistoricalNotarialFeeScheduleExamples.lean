import QuebecLaw.LegalAid.HistoricalNotarialFeeSchedule

namespace QuebecLaw.LegalAid.HistoricalNotarialFeeSchedule

example : separateRemunerationPermitted false = false := rfl
example : historicalTariff true false .propertyAct = none := rfl
example : historicalTariff false true .propertyAct = none := rfl
example : historicalTariff true true (.requestedCopy true true) = none := rfl
example : historicalTariff true true (.requestedCopy true false) = some 40 := rfl
example : historicalTariff true true .officeDisbursements = some 10 := rfl
example : historicalTariff true true .indivisionAgreement = some 225 := rfl
example : historicalTariff true true (.fullTitleExamination true) = none := rfl
example : historicalTariff true true .summaryTitleExamination = some 80 := rfl
example : historicalTariff true true .servitudeAct = some 225 := rfl
example : historicalTariff true true .dischargeOrRelease = some 150 := rfl
example : historicalTariff true true .marriageOrCivilUnionContract = some 175 := rfl
example : historicalTariff true true .deFactoSpouseContract = some 275 := rfl
example : historicalTariff true true .spousesWill = some 240 := rfl
example : historicalTariff true true .authorizationOrRevocation = some 100 := rfl
example : historicalTariff true true .protectionMandate = some 135 := rfl
example : historicalTariff true true .curatorshipInventory = some 225 := rfl
example : historicalTariff true true .immovableTransmission = some 340 := rfl
example : historicalTariff true true .movableTransmission = some 225 := rfl
example : historicalTariff true true .willSearch = some 45 := rfl

end QuebecLaw.LegalAid.HistoricalNotarialFeeSchedule
