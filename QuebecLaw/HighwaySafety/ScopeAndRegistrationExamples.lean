import QuebecLaw.HighwaySafety.ScopeAndRegistration

namespace QuebecLaw.HighwaySafety.ScopeAndRegistration

example : ownerProvisionsExtend False False 12 := by
  unfold ownerProvisionsExtend
  decide

example : ¬ ownerProvisionsExtend False False 11 := by
  unfold ownerProvisionsExtend
  decide

example : ¬ roadVehicleMustBeRegistered True True := by
  unfold roadVehicleMustBeRegistered
  decide

example : newResidentApplicationWithinDeadline True True 90 := by
  unfold newResidentApplicationWithinDeadline
  decide

example : ¬ newResidentApplicationWithinDeadline True True 91 := by
  unfold newResidentApplicationWithinDeadline
  decide

example : personalizedPlateMayIssue True False True True True := by
  unfold personalizedPlateMayIssue
  decide

example : ¬ farmVehicleRegistrationExempt True True True := by
  unfold farmVehicleRegistrationExempt
  decide

example : conditionalOffHighwayExemption False True False False True := by
  unfold conditionalOffHighwayExemption
  decide

example : ¬ estateResaleRegistrationExempt True True 8 := by
  unfold estateResaleRegistrationExempt
  decide

end QuebecLaw.HighwaySafety.ScopeAndRegistration
