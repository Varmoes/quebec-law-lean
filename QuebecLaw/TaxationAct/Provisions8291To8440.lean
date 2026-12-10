import Std.Internal.Rat

namespace QuebecLaw.TaxationAct.Provisions8291To8440

open Std.Internal (Rat)

/-- The edition, triggering events and legal period must be verified independently. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 1129.45.22. Selected incorporated definition of qualified wages points to section 1029.8.36.115. -/
def reference8291 (c : Context) (source : String) : Prop :=
  c.sectionApplies "1129.45.22" ∧
    (source = "1029.8.36.115")

/-- Section 1129.45.23. Covered refund, other payment or allocation in the statutory repayment period for a corporation and deemed payment under 1029.8.36.116. -/
def creditRepayment8292 (c : Context) (deemedPaymentByEligibleParty coveredRepaymentInStatutoryPeriod : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.23" ∧
    (deemedPaymentByEligibleParty ∧ (source = "1029.8.36.116") ∧ coveredRepaymentInStatutoryPeriod)

/-- Section 1129.45.24. Covered refund, other payment or allocation in the statutory repayment period for a partnership member and deemed payment under 1029.8.36.117. -/
def creditRepayment8293 (c : Context) (deemedPaymentByEligibleParty coveredRepaymentInStatutoryPeriod : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.24" ∧
    (deemedPaymentByEligibleParty ∧ (source = "1029.8.36.117") ∧ coveredRepaymentInStatutoryPeriod)

/-- Section 1129.45.25. Same-time assistance repayment deeming under Part I. -/
def assistanceTreatment8294 (c : Context) (qualifyingTaxPaidAsSpecified : Prop) : Prop :=
  c.sectionApplies "1129.45.25" ∧
    (qualifyingTaxPaidAsSpecified)

/-- Section 1129.45.26. Conditional application with necessary modifications of selected procedural reference section 6. -/
def proceduralReference8295 (c : Context) (noContraryRule necessaryModificationsMade : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.26" ∧
    (noContraryRule ∧ necessaryModificationsMade ∧ source = "6")

/-- Section 1129.45.27. Selected incorporated definition of qualified solicitation expenditure points to section 1029.8.36.125. -/
def reference8296 (c : Context) (source : String) : Prop :=
  c.sectionApplies "1129.45.27" ∧
    (source = "1029.8.36.125")

/-- Section 1129.45.28. Covered refund, other payment or allocation in the statutory repayment period for a corporation and deemed payment under 1029.8.36.129. -/
def creditRepayment8297 (c : Context) (deemedPaymentByEligibleParty coveredRepaymentInStatutoryPeriod : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.28" ∧
    (deemedPaymentByEligibleParty ∧ (source = "1029.8.36.129") ∧ coveredRepaymentInStatutoryPeriod)

/-- Section 1129.45.29. Covered refund, other payment or allocation in the statutory repayment period for a partnership member and deemed payment under 1029.8.36.132. -/
def creditRepayment8298 (c : Context) (deemedPaymentByEligibleParty coveredRepaymentInStatutoryPeriod : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.29" ∧
    (deemedPaymentByEligibleParty ∧ (source = "1029.8.36.132") ∧ coveredRepaymentInStatutoryPeriod)

/-- Section 1129.45.30. Same-time assistance repayment deeming under Part I. -/
def assistanceTreatment8299 (c : Context) (qualifyingTaxPaidAsSpecified : Prop) : Prop :=
  c.sectionApplies "1129.45.30" ∧
    (qualifyingTaxPaidAsSpecified)

/-- Section 1129.45.31. Conditional application with necessary modifications of selected procedural reference section 6. -/
def proceduralReference8300 (c : Context) (noContraryRule necessaryModificationsMade : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.31" ∧
    (noContraryRule ∧ necessaryModificationsMade ∧ source = "6")

/-- Section 1129.45.32. Selected incorporated definition of qualified wages and wages points to section 1029.8.36.147. -/
def reference8301 (c : Context) (source : String) : Prop :=
  c.sectionApplies "1129.45.32" ∧
    (source = "1029.8.36.147")

/-- Section 1129.45.33. Covered refund, other payment or allocation in the statutory repayment period for a corporation and deemed payment under 1029.8.36.152. -/
def creditRepayment8302 (c : Context) (deemedPaymentByEligibleParty coveredRepaymentInStatutoryPeriod : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.33" ∧
    (deemedPaymentByEligibleParty ∧ (source = "1029.8.36.152") ∧ coveredRepaymentInStatutoryPeriod)

/-- Section 1129.45.34. Same-time assistance repayment deeming under Part I outside Division II.6.13 of Chapter III.1 of Title III of Book IX. -/
def assistanceTreatment8303 (c : Context) (qualifyingTaxPaidAsSpecified : Prop) (partIDivision : String) : Prop :=
  c.sectionApplies "1129.45.34" ∧
    (qualifyingTaxPaidAsSpecified ∧ partIDivision ≠ "II.6.13")

/-- Section 1129.45.35. Conditional application with necessary modifications of selected procedural reference the first paragraph of section 549. -/
def proceduralReference8304 (c : Context) (noContraryRule necessaryModificationsMade : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.35" ∧
    (noContraryRule ∧ necessaryModificationsMade ∧ source = "549(1)")

/-- Section 1129.45.36. Selected incorporated definition of communications expenditure points to section 1029.8.36.157. -/
def reference8305 (c : Context) (source : String) : Prop :=
  c.sectionApplies "1129.45.36" ∧
    (source = "1029.8.36.157")

/-- Section 1129.45.37. Covered refund, other payment or allocation in the statutory repayment period for a corporation and deemed payment under 1029.8.36.163. -/
def creditRepayment8306 (c : Context) (deemedPaymentByEligibleParty coveredRepaymentInStatutoryPeriod : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.37" ∧
    (deemedPaymentByEligibleParty ∧ (source = "1029.8.36.163") ∧ coveredRepaymentInStatutoryPeriod)

/-- Section 1129.45.38. Deemed refund on qualifying communications-expense certificate revocation in a later year. -/
def communicationsCertificateRefund (c : Context) (qualifyingExpense certificateRevokedForExpense : Prop) (originalYear revocationYear : Nat) : Prop :=
  c.sectionApplies "1129.45.38" ∧
    (qualifyingExpense ∧ certificateRevokedForExpense ∧ originalYear < revocationYear)

/-- Section 1129.45.39. Subsequent taxation year with the qualifying certificate revocation for a corporation and deemed payment under 1029.8.36.163. -/
def creditRevocation8308 (c : Context) (deemedPaymentByEligibleParty subsequentCertificateRevocation : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.39" ∧
    (deemedPaymentByEligibleParty ∧ (source = "1029.8.36.163") ∧ subsequentCertificateRevocation)

/-- Section 1129.45.40. Same-time assistance repayment deeming under Part I outside Division II.6.14 of Chapter III.1 of Title III of Book IX. -/
def assistanceTreatment8309 (c : Context) (qualifyingTaxPaidAsSpecified : Prop) (partIDivision : String) : Prop :=
  c.sectionApplies "1129.45.40" ∧
    (qualifyingTaxPaidAsSpecified ∧ partIDivision ≠ "II.6.14")

/-- Section 1129.45.41. Conditional application with necessary modifications of selected procedural reference the first paragraph of section 549. -/
def proceduralReference8310 (c : Context) (noContraryRule necessaryModificationsMade : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.41" ∧
    (noContraryRule ∧ necessaryModificationsMade ∧ source = "549(1)")

/-- Section 1129.45.41.1. Selected incorporated definition of expenditure in respect of administrative costs of a corporation for a taxation year points to section 1029.8.36.166.1. -/
def reference8311 (c : Context) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.1" ∧
    (source = "1029.8.36.166.1")

/-- Section 1129.45.41.2. Covered refund, other payment or allocation in the statutory repayment period for a corporation and deemed payment under 1029.8.36.166.9. -/
def creditRepayment8312 (c : Context) (deemedPaymentByEligibleParty coveredRepaymentInStatutoryPeriod : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.2" ∧
    (deemedPaymentByEligibleParty ∧ (source = "1029.8.36.166.9") ∧ coveredRepaymentInStatutoryPeriod)

/-- Section 1129.45.41.3. Covered refund, other payment or allocation in the statutory repayment period for a corporation and deemed payment under 1029.8.36.166.12. -/
def creditRepayment8313 (c : Context) (deemedPaymentByEligibleParty coveredRepaymentInStatutoryPeriod : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.3" ∧
    (deemedPaymentByEligibleParty ∧ (source = "1029.8.36.166.12") ∧ coveredRepaymentInStatutoryPeriod)

/-- Section 1129.45.41.4. Covered refund, other payment or allocation in the statutory repayment period for a corporation and deemed payment under 1029.8.36.166.15. -/
def creditRepayment8314 (c : Context) (deemedPaymentByEligibleParty coveredRepaymentInStatutoryPeriod : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.4" ∧
    (deemedPaymentByEligibleParty ∧ (source = "1029.8.36.166.15") ∧ coveredRepaymentInStatutoryPeriod)

/-- Section 1129.45.41.5. Covered refund, other payment or allocation in the statutory repayment period for a corporation and deemed payment under 1029.8.36.166.18. -/
def creditRepayment8315 (c : Context) (deemedPaymentByEligibleParty coveredRepaymentInStatutoryPeriod : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.5" ∧
    (deemedPaymentByEligibleParty ∧ (source = "1029.8.36.166.18") ∧ coveredRepaymentInStatutoryPeriod)

/-- Section 1129.45.41.6. Subsequent taxation year with the qualifying certificate revocation for a corporation and deemed payment under 1029.8.36.166.9. -/
def creditRevocation8316 (c : Context) (deemedPaymentByEligibleParty subsequentCertificateRevocation : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.6" ∧
    (deemedPaymentByEligibleParty ∧ (source = "1029.8.36.166.9") ∧ subsequentCertificateRevocation)

/-- Section 1129.45.41.7. Subsequent taxation year with the qualifying certificate revocation for a corporation and deemed payment under 1029.8.36.166.12. -/
def creditRevocation8317 (c : Context) (deemedPaymentByEligibleParty subsequentCertificateRevocation : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.7" ∧
    (deemedPaymentByEligibleParty ∧ (source = "1029.8.36.166.12") ∧ subsequentCertificateRevocation)

/-- Section 1129.45.41.8. Subsequent taxation year with the qualifying certificate revocation for a corporation and deemed payment under 1029.8.36.166.15. -/
def creditRevocation8318 (c : Context) (deemedPaymentByEligibleParty subsequentCertificateRevocation : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.8" ∧
    (deemedPaymentByEligibleParty ∧ (source = "1029.8.36.166.15") ∧ subsequentCertificateRevocation)

/-- Section 1129.45.41.9. Subsequent taxation year with the qualifying certificate revocation for a corporation and deemed payment under 1029.8.36.166.18. -/
def creditRevocation8319 (c : Context) (deemedPaymentByEligibleParty subsequentCertificateRevocation : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.9" ∧
    (deemedPaymentByEligibleParty ∧ (source = "1029.8.36.166.18") ∧ subsequentCertificateRevocation)

/-- Section 1129.45.41.10. Same-time assistance repayment deeming under Part I outside Division II.6.14.1 of Chapter III.1 of Title III of Book IX. -/
def assistanceTreatment8320 (c : Context) (qualifyingTaxPaidAsSpecified : Prop) (partIDivision : String) : Prop :=
  c.sectionApplies "1129.45.41.10" ∧
    (qualifyingTaxPaidAsSpecified ∧ partIDivision ≠ "II.6.14.1")

/-- Section 1129.45.41.11. Conditional application with necessary modifications of selected procedural reference the first paragraph of section 549. -/
def proceduralReference8321 (c : Context) (noContraryRule necessaryModificationsMade : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.11" ∧
    (noContraryRule ∧ necessaryModificationsMade ∧ source = "549(1)")

/-- Section 1129.45.41.12. Selected incorporated definition of eligible expenses and qualified property points to section 1029.8.36.166.40. -/
def reference8322 (c : Context) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.12" ∧
    (source = "1029.8.36.166.40")

/-- Section 1129.45.41.13. Covered refund, other payment or allocation in the statutory repayment period for a corporation and deemed payment under 1029.8.36.166.43, 1029.8.36.166.46, 1029.8.36.166.47. -/
def creditRepayment8323 (c : Context) (deemedPaymentByEligibleParty coveredRepaymentInStatutoryPeriod : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.13" ∧
    (deemedPaymentByEligibleParty ∧ (source = "1029.8.36.166.43" ∨ source = "1029.8.36.166.46" ∨ source = "1029.8.36.166.47") ∧ coveredRepaymentInStatutoryPeriod)

/-- Section 1129.45.41.14. Covered refund, other payment or allocation in the statutory repayment period for a partnership member and deemed payment under 1029.8.36.166.44, 1029.8.36.166.46, 1029.8.36.166.47. -/
def creditRepayment8324 (c : Context) (deemedPaymentByEligibleParty coveredRepaymentInStatutoryPeriod : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.14" ∧
    (deemedPaymentByEligibleParty ∧ (source = "1029.8.36.166.44" ∨ source = "1029.8.36.166.46" ∨ source = "1029.8.36.166.47") ∧ coveredRepaymentInStatutoryPeriod)

/-- Section 1129.45.41.15. Verified statutory property event and the applicable timing window for a corporation and deemed payment under 1029.8.36.166.43, 1029.8.36.166.46, 1029.8.36.166.47. -/
def creditPropertyEvent8325 (c : Context) (deemedPaymentByEligibleParty verifiedStatutoryPropertyEventInWindow : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.15" ∧
    (deemedPaymentByEligibleParty ∧ (source = "1029.8.36.166.43" ∨ source = "1029.8.36.166.46" ∨ source = "1029.8.36.166.47") ∧ verifiedStatutoryPropertyEventInWindow)

/-- Section 1129.45.41.16. Verified statutory property event and the applicable timing window for a partnership member and deemed payment under 1029.8.36.166.44, 1029.8.36.166.46, 1029.8.36.166.47. -/
def creditPropertyEvent8326 (c : Context) (deemedPaymentByEligibleParty verifiedStatutoryPropertyEventInWindow : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.16" ∧
    (deemedPaymentByEligibleParty ∧ (source = "1029.8.36.166.44" ∨ source = "1029.8.36.166.46" ∨ source = "1029.8.36.166.47") ∧ verifiedStatutoryPropertyEventInWindow)

/-- Section 1129.45.41.17. Same-time assistance repayment deeming under Part I outside Division II.6.14.2 of Chapter III.1 of Title III of Book IX. -/
def assistanceTreatment8327 (c : Context) (qualifyingTaxPaidAsSpecified : Prop) (partIDivision : String) : Prop :=
  c.sectionApplies "1129.45.41.17" ∧
    (qualifyingTaxPaidAsSpecified ∧ partIDivision ≠ "II.6.14.2")

/-- Section 1129.45.41.18. Conditional application with necessary modifications of selected procedural reference section 6. -/
def proceduralReference8328 (c : Context) (noContraryRule necessaryModificationsMade : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.18" ∧
    (noContraryRule ∧ necessaryModificationsMade ∧ source = "6")

/-- Section 1129.45.41.18.1. Selected incorporated definition of expenditure of a capital nature, qualified building and qualified expenditure points to section 1029.8.36.166.60.1. -/
def reference8329 (c : Context) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.18.1" ∧
    (source = "1029.8.36.166.60.1")

/-- Section 1129.45.41.18.2. Covered refund, other payment or allocation in the statutory repayment period for a corporation and deemed payment under 1029.8.36.166.60.8. -/
def creditRepayment8330 (c : Context) (deemedPaymentByEligibleParty coveredRepaymentInStatutoryPeriod : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.18.2" ∧
    (deemedPaymentByEligibleParty ∧ (source = "1029.8.36.166.60.8") ∧ coveredRepaymentInStatutoryPeriod)

/-- Section 1129.45.41.18.3. Covered refund, other payment or allocation in the statutory repayment period for a partnership member and deemed payment under 1029.8.36.166.60.9. -/
def creditRepayment8331 (c : Context) (deemedPaymentByEligibleParty coveredRepaymentInStatutoryPeriod : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.18.3" ∧
    (deemedPaymentByEligibleParty ∧ (source = "1029.8.36.166.60.9") ∧ coveredRepaymentInStatutoryPeriod)

/-- Section 1129.45.41.18.4. Verified statutory property event and the applicable timing window for a corporation and deemed payment under 1029.8.36.166.60.8. -/
def creditPropertyEvent8332 (c : Context) (deemedPaymentByEligibleParty verifiedStatutoryPropertyEventInWindow : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.18.4" ∧
    (deemedPaymentByEligibleParty ∧ (source = "1029.8.36.166.60.8") ∧ verifiedStatutoryPropertyEventInWindow)

/-- Section 1129.45.41.18.5. Verified statutory property event and the applicable timing window for a partnership member and deemed payment under 1029.8.36.166.60.9. -/
def creditPropertyEvent8333 (c : Context) (deemedPaymentByEligibleParty verifiedStatutoryPropertyEventInWindow : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.18.5" ∧
    (deemedPaymentByEligibleParty ∧ (source = "1029.8.36.166.60.9") ∧ verifiedStatutoryPropertyEventInWindow)

/-- Section 1129.45.41.18.6. Same-time assistance repayment deeming under Part I outside Division II.6.14.2.1 of Chapter III.1 of Title III of Book IX. -/
def assistanceTreatment8334 (c : Context) (qualifyingTaxPaidAsSpecified : Prop) (partIDivision : String) : Prop :=
  c.sectionApplies "1129.45.41.18.6" ∧
    (qualifyingTaxPaidAsSpecified ∧ partIDivision ≠ "II.6.14.2.1")

/-- Section 1129.45.41.18.7. Conditional application with necessary modifications of selected procedural reference section 6. -/
def proceduralReference8335 (c : Context) (noContraryRule necessaryModificationsMade : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.18.7" ∧
    (noContraryRule ∧ necessaryModificationsMade ∧ source = "6")

/-- Section 1129.45.41.18.8. Selected incorporated definition of eligible expenses points to section 1029.8.36.166.60.19. -/
def reference8336 (c : Context) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.18.8" ∧
    (source = "1029.8.36.166.60.19")

/-- Section 1129.45.41.18.9. Covered refund, other payment or allocation in the statutory repayment period for a corporation and deemed payment under 1029.8.36.166.60.27. -/
def creditRepayment8337 (c : Context) (deemedPaymentByEligibleParty coveredRepaymentInStatutoryPeriod : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.18.9" ∧
    (deemedPaymentByEligibleParty ∧ (source = "1029.8.36.166.60.27") ∧ coveredRepaymentInStatutoryPeriod)

/-- Section 1129.45.41.18.10. Covered refund, other payment or allocation in the statutory repayment period for a partnership member and deemed payment under 1029.8.36.166.60.28. -/
def creditRepayment8338 (c : Context) (deemedPaymentByEligibleParty coveredRepaymentInStatutoryPeriod : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.18.10" ∧
    (deemedPaymentByEligibleParty ∧ (source = "1029.8.36.166.60.28") ∧ coveredRepaymentInStatutoryPeriod)

/-- Section 1129.45.41.18.11. Same-time assistance repayment deeming under Part I outside Division II.6.14.2.2 of Chapter III.1 of Title III of Book IX. -/
def assistanceTreatment8339 (c : Context) (qualifyingTaxPaidAsSpecified : Prop) (partIDivision : String) : Prop :=
  c.sectionApplies "1129.45.41.18.11" ∧
    (qualifyingTaxPaidAsSpecified ∧ partIDivision ≠ "II.6.14.2.2")

/-- Section 1129.45.41.18.12. Conditional application with necessary modifications of selected procedural reference section 6. -/
def proceduralReference8340 (c : Context) (noContraryRule necessaryModificationsMade : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.18.12" ∧
    (noContraryRule ∧ necessaryModificationsMade ∧ source = "6")

/-- Section 1129.45.41.18.13. Selected incorporated definition of specified expenses and specified property points to section 1029.8.36.166.60.36. -/
def reference8341 (c : Context) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.18.13" ∧
    (source = "1029.8.36.166.60.36")

/-- Section 1129.45.41.18.14. Covered refund, other payment or allocation in the statutory repayment period for a corporation and deemed payment under 1029.8.36.166.60.48, 1029.8.36.166.60.51, 1029.8.36.166.60.52. -/
def creditRepayment8342 (c : Context) (deemedPaymentByEligibleParty coveredRepaymentInStatutoryPeriod : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.18.14" ∧
    (deemedPaymentByEligibleParty ∧ (source = "1029.8.36.166.60.48" ∨ source = "1029.8.36.166.60.51" ∨ source = "1029.8.36.166.60.52") ∧ coveredRepaymentInStatutoryPeriod)

/-- Section 1129.45.41.18.15. Covered refund, other payment or allocation in the statutory repayment period for a partnership member and deemed payment under 1029.8.36.166.60.49, 1029.8.36.166.60.51, 1029.8.36.166.60.52. -/
def creditRepayment8343 (c : Context) (deemedPaymentByEligibleParty coveredRepaymentInStatutoryPeriod : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.18.15" ∧
    (deemedPaymentByEligibleParty ∧ (source = "1029.8.36.166.60.49" ∨ source = "1029.8.36.166.60.51" ∨ source = "1029.8.36.166.60.52") ∧ coveredRepaymentInStatutoryPeriod)

/-- Section 1129.45.41.18.16. Verified statutory property event and the applicable timing window for a corporation and deemed payment under 1029.8.36.166.60.48, 1029.8.36.166.60.51, 1029.8.36.166.60.52. -/
def creditPropertyEvent8344 (c : Context) (deemedPaymentByEligibleParty verifiedStatutoryPropertyEventInWindow : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.18.16" ∧
    (deemedPaymentByEligibleParty ∧ (source = "1029.8.36.166.60.48" ∨ source = "1029.8.36.166.60.51" ∨ source = "1029.8.36.166.60.52") ∧ verifiedStatutoryPropertyEventInWindow)

/-- Section 1129.45.41.18.17. Verified statutory property event and the applicable timing window for a partnership member and deemed payment under 1029.8.36.166.60.49, 1029.8.36.166.60.51, 1029.8.36.166.60.52. -/
def creditPropertyEvent8345 (c : Context) (deemedPaymentByEligibleParty verifiedStatutoryPropertyEventInWindow : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.18.17" ∧
    (deemedPaymentByEligibleParty ∧ (source = "1029.8.36.166.60.49" ∨ source = "1029.8.36.166.60.51" ∨ source = "1029.8.36.166.60.52") ∧ verifiedStatutoryPropertyEventInWindow)

/-- Section 1129.45.41.18.18. Same-time assistance repayment deeming under Part I outside Division II.6.14.2.3 of Chapter III.1 of Title III of Book IX. -/
def assistanceTreatment8346 (c : Context) (qualifyingTaxPaidAsSpecified : Prop) (partIDivision : String) : Prop :=
  c.sectionApplies "1129.45.41.18.18" ∧
    (qualifyingTaxPaidAsSpecified ∧ partIDivision ≠ "II.6.14.2.3")

/-- Section 1129.45.41.18.19. Conditional application with necessary modifications of selected procedural reference section 6. -/
def proceduralReference8347 (c : Context) (noContraryRule necessaryModificationsMade : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.18.19" ∧
    (noContraryRule ∧ necessaryModificationsMade ∧ source = "6")

/-- Section 1129.45.41.19. Selected incorporated definition of eligible employee , qualified wages and wages points to section 1029.8.36.166.61. -/
def reference8348 (c : Context) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.19" ∧
    (source = "1029.8.36.166.61")

/-- Section 1129.45.41.20. Covered refund, other payment or allocation in the statutory repayment period for a corporation and deemed payment under 1029.8.36.166.62. -/
def creditRepayment8349 (c : Context) (deemedPaymentByEligibleParty coveredRepaymentInStatutoryPeriod : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.20" ∧
    (deemedPaymentByEligibleParty ∧ (source = "1029.8.36.166.62") ∧ coveredRepaymentInStatutoryPeriod)

/-- Section 1129.45.41.21. Same-time assistance repayment deeming under Part I outside Division II.6.14.3 of Chapter III.1 of Title III of Book IX. -/
def assistanceTreatment8350 (c : Context) (qualifyingTaxPaidAsSpecified : Prop) (partIDivision : String) : Prop :=
  c.sectionApplies "1129.45.41.21" ∧
    (qualifyingTaxPaidAsSpecified ∧ partIDivision ≠ "II.6.14.3")

/-- Section 1129.45.41.22. Conditional application with necessary modifications of selected procedural reference the first paragraph of section 549. -/
def proceduralReference8351 (c : Context) (noContraryRule necessaryModificationsMade : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.22" ∧
    (noContraryRule ∧ necessaryModificationsMade ∧ source = "549(1)")

/-- Section 1129.45.41.23. Selected incorporated definition of eligible employee and qualified wages points to section 1029.8.36.166.65. -/
def reference8352 (c : Context) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.23" ∧
    (source = "1029.8.36.166.65")

/-- Section 1129.45.41.24. Covered refund, other payment or allocation in the statutory repayment period for a corporation and deemed payment under 1029.8.36.166.66. -/
def creditRepayment8353 (c : Context) (deemedPaymentByEligibleParty coveredRepaymentInStatutoryPeriod : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.24" ∧
    (deemedPaymentByEligibleParty ∧ (source = "1029.8.36.166.66") ∧ coveredRepaymentInStatutoryPeriod)

/-- Section 1129.45.41.25. Same-time assistance repayment deeming under Part I outside Division II.6.14.4 of Chapter III.1 of Title III of Book IX. -/
def assistanceTreatment8354 (c : Context) (qualifyingTaxPaidAsSpecified : Prop) (partIDivision : String) : Prop :=
  c.sectionApplies "1129.45.41.25" ∧
    (qualifyingTaxPaidAsSpecified ∧ partIDivision ≠ "II.6.14.4")

/-- Section 1129.45.41.26. Conditional application with necessary modifications of selected procedural reference the first paragraph of section 549. -/
def proceduralReference8355 (c : Context) (noContraryRule necessaryModificationsMade : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.26" ∧
    (noContraryRule ∧ necessaryModificationsMade ∧ source = "549(1)")

/-- Section 1129.45.41.27. Selected incorporated definition of qualified expenditure points to section 1029.8.36.166.69. -/
def reference8356 (c : Context) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.27" ∧
    (source = "1029.8.36.166.69")

/-- Section 1129.45.41.28. Covered refund, other payment or allocation in the statutory repayment period for a corporation and deemed payment under 1029.8.36.166.70. -/
def creditRepayment8357 (c : Context) (deemedPaymentByEligibleParty coveredRepaymentInStatutoryPeriod : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.28" ∧
    (deemedPaymentByEligibleParty ∧ (source = "1029.8.36.166.70") ∧ coveredRepaymentInStatutoryPeriod)

/-- Section 1129.45.41.29. Same-time assistance repayment deeming under Part I outside Division II.6.14.5 of Chapter III.1 of Title III of Book IX. -/
def assistanceTreatment8358 (c : Context) (qualifyingTaxPaidAsSpecified : Prop) (partIDivision : String) : Prop :=
  c.sectionApplies "1129.45.41.29" ∧
    (qualifyingTaxPaidAsSpecified ∧ partIDivision ≠ "II.6.14.5")

/-- Section 1129.45.41.30. Conditional application with necessary modifications of selected procedural reference the first paragraph of section 549. -/
def proceduralReference8359 (c : Context) (noContraryRule necessaryModificationsMade : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.41.30" ∧
    (noContraryRule ∧ necessaryModificationsMade ∧ source = "549(1)")

/-- Section 1129.45.42. Selected incorporated definition of eligible expenses points to section 1029.8.36.167. -/
def reference8360 (c : Context) (source : String) : Prop :=
  c.sectionApplies "1129.45.42" ∧
    (source = "1029.8.36.167")

/-- Section 1129.45.43. Covered refund, other payment or allocation in the statutory repayment period for a corporation and deemed payment under 1029.8.36.168, 1029.8.36.170. -/
def creditRepayment8361 (c : Context) (deemedPaymentByEligibleParty coveredRepaymentInStatutoryPeriod : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.43" ∧
    (deemedPaymentByEligibleParty ∧ (source = "1029.8.36.168" ∨ source = "1029.8.36.170") ∧ coveredRepaymentInStatutoryPeriod)

/-- Section 1129.45.44. Covered refund, other payment or allocation in the statutory repayment period for a partnership member and deemed payment under 1029.8.36.169, 1029.8.36.171. -/
def creditRepayment8362 (c : Context) (deemedPaymentByEligibleParty coveredRepaymentInStatutoryPeriod : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.44" ∧
    (deemedPaymentByEligibleParty ∧ (source = "1029.8.36.169" ∨ source = "1029.8.36.171") ∧ coveredRepaymentInStatutoryPeriod)

/-- Section 1129.45.44.1. Same-time assistance repayment deeming under Part I outside Division II.6.15 of Chapter III.1 of Title III of Book IX. -/
def assistanceTreatment8363 (c : Context) (qualifyingTaxPaidAsSpecified : Prop) (partIDivision : String) : Prop :=
  c.sectionApplies "1129.45.44.1" ∧
    (qualifyingTaxPaidAsSpecified ∧ partIDivision ≠ "II.6.15")

/-- Section 1129.45.45. Conditional application with necessary modifications of selected procedural reference section 6. -/
def proceduralReference8364 (c : Context) (noContraryRule necessaryModificationsMade : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.45" ∧
    (noContraryRule ∧ necessaryModificationsMade ∧ source = "6")

/-- Section 1129.45.46. Qualification certificate incorporates the reference under the qualified cooperative definition. -/
def cooperativeCertificateReference (c : Context) (source : String) : Prop :=
  c.sectionApplies "1129.45.46" ∧
    (source = "726.27")

/-- Section 1129.45.47. Tax of 10% of qualifying patronage dividends for years covered by the revocation notice. -/
def cooperativeRevocationTax (c : Context) (qualificationCertificateRevoked : Prop) (base tax : Rat) : Prop :=
  c.sectionApplies "1129.45.47" ∧
    (qualificationCertificateRevoked ∧ tax = base * (10 / 100))

/-- Section 1129.45.48. Conditional application with necessary modifications of selected procedural reference the first paragraph of section 549. -/
def proceduralReference8367 (c : Context) (noContraryRule necessaryModificationsMade : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.45.48" ∧
    (noContraryRule ∧ necessaryModificationsMade ∧ source = "549(1)")

/-- Section 1129.46. Selected incorporated definition of establishment points to section 1. -/
def reference8368 (c : Context) (source : String) : Prop :=
  c.sectionApplies "1129.46" ∧
    (source = "1")

/-- Section 1129.47. Tobacco tax proration by days after February 8, 1994 and before February 9, 1997. -/
def tobaccoTaxProration (c : Context) (quebecEstablishment : Prop) (base eligibleDays totalDays tax : Rat) : Prop :=
  c.sectionApplies "1129.47" ∧
    (quebecEstablishment ∧ 0 < totalDays ∧ tax = base * (eligibleDays / totalDays))

/-- Section 1129.48. Lesser of 1993 Part IV tax and the A × B product. -/
def tobaccoTaxBase (c : Context) (partIV1993 amountA amountB base : Rat) : Prop :=
  c.sectionApplies "1129.48" ∧
    (base = (if partIV1993 ≤ amountA * amountB then partIV1993 else amountA * amountB))

/-- Section 1129.49. Payment due by the later of January 6, 1996 or the end of the second month after year-end. -/
def tobaccoTaxDeadline (c : Context) (endOfSecondMonth paymentDate : Nat) : Prop :=
  c.sectionApplies "1129.49" ∧
    (paymentDate ≤ max 19960106 endOfSecondMonth)

/-- Section 1129.50. Conditional application with necessary modifications of selected procedural reference the first paragraph of section 549. -/
def proceduralReference8372 (c : Context) (noContraryRule necessaryModificationsMade : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.50" ∧
    (noContraryRule ∧ necessaryModificationsMade ∧ source = "549(1)")

/-- Section 1129.51. Environmental trust definition uses qualifying trustees, a sole reclamation purpose, qualifying maintenance basis and an excluded-trust check. -/
def environmentalTrustCore (c : Context) (everyTrusteeQualifies solelySiteReclamation qualifyingMaintenanceBasis excludedTrust : Prop) : Prop :=
  c.sectionApplies "1129.51" ∧
    (everyTrusteeQualifies ∧ solelySiteReclamation ∧ qualifyingMaintenanceBasis ∧ ¬ excludedTrust)

/-- Section 1129.51.1. Exclusive deemed residence in the province where the site is situated. -/
def environmentalTrustResidence (c : Context) (environmentalTrust : Prop) (province siteProvince : String) : Prop :=
  c.sectionApplies "1129.51.1" ∧
    (environmentalTrust ∧ province = siteProvince)

/-- Section 1129.52. Environmental trust liability at Québec year-end excluding trusts within section 998(p) or (q), with statutory rate times base. -/
def environmentalTrustTax (c : Context) (residentQuebecAtYearEnd exemptUnder998pq : Prop) (statutoryRate statutoryBase tax : Rat) : Prop :=
  c.sectionApplies "1129.52" ∧
    (residentQuebecAtYearEnd ∧ ¬ exemptUnder998pq ∧ tax = statutoryRate * statutoryBase)

/-- Section 1129.53. Environmental trust return and estimate by filing-due date and payment by balance-due day. -/
def environmentalTrustDeadlines (c : Context) (quebecTrustAtYearEnd prescribedReturnWithEstimate : Prop) (filed filingDue paid balanceDue : Nat) : Prop :=
  c.sectionApplies "1129.53" ∧
    (quebecTrustAtYearEnd ∧ prescribedReturnWithEstimate ∧ filed ≤ filingDue ∧ paid ≤ balanceDue)

/-- Section 1129.54. Conditional application with necessary modifications of selected procedural reference section 1000. -/
def proceduralReference8377 (c : Context) (noContraryRule necessaryModificationsMade : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.54" ∧
    (noContraryRule ∧ necessaryModificationsMade ∧ source = "1000")

/-- Section 1129.54.1. Selected incorporated definition of eligible horse points to section 1029.8.36.53.1. -/
def reference8378 (c : Context) (source : String) : Prop :=
  c.sectionApplies "1129.54.1" ∧
    (source = "1029.8.36.53.1")

/-- Section 1129.54.2. Later-year repayment trigger for qualified eligible-horse expenditure credited under section 1029.8.36.53.2. -/
def horseExpenditureRecapture (c : Context) (deemedPaymentUnder53_2 qualifyingHorseExpenseRepayment : Prop) (originalYear repaymentYear : Nat) : Prop :=
  c.sectionApplies "1129.54.2" ∧
    (deemedPaymentUnder53_2 ∧ qualifyingHorseExpenseRepayment ∧ originalYear < repaymentYear)

/-- Section 1129.54.3. Conditional application with necessary modifications of selected procedural reference the first paragraph of section 549. -/
def proceduralReference8380 (c : Context) (noContraryRule necessaryModificationsMade : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.54.3" ∧
    (noContraryRule ∧ necessaryModificationsMade ∧ source = "549(1)")

/-- Section 1129.55. Eligible university entity incorporates paragraph 1029.8.1(f). -/
def universityResearchEntitySource (c : Context) (source : String) : Prop :=
  c.sectionApplies "1129.55" ∧
    (source = "1029.8.1(f)")

/-- Section 1129.56. First qualifying surety payment places recapture in the foundation’s year containing the second anniversary. -/
def firstResearchSuretyPayment (c : Context) (qualifyingResearchSurety firstPaymentUnderSurety : Prop) (secondAnniversary yearStart yearEnd : Nat) : Prop :=
  c.sectionApplies "1129.56" ∧
    (qualifyingResearchSurety ∧ firstPaymentUnderSurety ∧ yearStart ≤ secondAnniversary ∧ secondAnniversary ≤ yearEnd)

/-- Section 1129.57. University foundation return, estimate and payment within 60 days after year-end. -/
def foundationReturnDeadline (c : Context) (requiredTax returnWithEstimateAndPayment : Prop) (daysAfterYearEnd : Nat) : Prop :=
  c.sectionApplies "1129.57" ∧
    (requiredTax ∧ returnWithEstimateAndPayment ∧ daysAfterYearEnd ≤ 60)

/-- Section 1129.58. Conditional application with necessary modifications of selected procedural reference section 1001. -/
def proceduralReference8384 (c : Context) (noContraryRule necessaryModificationsMade : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.58" ∧
    (noContraryRule ∧ necessaryModificationsMade ∧ source = "1001")

/-- Section 1129.59. Selected incorporated definition of flow-through share points to section 359.1. -/
def reference8385 (c : Context) (source : String) : Prop :=
  c.sectionApplies "1129.59" ∧
    (source = "359.1")

/-- Section 1129.60. February–December flow-through renunciation formula before any generally applicable adjustment. -/
def renunciationMonthlyFormula (c : Context) (purportedRenunciationUnderScheme exceptionApplies : Prop) (month : Nat) (amountA amountB rateC rateD rawTax : Rat) : Prop :=
  c.sectionApplies "1129.60" ∧
    (purportedRenunciationUnderScheme ∧ ¬ exceptionApplies ∧ 2 ≤ month ∧ month ≤ 12 ∧ rawTax = ((amountA - amountB) / 2) * (rateC / 12 + rateD / 10))

/-- Section 1129.60.1. February–December coverage for qualifying following-year expenses deemed incurred at the preceding year-end. -/
def followingYearExpenseRenunciation (c : Context) (purportedRenunciation followingYearExpense deemedPriorYearEnd : Prop) (month : Nat) : Prop :=
  c.sectionApplies "1129.60.1" ∧
    (purportedRenunciation ∧ followingYearExpense ∧ deemedPriorYearEnd ∧ 2 ≤ month ∧ month ≤ 12)

/-- Section 1129.61. Return, monthly estimates and payments before March 1 of the following calendar year. -/
def renunciationReturnDeadline (c : Context) (monthTaxRequired returnMonthlyEstimatesAndPayment : Prop) (completed nextMarchFirst : Nat) : Prop :=
  c.sectionApplies "1129.61" ∧
    (monthTaxRequired ∧ returnMonthlyEstimatesAndPayment ∧ completed < nextMarchFirst)

/-- Section 1129.61.1. Strict agreement-date boundaries for temporary expense-incurrence deeming. -/
def renunciationTransitionAgreement (c : Context) (agreementSection359_8 : Prop) (agreementDate : Nat) : Prop :=
  c.sectionApplies "1129.61.1" ∧
    (agreementSection359_8 ∧ 20181231 < agreementDate ∧ agreementDate < 20210101)

/-- Section 1129.62. Conditional application with necessary modifications of selected procedural reference section 1001. -/
def proceduralReference8390 (c : Context) (noContraryRule necessaryModificationsMade : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.62" ∧
    (noContraryRule ∧ necessaryModificationsMade ∧ source = "1001")

/-- Section 1129.63. Accumulated income payment incorporates section 890.15. -/
def educationAccumulationDefinition (c : Context) (source : String) : Prop :=
  c.sectionApplies "1129.63" ∧
    (source = "890.15")

/-- Section 1129.64. Eight per cent applied to the supplied statutory A+B−C base for a person outside the exemption. -/
def accumulatedIncomeRawFormula (c : Context) (notExemptPublicPrimaryCaregiver : Prop) (base tax : Rat) : Prop :=
  c.sectionApplies "1129.64" ∧
    (notExemptPublicPrimaryCaregiver ∧ tax = base * (8 / 100))

/-- Section 1129.65. Return with estimate and payment by the filing-due date. -/
def accumulatedIncomeReturn (c : Context) (taxDue returnWithEstimateAndPayment : Prop) (completed filingDue : Nat) : Prop :=
  c.sectionApplies "1129.65" ∧
    (taxDue ∧ returnWithEstimateAndPayment ∧ completed ≤ filingDue)

/-- Section 1129.66. Conditional application with necessary modifications of selected procedural reference section 1001. -/
def proceduralReference8394 (c : Context) (noContraryRule necessaryModificationsMade : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.66" ∧
    (noContraryRule ∧ necessaryModificationsMade ∧ source = "1001")

/-- Section 1129.66.1. Education savings incentive incorporates the first paragraph of section 1029.8.128. -/
def educationIncentiveDefinition (c : Context) (source : String) : Prop :=
  c.sectionApplies "1129.66.1" ∧
    (source = "1029.8.128")

/-- Section 1129.66.2. Credited withdrawal triggers trust tax if outside the protected withdrawal or transfer cases and no beneficiary is eligible for an assistance payment. -/
def educationWithdrawalRecapture (c : Context) (creditedContributionWithdrawn eligibleWithdrawal transferToAnotherPlan anyBeneficiaryEligible : Prop) : Prop :=
  c.sectionApplies "1129.66.2" ∧
    (creditedContributionWithdrawn ∧ ¬ eligibleWithdrawal ∧ ¬ transferToAnotherPlan ∧ ¬ anyBeneficiaryEligible)

/-- Section 1129.66.3. Beneficiary tax on attributable assistance above $3,600. -/
def educationAssistanceExcess (c : Context) (attributableAssistance tax : Rat) : Prop :=
  c.sectionApplies "1129.66.3" ∧
    (3600 < attributableAssistance ∧ tax = attributableAssistance - 3600)

/-- Section 1129.66.4. Lesser-of account cap and statutory ratio after a listed event. -/
def educationEventAccountCap (c : Context) (verifiedListedEvent : Prop) (balance amountA amountB amountC amountD tax : Rat) : Prop :=
  c.sectionApplies "1129.66.4" ∧
    (verifiedListedEvent ∧ 0 < amountB + amountC + amountD ∧ tax = (if balance ≤ amountA * amountB / (amountB + amountC + amountD) then balance else amountA * amountB / (amountB + amountC + amountD)))

/-- Section 1129.66.5. Increase-amount overpayment and addition of a non-sibling beneficiary trigger special trust tax. -/
def educationUnrelatedNewBeneficiary (c : Context) (increaseOverpayment newBeneficiary neitherSiblingOfOtherBeneficiaries : Prop) : Prop :=
  c.sectionApplies "1129.66.5" ∧
    (increaseOverpayment ∧ newBeneficiary ∧ neitherSiblingOfOtherBeneficiaries)

/-- Section 1129.66.6. Trust return, estimate and payment by filing-due date. -/
def educationTrustReturn (c : Context) (taxDue returnWithEstimateAndPayment : Prop) (completed filingDue : Nat) : Prop :=
  c.sectionApplies "1129.66.6" ∧
    (taxDue ∧ returnWithEstimateAndPayment ∧ completed ≤ filingDue)

/-- Section 1129.66.7. Beneficiary payment by balance-due day. -/
def educationBeneficiaryPayment (c : Context) (annualTaxDue : Prop) (paid balanceDue : Nat) : Prop :=
  c.sectionApplies "1129.66.7" ∧
    (annualTaxDue ∧ paid ≤ balanceDue)

/-- Section 1129.66.8. Conditional application with necessary modifications of selected procedural reference section 1000. -/
def proceduralReference8402 (c : Context) (noContraryRule necessaryModificationsMade : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.66.8" ∧
    (noContraryRule ∧ necessaryModificationsMade ∧ source = "1000")

/-- Section 1129.66.9. Raw algebraic excess profit sharing amount from statutory A and B. -/
def profitSharingPlanRawExcess (c : Context) (amountA amountB rawExcess : Rat) : Prop :=
  c.sectionApplies "1129.66.9" ∧
    (rawExcess = amountA - (20 / 100) * amountB)

/-- Section 1129.66.10. Specified employee tax at section 750(d) rate times the aggregate excess. -/
def profitSharingPlanTax (c : Context) (specifiedEmployeeWithExcess : Prop) (topRate aggregateExcess tax : Rat) : Prop :=
  c.sectionApplies "1129.66.10" ∧
    (specifiedEmployeeWithExcess ∧ tax = topRate * aggregateExcess)

/-- Section 1129.66.11. Minister’s discretionary power to waive or cancel all or part of the tax on just-and-equitable grounds. -/
def ministerialProfitSharingRelief (c : Context) (otherwiseLiable ministerConsidersJustEquitable : Prop) : Prop :=
  c.sectionApplies "1129.66.11" ∧
    (otherwiseLiable ∧ ministerConsidersJustEquitable)

/-- Section 1129.66.12. Prescribed return by filing-due date and payment by balance-due day. -/
def profitSharingReturnAndPayment (c : Context) (requiredTax prescribedReturn : Prop) (filed filingDue paid balanceDue : Nat) : Prop :=
  c.sectionApplies "1129.66.12" ∧
    (requiredTax ∧ prescribedReturn ∧ filed ≤ filingDue ∧ paid ≤ balanceDue)

/-- Section 1129.66.13. Conditional application with necessary modifications of selected procedural reference section 1001. -/
def proceduralReference8407 (c : Context) (noContraryRule necessaryModificationsMade : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.66.13" ∧
    (noContraryRule ∧ necessaryModificationsMade ∧ source = "1001")

/-- Section 1129.67. Artistic annuity payment definition includes payment under the qualifying contract or a section 312(d.1) amount. -/
def artisticAnnuityPaymentDefinition (c : Context) (annuityUnderQualifyingContract section312d1 : Prop) : Prop :=
  c.sectionApplies "1129.67" ∧
    (annuityUnderQualifyingContract ∨ section312d1)

/-- Section 1129.68. Recipient tax at 25.75% of the qualifying artistic annuity payment. -/
def artisticAnnuityTax (c : Context) (individualReceivedQualifyingPayment : Prop) (base tax : Rat) : Prop :=
  c.sectionApplies "1129.68" ∧
    (individualReceivedQualifyingPayment ∧ tax = base * (2575 / 10000))

/-- Section 1129.69. Conditional application with necessary modifications of selected procedural reference section 1001. -/
def proceduralReference8410 (c : Context) (noContraryRule necessaryModificationsMade : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.69" ∧
    (noContraryRule ∧ necessaryModificationsMade ∧ source = "1001")

/-- Section 1129.69.1. Registered pledge incorporates the first paragraph of section 752.0.10.1. -/
def registeredPledgeDefinition (c : Context) (source : String) : Prop :=
  c.sectionApplies "1129.69.1" ∧
    (source = "752.0.10.1")

/-- Section 1129.69.2. Default-year liability after a prior pledge deduction if the pledge is deemed never registered. -/
def registeredPledgeDefaultTax (c : Context) (claimedPledgeDeduction deemedNeverRegisteredInDefaultYear : Prop) : Prop :=
  c.sectionApplies "1129.69.2" ∧
    (claimedPledgeDeduction ∧ deemedNeverRegisteredInDefaultYear)

/-- Section 1129.69.3. Individual return with estimate and payment by filing-due date. -/
def registeredPledgeReturn (c : Context) (requiredTax prescribedReturnWithEstimateAndPayment : Prop) (completed filingDue : Nat) : Prop :=
  c.sectionApplies "1129.69.3" ∧
    (requiredTax ∧ prescribedReturnWithEstimateAndPayment ∧ completed ≤ filingDue)

/-- Section 1129.69.4. Conditional application with necessary modifications of selected procedural reference section 1001. -/
def proceduralReference8414 (c : Context) (noContraryRule necessaryModificationsMade : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.69.4" ∧
    (noContraryRule ∧ necessaryModificationsMade ∧ source = "1001")

/-- Section 1129.70. Direct Canadian immovable, resource and timber resource property cases of the SIFT definition. -/
def siftImmovableAndResourceDirectCases (c : Context) (canadianImmovable canadianResourceProperty timberResourceProperty : Prop) : Prop :=
  c.sectionApplies "1129.70" ∧
    (canadianImmovable ∨ canadianResourceProperty ∨ timberResourceProperty)

/-- Section 1129.70.1. One second-paragraph gate is affiliation or qualifying source securities above 10% of equity value. -/
def siftParentSecurityThreshold (c : Context) (affiliated qualifyingSecurities : Prop) (holdingsValue sourceEquityValue : Rat) : Prop :=
  c.sectionApplies "1129.70.1" ∧
    (affiliated ∨ (qualifyingSecurities ∧ sourceEquityValue / 10 < holdingsValue))

/-- Section 1129.70.2. Qualifying interest-rate hedge revenue branch of the real estate investment trust deeming. -/
def reitHedgeRevenueGate (c : Context) (includedInDeterminedRevenue qualifyingInterestRateHedge : Prop) : Prop :=
  c.sectionApplies "1129.70.2" ∧
    (includedInDeterminedRevenue ∧ qualifyingInterestRateHedge)

/-- Section 1129.71. Tax applies the basic rate to taxable distributions for a SIFT trust or taxable non-portfolio earnings for a SIFT partnership. -/
def siftEntityTax (c : Context) (siftEntityWithQuebecEstablishment : Prop) (trust : Bool) (distributions earnings rateValue tax : Rat) : Prop :=
  c.sectionApplies "1129.71" ∧
    (siftEntityWithQuebecEstablishment ∧ tax = (if trust then distributions else earnings) * rateValue)

/-- Section 1129.72. Section excluded from the SIFT tax Part. -/
def siftExcludedSection (c : Context) (source : String) : Prop :=
  c.sectionApplies "1129.72" ∧
    (source = "603.1")

/-- Section 1129.73. Member return and estimate due by the partnership return deadline determined under regulation. -/
def siftMemberReturn (c : Context) (memberOfLiableSiftPartnership prescribedReturnWithEstimate : Prop) (filed regulationDeadline : Nat) : Prop :=
  c.sectionApplies "1129.73" ∧
    (memberOfLiableSiftPartnership ∧ prescribedReturnWithEstimate ∧ filed ≤ regulationDeadline)

/-- Section 1129.74. Authorized member’s compliant filing is deemed the filing of each member for the year. -/
def authorizedSiftReturn (c : Context) (authorizedMember timelyCompliantReturn : Prop) : Prop :=
  c.sectionApplies "1129.74" ∧
    (authorizedMember ∧ timelyCompliantReturn)

/-- Section 1129.75. Conditional application with necessary modifications of selected procedural reference section 647. -/
def proceduralReference8422 (c : Context) (noContraryRule necessaryModificationsMade : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.75" ∧
    (noContraryRule ∧ necessaryModificationsMade ∧ source = "647")

/-- Section 1129.76. SIFT partnership tax payable by its statutory balance-due day. -/
def siftPartnershipPayment (c : Context) (taxDue : Prop) (paid partnershipBalanceDue : Nat) : Prop :=
  c.sectionApplies "1129.76" ∧
    (taxDue ∧ paid ≤ partnershipBalanceDue)

/-- Section 1129.77. Specified immovable definition uses Québec location and principal gross-rent production purpose. -/
def specifiedQuebecRentalProperty (c : Context) (quebecImmovable principallyUsedToEarnGrossRent : Prop) : Prop :=
  c.sectionApplies "1129.77" ∧
    (quebecImmovable ∧ principallyUsedToEarnGrossRent)

/-- Section 1129.78. Specified trust tax at 4.47% of property income from specified rentals. -/
def specifiedTrustRentalTax (c : Context) (specifiedTrustWithDirectOrPartnershipProperty : Prop) (base tax : Rat) : Prop :=
  c.sectionApplies "1129.78" ∧
    (specifiedTrustWithDirectOrPartnershipProperty ∧ tax = base * (447 / 10000))

/-- Section 1129.79. Raw excess of eligible rental income over rental loss after the subsection 1089 inclusion and loss exclusions. -/
def specifiedRentalIncomeRawExcess (c : Context) (otherwiseIncluded remainingRentalLoss fullRentalIncome rawExcess : Rat) : Prop :=
  c.sectionApplies "1129.79" ∧
    (rawExcess = fullRentalIncome - otherwiseIncluded - remainingRentalLoss)

/-- Section 1129.80. Selected deemed disposition branch for a trust becoming resident in Canada. -/
def newResidentTrustDeemedDisposition (c : Context) (becomesResident ownedSpecifiedImmovableAtDisposition : Prop) (deemedProceeds fairMarketValue : Rat) : Prop :=
  c.sectionApplies "1129.80" ∧
    (becomesResident ∧ ownedSpecifiedImmovableAtDisposition ∧ deemedProceeds = fairMarketValue)

/-- Section 1129.81. Conditional application with necessary modifications of selected procedural reference section 647. -/
def proceduralReference8428 (c : Context) (noContraryRule necessaryModificationsMade : Prop) (source : String) : Prop :=
  c.sectionApplies "1129.81" ∧
    (noContraryRule ∧ necessaryModificationsMade ∧ source = "647")

/-- Section 1130. Annual qualification certificate incorporates the first paragraph of section 737.18.14. -/
def annualQualificationCertificateSource (c : Context) (source : String) : Prop :=
  c.sectionApplies "1130" ∧
    (source = "737.18.14")

/-- Section 1130.1. Association determination incorporates sections 21.20–21.25 and 781.1. -/
def capitalTaxAssociatedCorporation (c : Context) (associatedUnderReferencedRules : Prop) : Prop :=
  c.sectionApplies "1130.1" ∧
    (associatedUnderReferencedRules)

/-- Section 1130.2. Default effective-date deeming for a replacement certificate. -/
def capitalTaxCertificateReplacement (c : Context) (replacementByAuthorizedActor moreSpecificRule newDocumentProvidesOtherDate : Prop) (oldEffective newEffective : Nat) : Prop :=
  c.sectionApplies "1130.2" ∧
    (replacementByAuthorizedActor ∧ ¬ moreSpecificRule ∧ ¬ newDocumentProvidesOtherDate ∧ newEffective = oldEffective)

/-- Section 1131. Québec establishment gate and ordinary financial-statement versus authorized foreign bank base. -/
def paidUpCapitalTaxBase (c : Context) (quebecEstablishment : Prop) (foreignBank : Bool) (financialStatementCapital bankCapital base : Rat) : Prop :=
  c.sectionApplies "1131" ∧
    (quebecEstablishment ∧ base = (if foreignBank then bankCapital else financialStatementCapital))

/-- Section 1132. Paragraph (a) tax is paid-up capital times section 1132.4 rate. -/
def capitalTaxFinancialInstitutionBranch (c : Context) (listedFinancialCorporation : Prop) (paidUpCapital rateUnder1132_4 tax : Rat) : Prop :=
  c.sectionApplies "1132" ∧
    (listedFinancialCorporation ∧ tax = paidUpCapital * rateUnder1132_4)

/-- Section 1132.4. Single-calendar-year capital tax percentages for 2005–2010. -/
def financialCapitalTaxBaseRates (c : Context) (startYear endYear : Nat) (rateValue : Rat) : Prop :=
  c.sectionApplies "1132.4" ∧
    (startYear = endYear ∧ ((startYear = 2005 ∧ rateValue = 1200 / 100000) ∨ (startYear = 2006 ∧ rateValue = 1050 / 100000) ∨ (startYear = 2007 ∧ rateValue = 980 / 100000) ∨ (startYear = 2008 ∧ rateValue = 720 / 100000) ∨ (startYear = 2009 ∧ rateValue = 480 / 100000) ∨ (startYear = 2010 ∧ rateValue = 240 / 100000)))

/-- Section 1132.5. Single-calendar-year capital tax percentages for 2005–2010. -/
def ordinaryCapitalTaxBaseRates (c : Context) (startYear endYear : Nat) (rateValue : Rat) : Prop :=
  c.sectionApplies "1132.5" ∧
    (startYear = endYear ∧ ((startYear = 2005 ∧ rateValue = 600 / 100000) ∨ (startYear = 2006 ∧ rateValue = 525 / 100000) ∨ (startYear = 2007 ∧ rateValue = 490 / 100000) ∨ (startYear = 2008 ∧ rateValue = 360 / 100000) ∨ (startYear = 2009 ∧ rateValue = 240 / 100000) ∨ (startYear = 2010 ∧ rateValue = 120 / 100000)))

/-- Section 1133. Tax apportioned by verified Québec business share when there is an establishment outside Québec. -/
def capitalTaxOutsideQuebec (c : Context) (outsideEstablishment : Prop) (establishedTax quebecShare tax : Rat) : Prop :=
  c.sectionApplies "1133" ∧
    (outsideEstablishment ∧ tax = establishedTax * quebecShare)

/-- Section 1134. Tax year shorter than 359 days prorates otherwise payable tax over 365 days. -/
def shortCapitalTaxYear (c : Context) (days : Nat) (otherwiseTax tax : Rat) : Prop :=
  c.sectionApplies "1134" ∧
    (days < 359 ∧ tax = otherwiseTax * (Std.Internal.mkRat days 1 / 365))

end QuebecLaw.TaxationAct.Provisions8291To8440
