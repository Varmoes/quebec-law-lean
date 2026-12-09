# Termination, renewal, and rent arrears

[General leases](README.md) · [Coverage home](../../README.md)

All provisions on this page are indexed and have partial Lean models that pass
mechanical checks. The dates come from the bilingual XML's publisher metadata.
Exact version applicability and legal review remain pending.

| Provision | Modeled scope | Publisher date FR / EN | Remaining work |
|---|---|---|---|
| CCQ-1991, art. 1877 | Default fixed-term expiry and indeterminate-term resiliation. | `19990401` / `20140501` | Integrate with mandatory renewal and special residential rules. |
| CCQ-1991, art. 1878 | Express renewal and potential tacit renewal for an immovable lease. | `19990401` / `20140501` | Determine effective expression or consent. |
| CCQ-1991, art. 1879 | Tacit renewal after over ten days without opposition and renewal duration and conditions. | `19990401` / `19990401` | Compute dates and assess occupancy and opposition. Apply special regimes. |
| CCQ-1991, art. 1880 | One-hundred-year limit on lease duration, modeled for whole years. | `19990401` / `19990401` | Model precise length and non-whole-year boundaries. |
| CCQ-1991, art. 1881 | Third-party security given for the original obligations does not extend upon renewal. | `19990401` / `19990401` | Classify the instrument and any renewed security. |
| CCQ-1991, art. 1882 | Indeterminate lease notice period follows payment period up to three months, with ten days for movables. | `19990401` / `20151101` | Compute and validate notice dates, payment period and special-regime scope. |
| CCQ-1991, art. 1883 | Pre-judgment cure in a nonpayment proceeding through payment of rent, costs and applicable interest. | `20110401` / `20110401` | Calculate the section 28 rate or lower agreed rate and payments. Determine whether an independent resiliation ground remains. |
| CCQ-1991, art. 1884 | Death alone does not resiliate the lease. | `19990401` / `19990401` | Apply separate succession rules and effective notices. |

[Civil Code, articles 1877–1884](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1877)
· [Model](../../../QuebecLaw/GeneralLease/GeneralLeaseTermination.lean)
· [Examples](../../../QuebecLaw/GeneralLease/GeneralLeaseTerminationExamples.lean)
