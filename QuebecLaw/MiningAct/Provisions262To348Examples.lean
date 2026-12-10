import QuebecLaw.MiningAct.Provisions262To348

namespace QuebecLaw.MiningAct.Provisions262To348Examples

open QuebecLaw.MiningAct.Provisions262To348

example : ¬ documentReceiptTime False 1015 1015 :=
  fun receipt => receipt.1

example : documentReceiptTime True 1015 1015 :=
  ⟨True.intro, rfl⟩

example : ¬ preliminaryAnnualMiningReportDuty True True True 1031 :=
  fun filing => (by decide : ¬ 1031 < 1031) (filing.2 True.intro).2

example : annualMiningActivityReportDuty True True True 331 :=
  ⟨True.intro, fun _ => ⟨True.intro, by decide⟩⟩

example : restorationExtensionCap True true 3 :=
  ⟨True.intro, by decide⟩

example : ¬ restorationExtensionCap True false 2 :=
  fun extension => (by decide : ¬ 2 ≤ 1) extension.2

example : ¬ writtenPermissionForInterferenceDuty True True True False :=
  fun permission => (permission.2 True.intro).2

end QuebecLaw.MiningAct.Provisions262To348Examples
