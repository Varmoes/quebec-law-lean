# Original Savings and Credit Unions Act tariff

[Financial cooperatives](README.md) · [Coverage home](../README.md)

Order in Council 1703-91 of December 11, 1991 enacted the three-section tariff under C-4.1, s. 516(1). It appeared December 24, 1991 in Part 2 of the Gazette officielle du Québec, vol. 123, no. 52. The express 15-day commencement period ended January 8, 1992. Order in Council 272-93 changed the original rates with effect from April 1, 1993. The model requires verified historical applicability and bounds the original fee schedule by those dates. [French Gazette, pp. 7088–7089](https://numerique.banq.qc.ca/patrimoine/details/52327/2362708) · [English Gazette, pp. 4978–4979](https://numerique.banq.qc.ca/patrimoine/details/52327/2362761) · [French 1993 amendment, pp. 2195–2196](https://numerique.banq.qc.ca/patrimoine/details/52327/2362991) · [English 1993 amendment, pp. 1815–1816](https://numerique.banq.qc.ca/patrimoine/details/52327/2363045)

This is archived predecessor coverage. The AMF identifies a tariff under C-67.3, r. 3, with an April 1, 2002 date. Order in Council 690-2001 replaced C-4.1 effective July 1, 2001. C-67.3, s. 723 preserves instruments made under repealed provisions to the extent they remain consistent and until replaced or repealed. Confirm the tariff's consolidated text and history before applying a later version. [2001 commencement order, English Gazette p. 2639](https://www.publicationsduquebec.gouv.qc.ca/fileadmin/gazette/pdf_encrypte/gaz_entiere/0124-A.pdf)

[Lean models](../../QuebecLaw/FinancialCooperatives/HistoricalSavingsAndCreditUnionsTariff.lean) · [Checked examples](../../QuebecLaw/FinancialCooperatives/HistoricalSavingsAndCreditUnionsTariffExamples.lean)

| Provision | Status | Gazette FR / EN pages | Modeled scope and remaining work |
| --- | --- | --- | --- |
| O.C. 1703-91, s. 1 | Partially modeled | 7089 / 4978–4979 | `FeeCategory` and `originalFeeDollars` record the $200, $100, $50 and $30 amounts. `originalFeeVersionApplies` guards the original schedule. Identify the applicant and classify each formality, including revocation of dissolution. |
| O.C. 1703-91, s. 2 | Partially modeled | 7089 / 4979 | `feeDueAtApplication` captures when a fee is payable on applying for a covered formality or procedure. Verify the nature of the application and the applicable fee schedule. |
| O.C. 1703-91, s. 3 | Partially modeled | 7089 / 4979 | `originalCommencementYYYYMMDD` records January 8, 1992, the fifteenth day following publication. Formalize historical version selection beyond the original schedule. |

Independent legal review remains open.
