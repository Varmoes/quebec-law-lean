import QuebecLaw.HealthInsurance.HearingAidTariff

namespace QuebecLaw.HealthInsurance.HearingAidTariff

inductive EquipmentPart where
  | hearingAidAndRelatedEquipment
  | assistiveDeviceAndRelatedEquipment
  deriving DecidableEq, Repr

inductive EquipmentPrice where
  | cents (amount : Nat)
  | noCharge
  | specialConsideration
  deriving DecidableEq, Repr

structure EquipmentEntry where
  part : EquipmentPart
  price : EquipmentPrice
  deriving DecidableEq, Repr

/-- October 27, 2026 Schedule I, Parts I and II. Repeated codes with identical
prices are represented once. Page locators refer to printed pages. -/
def equipmentEntry : Nat → Option EquipmentEntry
  | 6620300 => some ⟨.hearingAidAndRelatedEquipment, .cents 25000⟩ -- pp. 1
  | 6620301 => some ⟨.hearingAidAndRelatedEquipment, .cents 11000⟩ -- pp. 1, 3, 4, 5, 8, 9, 10, 12, 13, 16, 17
  | 6620302 => some ⟨.hearingAidAndRelatedEquipment, .cents 30000⟩ -- pp. 1
  | 6620303 => some ⟨.hearingAidAndRelatedEquipment, .cents 4500⟩ -- pp. 1, 3, 5, 7, 11, 15
  | 6620304 => some ⟨.hearingAidAndRelatedEquipment, .cents 19000⟩ -- pp. 2
  | 6620305 => some ⟨.hearingAidAndRelatedEquipment, .cents 15000⟩ -- pp. 2, 6, 14
  | 6620307 => some ⟨.hearingAidAndRelatedEquipment, .cents 15000⟩ -- pp. 2, 6, 14
  | 6620308 => some ⟨.hearingAidAndRelatedEquipment, .cents 25000⟩ -- pp. 3
  | 6620309 => some ⟨.hearingAidAndRelatedEquipment, .cents 30000⟩ -- pp. 3
  | 6620310 => some ⟨.hearingAidAndRelatedEquipment, .cents 25000⟩ -- pp. 4
  | 6620311 => some ⟨.hearingAidAndRelatedEquipment, .cents 500⟩ -- pp. 4, 9, 13
  | 6620312 => some ⟨.hearingAidAndRelatedEquipment, .cents 500⟩ -- pp. 4, 9, 13
  | 6620313 => some ⟨.hearingAidAndRelatedEquipment, .cents 2000⟩ -- pp. 4, 9, 13
  | 6620315 => some ⟨.hearingAidAndRelatedEquipment, .cents 25000⟩ -- pp. 5
  | 6620316 => some ⟨.hearingAidAndRelatedEquipment, .cents 30000⟩ -- pp. 5
  | 6620317 => some ⟨.hearingAidAndRelatedEquipment, .cents 19000⟩ -- pp. 6
  | 6620318 => some ⟨.hearingAidAndRelatedEquipment, .cents 50000⟩ -- pp. 7
  | 6620319 => some ⟨.hearingAidAndRelatedEquipment, .cents 15000⟩ -- pp. 8
  | 6620320 => some ⟨.hearingAidAndRelatedEquipment, .cents 25000⟩ -- pp. 9
  | 6620321 => some ⟨.hearingAidAndRelatedEquipment, .cents 600⟩ -- pp. 9, 10, 12, 13
  | 6620323 => some ⟨.hearingAidAndRelatedEquipment, .cents 1000⟩ -- pp. 9, 10, 12, 13
  | 6620324 => some ⟨.hearingAidAndRelatedEquipment, .cents 1000⟩ -- pp. 9, 10, 12, 13
  | 6620325 => some ⟨.hearingAidAndRelatedEquipment, .cents 25000⟩ -- pp. 10
  | 6620326 => some ⟨.hearingAidAndRelatedEquipment, .cents 19900⟩ -- pp. 11
  | 6620327 => some ⟨.hearingAidAndRelatedEquipment, .noCharge⟩ -- pp. 11
  | 6620328 => some ⟨.hearingAidAndRelatedEquipment, .noCharge⟩ -- pp. 11
  | 6620329 => some ⟨.hearingAidAndRelatedEquipment, .noCharge⟩ -- pp. 11
  | 6620331 => some ⟨.hearingAidAndRelatedEquipment, .cents 25000⟩ -- pp. 12
  | 6620332 => some ⟨.hearingAidAndRelatedEquipment, .cents 25000⟩ -- pp. 13
  | 6620342 => some ⟨.hearingAidAndRelatedEquipment, .cents 19000⟩ -- pp. 14
  | 6620336 => some ⟨.hearingAidAndRelatedEquipment, .cents 35000⟩ -- pp. 15
  | 6620337 => some ⟨.hearingAidAndRelatedEquipment, .cents 31000⟩ -- pp. 15
  | 6620338 => some ⟨.hearingAidAndRelatedEquipment, .cents 15000⟩ -- pp. 15
  | 6620339 => some ⟨.hearingAidAndRelatedEquipment, .cents 15000⟩ -- pp. 15
  | 6620340 => some ⟨.hearingAidAndRelatedEquipment, .cents 15000⟩ -- pp. 16
  | 6620341 => some ⟨.hearingAidAndRelatedEquipment, .cents 15000⟩ -- pp. 17
  | 6550016 => some ⟨.hearingAidAndRelatedEquipment, .cents 200⟩ -- pp. 18
  | 6550561 => some ⟨.hearingAidAndRelatedEquipment, .cents 4500⟩ -- pp. 18
  | 6550563 => some ⟨.hearingAidAndRelatedEquipment, .cents 80000⟩ -- pp. 18
  | 6550564 => some ⟨.hearingAidAndRelatedEquipment, .cents 3000⟩ -- pp. 18
  | 6550565 => some ⟨.hearingAidAndRelatedEquipment, .cents 3000⟩ -- pp. 18
  | 6550566 => some ⟨.hearingAidAndRelatedEquipment, .cents 2000⟩ -- pp. 18
  | 6860015 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 83000⟩ -- pp. 19
  | 6860016 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 3450⟩ -- pp. 19
  | 6860017 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 48400⟩ -- pp. 20
  | 6860018 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 3450⟩ -- pp. 20
  | 6810436 => some ⟨.assistiveDeviceAndRelatedEquipment, .specialConsideration⟩ -- pp. 21
  | 6810071 => some ⟨.assistiveDeviceAndRelatedEquipment, .specialConsideration⟩ -- pp. 22
  | 6819999 => some ⟨.assistiveDeviceAndRelatedEquipment, .specialConsideration⟩ -- pp. 23
  | 6818991 => some ⟨.assistiveDeviceAndRelatedEquipment, .specialConsideration⟩ -- pp. 24
  | 6850000 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 9977⟩ -- pp. 25
  | 6850001 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 6662⟩ -- pp. 25
  | 6850002 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 18622⟩ -- pp. 26
  | 6850003 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 20455⟩ -- pp. 27
  | 6850004 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 10817⟩ -- pp. 28
  | 6850005 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 22114⟩ -- pp. 29
  | 6850006 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 13557⟩ -- pp. 30
  | 6850007 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 22114⟩ -- pp. 31
  | 6850008 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 12125⟩ -- pp. 32
  | 6850009 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 13650⟩ -- pp. 33
  | 6850010 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 51000⟩ -- pp. 34
  | 6850011 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 4600⟩ -- pp. 34
  | 6850012 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 4600⟩ -- pp. 34
  | 6850013 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 51000⟩ -- pp. 34
  | 6850014 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 6350⟩ -- pp. 34
  | 6850015 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 100000⟩ -- pp. 34
  | 6850016 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 100000⟩ -- pp. 34
  | 6850017 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 100000⟩ -- pp. 35
  | 6850018 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 100000⟩ -- pp. 35
  | 6850019 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 6350⟩ -- pp. 35
  | 6850020 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 138400⟩ -- pp. 36
  | 6850021 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 1000⟩ -- pp. 36
  | 6850022 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 6350⟩ -- pp. 36
  | 6850023 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 57500⟩ -- pp. 37
  | 6850024 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 6350⟩ -- pp. 37
  | 6860284 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 25350⟩ -- pp. 38
  | 6860211 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 10950⟩ -- pp. 38
  | 6860212 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 2300⟩ -- pp. 38
  | 6860213 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 2850⟩ -- pp. 38
  | 6860214 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 1150⟩ -- pp. 38
  | 6860215 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 1150⟩ -- pp. 38
  | 6860216 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 6300⟩ -- pp. 38
  | 6860217 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 2300⟩ -- pp. 38
  | 6850038 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 10800⟩ -- pp. 39
  | 6850039 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 8640⟩ -- pp. 39
  | 6850040 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 4500⟩ -- pp. 39
  | 6850041 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 1400⟩ -- pp. 39
  | 6850042 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 1184⟩ -- pp. 39
  | 6850043 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 2850⟩ -- pp. 39
  | 6850044 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 795⟩ -- pp. 39
  | 6850045 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 4200⟩ -- pp. 39
  | 6850046 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 2000⟩ -- pp. 39, 40
  | 6850047 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 900⟩ -- pp. 39, 40
  | 6850048 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 1600⟩ -- pp. 39, 40
  | 6850049 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 13050⟩ -- pp. 40
  | 6850050 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 9000⟩ -- pp. 40
  | 6850051 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 3138⟩ -- pp. 41, 43, 45, 48
  | 6850052 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 3880⟩ -- pp. 41, 43, 45, 48
  | 6850053 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 4825⟩ -- pp. 41, 43, 45, 48
  | 6850054 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 4467⟩ -- pp. 41, 43, 45, 48
  | 6850055 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 4039⟩ -- pp. 41, 43, 45, 48
  | 6850056 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 4825⟩ -- pp. 41, 43, 45, 48
  | 6850057 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 4531⟩ -- pp. 41, 43, 45, 48
  | 6850058 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 5819⟩ -- pp. 41, 43, 45, 48
  | 6850059 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 5819⟩ -- FR pp. 42, 43, 45, 49; EN pp. 42, 43, 45, 48
  | 6850061 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 4827⟩ -- pp. 42
  | 6850060 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 1388⟩ -- pp. 42, 44, 46
  | 6850062 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 4789⟩ -- pp. 44
  | 6850063 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 4458⟩ -- pp. 46
  | 6860258 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 6900⟩ -- pp. 47
  | 6850064 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 3265⟩ -- pp. 49
  | 6850065 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 1388⟩ -- pp. 49
  | 6860259 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 6900⟩ -- pp. 50
  | 6899223 => some ⟨.assistiveDeviceAndRelatedEquipment, .specialConsideration⟩ -- pp. 51
  | 6850066 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 3676⟩ -- pp. 52
  | 6850067 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 17896⟩ -- pp. 53
  | 6850068 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 5181⟩ -- pp. 54
  | 6850069 => some ⟨.assistiveDeviceAndRelatedEquipment, .cents 4996⟩ -- pp. 55
  | 6899249 => some ⟨.assistiveDeviceAndRelatedEquipment, .specialConsideration⟩ -- pp. 56
  | _ => none

