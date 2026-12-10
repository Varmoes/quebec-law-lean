import QuebecLaw.PublicContracting.Schedules

open QuebecLaw.PublicContracting.Schedules

example : august2009VersionRepealed True True 59 := by simp [august2009VersionRepealed]
example : ¬ august2009VersionRepealed True True 60 := by simp [august2009VersionRepealed]
example : ¬ august2009VersionRepealed False True 59 := by simp [august2009VersionRepealed]

example : scheduleOneOffences.length = 148 := by native_decide

example : (scheduleOneRows .criminalCode "132").map (·.qualifier) =
    [.inCourseOfBusiness] := by native_decide

example : (scheduleOneRows .criminalCode "463").map (·.qualifier) =
    [.scheduledOffence .attemptOrAccessory] := by native_decide

example : (scheduleOneRows .criminalCode "464").map (·.qualifier) =
    [.scheduledOffence .counsellingUncommitted] := by native_decide

example : (scheduleOneRows .electionAct "564.2").length = 6 := by native_decide

example : (scheduleOneRows .supplyContracts "37.4").map (·.companionSection) =
    [some "45.1"] := by native_decide

example : (scheduleOneRows .incomeTaxAct "239").length = 11 := by native_decide

example : ¬ scheduleOneInclusion ⟨8, .criminalCode, "132", [], none, .inCourseOfBusiness⟩ False := by
  simp [scheduleOneInclusion]
