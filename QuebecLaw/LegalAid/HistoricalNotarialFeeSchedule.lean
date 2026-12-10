namespace QuebecLaw.LegalAid.HistoricalNotarialFeeSchedule

inductive Service
  | requestedCopy (thirdParty alreadyIncluded : Bool)
  | officeDisbursements
  | propertyAct
  | indivisionAgreement
  | fullTitleExamination (alreadyBilledForTransaction : Bool)
  | summaryTitleExamination
  | servitudeAct
  | dischargeOrRelease
  | marriageOrCivilUnionContract
  | deFactoSpouseContract
  | individualWill
  | spousesWill
  | authorizationOrRevocation
  | protectionMandate
  | curatorshipInventory
  | successionStatement
  | successionRenunciation
  | immovableTransmission
  | movableTransmission
  | liquidatorDesignation
  | successionClosure
  | willSearch

/-- T1. A separate payment requires an express tariff rule. -/
def separateRemunerationPermitted (tariffProvides : Bool) : Bool := tariffProvides

/-- T2–T15. Each successful query returns the historical flat fee in dollars. -/
def flatFeeDollars : Service → Option Nat
  | .requestedCopy thirdParty alreadyIncluded =>
    if thirdParty && !alreadyIncluded then some 40 else none
  | .officeDisbursements => some 10
  | .propertyAct | .indivisionAgreement => some 225
  | .fullTitleExamination alreadyBilled =>
    if alreadyBilled then none else some 225
  | .summaryTitleExamination => some 80
  | .servitudeAct => some 225
  | .dischargeOrRelease => some 150
  | .marriageOrCivilUnionContract => some 175
  | .deFactoSpouseContract => some 275
  | .individualWill => some 125
  | .spousesWill => some 240
  | .authorizationOrRevocation => some 100
  | .protectionMandate => some 135
  | .curatorshipInventory => some 225
  | .successionStatement | .successionRenunciation | .movableTransmission |
    .liquidatorDesignation => some 225
  | .immovableTransmission => some 340
  | .successionClosure => some 90
  | .willSearch => some 45

/-- The caller verifies the actual mandate and any transitional application. -/
def historicalTariff (agreementApplies beforeReplacement : Bool) (service : Service) :
    Option Nat :=
  if agreementApplies && beforeReplacement then flatFeeDollars service else none

end QuebecLaw.LegalAid.HistoricalNotarialFeeSchedule