inductive ServiceProvider where
  | naturalOrLegalPerson
  | rehabilitationCentre
  deriving DecidableEq, Repr

inductive ServiceRate where
  | flat (cents : Nat)
  | perStartedQuarterHour (cents : Nat) (combinedMaximumCents : Option Nat)
  deriving DecidableEq, Repr

/-- Part III, Division I, printed page 57. The death-related maximum includes
the earmold or shell impression. -/
def hearingAidServiceRate : Nat → Option ServiceRate
  | 6501050 => some (.flat 85847)
  | 6550552 => some (.flat 14727)
  | 6550560 => some (.flat 5156)
  | 6500029 => some (.perStartedQuarterHour 2555 (some 37012))
  | 6500458 => some (.perStartedQuarterHour 2555 none)
  | 6501068 => some (.perStartedQuarterHour 2555 none)
  | _ => none

/-- Part III, Division II, printed page 58. Its columns distinguish the
natural or legal person from the rehabilitation centre. -/
def assistiveDeviceServiceRate (provider : ServiceProvider) (code : Nat) : Option ServiceRate :=
  let column := fun nonCentre centre =>
    match provider with
    | .naturalOrLegalPerson => nonCentre
    | .rehabilitationCentre => centre
  match code with
  | 6502074 => some (.flat (column 25489 0))
  | 6502082 => some (.flat (column 31277 0))
  | 6502249 => some (.flat (column 25489 0))
  | 6502256 => some (.flat (column 31277 0))
  | 6502090 => some (.flat (column 21632 0))
  | 6502257 => some (.flat (column 31277 0))
  | 6502116 => some (.flat (column 19702 0))
  | 6502258 => some (.flat (column 25489 0))
  | 6502215 => some (.flat (column 16327 0))
  | 6502207 => some (.flat (column 19050 0))
  | 6502259 => some (.flat (column 16327 0))
  | 6502231 => some (.flat (column 2718 0))
  | 6502165 => some (.flat (column 17775 0))
  | 6502173 => some (.perStartedQuarterHour (column 2628 0) none)
  | _ => none

/-- Number of billed quarter-hours for a duration measured in whole minutes. -/
def startedQuarterHours (minutes : Nat) : Nat :=
  (minutes + 14) / 15

end QuebecLaw.HealthInsurance.HearingAidTariff
