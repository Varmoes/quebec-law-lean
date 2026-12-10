import QuebecLaw.MunicipalAidProhibition.Provisions001To003

namespace QuebecLaw.MunicipalAidProhibition.Provisions001To003

example : aidProhibited True True False False := by simp [aidProhibited]
example : ¬ aidProhibited True True True False := by simp [aidProhibited]
example : ¬ aidProhibited True True False True := by simp [aidProhibited]
example : hasStatutoryStanding False True False := by simp [hasStatutoryStanding]
example : quashingActionGate True True True (hasStatutoryStanding False False True) := by
  simp [quashingActionGate, hasStatutoryStanding]
example : ¬ quashingActionGate True True False True := by simp [quashingActionGate]

end QuebecLaw.MunicipalAidProhibition.Provisions001To003
