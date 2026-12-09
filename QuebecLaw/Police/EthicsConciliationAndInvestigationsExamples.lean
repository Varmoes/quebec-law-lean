import QuebecLaw.Police.EthicsConciliationAndInvestigations

namespace QuebecLaw.Police.EthicsConciliationAndInvestigations

example : commissionerMustRetain false false true = true := by decide
example : preliminaryDispositionInTime 40 = true := by decide
example : preliminaryDispositionInTime 41 = false := by decide
example : DispositionNoticeRecipient.competentOutsideQuebecAuthority ∉
    dispositionNoticeRecipients false := by decide
example : receiptProcessingComplies true false false = true := by decide
example : conciliatorEligible false true false = false := by decide
example : remoteConciliationComplies true true false true = false := by decide
example : conciliationCompletedInTime 46 none = false := by decide
example : conciliationCompletedInTime 46 (some 50) = true := by decide
example : mayReturnFailedConciliation true true false = false := by decide
example : complaintDeemedWithdrawn true false true true = false := by decide
example : personalRecordAfterSettlementComplies false true = false := by decide
example : statementWithinEvidenceException true true false = false := by decide
example : investigationAfterConciliation true true = .required := by decide
example : investigationAfterConciliation true false = .discretionary := by decide
example : groundsToDeclineOrEndInvestigation false false true false = true := by decide
example : reportMayBeMentionedUnderSection168 true = false := by decide

end QuebecLaw.Police.EthicsConciliationAndInvestigations
