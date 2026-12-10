import QuebecLaw.MunicipalElections.Provisions721To760

namespace QuebecLaw.MunicipalElections.Provisions721To760

example : ¬ ReuseReferendumList560 True True True 90 25 := by simp [ReuseReferendumList560]
example : ReuseReferendumList560 True True True 89 25 := by simp [ReuseReferendumList560]
example : ¬ OrdinaryDateOfReferendum568 True True 121 := by simp [OrdinaryDateOfReferendum568]
example : ReminderMandatory573 20000 := by simp [ReminderMandatory573]
example : ¬ OrdinaryReferendumApproval576 False 10 10 := by simp [OrdinaryReferendumApproval576]
example : PositiveCPIIndexation580_2 20 1 100 105 21 1 := by simp [PositiveCPIIndexation580_2]
example : ¬ ElectorInducement591 True True True True := by simp [ElectorInducement591]

end QuebecLaw.MunicipalElections.Provisions721To760
