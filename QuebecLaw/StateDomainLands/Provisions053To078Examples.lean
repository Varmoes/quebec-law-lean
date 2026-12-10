import QuebecLaw.StateDomainLands.Provisions053To078

namespace QuebecLaw.StateDomainLands.Provisions053To078

example : shoreReserveWidthMillimetres 18840531 true true = 0 := by decide
example : shoreReserveWidthMillimetres 18840601 true true = 60350 := by decide
example : shoreReserveWidthMillimetres 19691231 true false = 0 := by decide
example : shoreReserveWidthMillimetres 19700101 true false = 60350 := by decide
example : shoreReserveWidthMillimetres 19771222 true false = 60000 := by decide
example : shoreReserveWidthMillimetres 19871217 true false = 60000 := by decide
example : shoreReserveWidthMillimetres 19871218 true false = 0 := by decide

example : borderReserveWidthMillimetres 19240215 true false = 0 := by decide
example : borderReserveWidthMillimetres 19771222 true false = 18288 := by decide
example : borderReserveWidthMillimetres 19771223 true false = 18000 := by decide
example : borderReserveWidthMillimetres 19771223 true true = 0 := by decide

example : ¬ cancellationOfLettersPatentAllowed True True := by
  simp [cancellationOfLettersPatentAllowed]

example : ¬ scheduleTwoBankAccessRight True True False True 10001 := by
  simp [scheduleTwoBankAccessRight]

example : ¬ retainedReserveLeaseRenewalAllowed True False 121 121 := by
  simp [retainedReserveLeaseRenewalAllowed]

example : ¬ rightOfWayRequestTimely True False True := by
  simp [rightOfWayRequestTimely]

example : ¬ visitorLicenceCampingAuthorized True True 8 := by
  simp [visitorLicenceCampingAuthorized]

end QuebecLaw.StateDomainLands.Provisions053To078
