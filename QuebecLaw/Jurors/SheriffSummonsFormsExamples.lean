import QuebecLaw.Jurors.SheriffSummonsForms

namespace QuebecLaw.Jurors.SheriffSummonsForms

example : panelHeadings.length = 6 := by decide
example : "Renvoyé" ∈ panelHeadings := by decide

def uncheckedApproval : ElectorListApproval Unit Unit Unit Unit where
  courthouse := ()
  receiptDate := ()
  district := ()
  approvalCity := ()
  approvalDate := ()
  sheriffSignature := ()
  receivedFromChiefElectoralOfficer := True
  coversPermanentListForSpecifiedPollingSubdivisions := True
  summaryCheckConfirmsElectionAct402 := False

example : ¬approvalAttestationComplete uncheckedApproval := by
  simp [approvalAttestationComplete, uncheckedApproval]

end QuebecLaw.Jurors.SheriffSummonsForms
