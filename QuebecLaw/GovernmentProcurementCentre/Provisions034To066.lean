/-! Partial models for C-7.01 archive positions 34–66. -/

namespace QuebecLaw.GovernmentProcurementCentre.Provisions034To066

/-- Section 34. Written reporting to own authority and Treasury Board Chair. -/
def committeeReportsNonCompliance (applies : Prop) (committee discoversNonCompliance inWriting reportedToOwnAuthority reportedToTreasuryChair : Prop) : Prop :=
  applies ∧ (committee ∧ discoversNonCompliance ∧ inWriting ∧ reportedToOwnAuthority ∧ reportedToTreasuryChair)

/-- Section 35. Public Service Act appointment requirement. -/
def personnelAppointmentCompliant (applies : Prop) (centrePersonnel appointedUnderPublicServiceAct : Prop) : Prop :=
  applies ∧ (centrePersonnel ∧ appointedUnderPublicServiceAct)

/-- Section 36. Tariff or other remuneration set by regulation and approved by Treasury Board. -/
def tariffApprovalMet (applies : Prop) (madeByCentreRegulation serviceRemuneration treasuryBoardApproval : Prop) : Prop :=
  applies ∧ (madeByCentreRegulation ∧ serviceRemuneration ∧ treasuryBoardApproval)

/-- Section 37. Discretionary guarantee or advance authorization. -/
def supportAuthority (applies : Prop) (governmentTermsMet guaranteeLoanOrObligation authorizeFinanceAdvanceForObligationsOrMission : Prop) : Prop :=
  applies ∧ (governmentTermsMet ∧ (guaranteeLoanOrObligation ∨ authorizeFinanceAdvanceForObligationsOrMission))

/-- Section 38. Four categories that require Government authorization. -/
def governmentAuthorizationRequired (applies : Prop) (overLoanCap impermissibleCommitment impermissibleAssetTransaction conditionalGiftOrLegacy : Prop) : Prop :=
  applies ∧ (overLoanCap ∨ impermissibleCommitment ∨ impermissibleAssetTransaction ∨ conditionalGiftOrLegacy)

/-- Section 39. Centre retains surplus unless Government decides otherwise. -/
def centreRetainsSurplus (applies : Prop) (surplus governmentDecidesOtherwise : Prop) : Prop :=
  applies ∧ (surplus ∧ ¬ governmentDecidesOtherwise)

/-- Section 40. Fiscal year ends March 31. -/
def fiscalYearEnd (applies : Prop) (month day : Nat) : Prop :=
  applies ∧ (month = 3 ∧ day = 31)

/-- Section 42. September 30 filing and alternate tabling deadlines. -/
def statementsAndReportFiledTimely (applies : Prop) (filedWithTreasuryChair precedingFiscalYear bothDocuments : Prop) (filingMonthDay : Nat) : Prop :=
  applies ∧ (filedWithTreasuryChair ∧ precedingFiscalYear ∧ bothDocuments ∧ filingMonthDay ≤ 930)

/-- Section 42. September 30 filing and alternate tabling deadlines. -/
def financialStatementTablingTimely (applies : Prop) (chairTabled assemblySitting : Prop) (daysFromReceipt daysFromResumption : Nat) : Prop :=
  applies ∧ (chairTabled ∧ ((assemblySitting ∧ daysFromReceipt ≤ 30) ∨ (¬ assemblySitting ∧ daysFromResumption ≤ 15)))

/-- Section 43. Annual audit or audit ordered by Government. -/
def auditorGeneralAuditRequired (applies : Prop) (annualAuditDue governmentOrdered : Prop) : Prop :=
  applies ∧ (annualAuditDue ∨ governmentOrdered)

/-- Section 44. Duty to supply requested information or reports. -/
def informationMustBeSent (applies : Prop) (requiredByTreasuryChair concernsCentreActivities : Prop) : Prop :=
  applies ∧ (requiredByTreasuryChair ∧ concernsCentreActivities)

/-- Section 45. Authorized application of A-6.01 Chapter II as if the Centre were designated. -/
def publicAdministrationChapterApplies (applies : Prop) (isCentre chapterII : Prop) : Prop :=
  applies ∧ (isCentre ∧ chapterII)

/-- Section 46. Discretionary compliance audit and written designation. -/
def auditAuthorized (applies : Prop) (treasuryChairConsidersAdvisable conductedByChair designatedInWriting : Prop) : Prop :=
  applies ∧ (treasuryChairConsidersAdvisable ∧ (conductedByChair ∨ designatedInWriting))

/-- Section 47. Provide requested information or documents considered necessary for audit. -/
def recordsRequiredForAudit (applies : Prop) (bodyBeingAudited requestedByChairOrDesignee deemedNecessary : Prop) : Prop :=
  applies ∧ (bodyBeingAudited ∧ requestedByChairOrDesignee ∧ deemedNecessary)

/-- Section 48. Chair's discretionary post-recommendation corrective and follow-up authority. -/
def correctiveMeasureMayBeRequired (applies : Prop) (chairPresentedRecommendations affectedCentreOrPublicBody statutoryCorrectiveFollowUpOrBoardMeasure : Prop) : Prop :=
  applies ∧ (chairPresentedRecommendations ∧ affectedCentreOrPublicBody ∧ statutoryCorrectiveFollowUpOrBoardMeasure)

/-- Section 49. Succession for entrusted functions. -/
def sharedServicesSuccession (applies : Prop) (sharedServicesCentre entitlementOrObligation concernsEntrustedFunction : Prop) : Prop :=
  applies ∧ (sharedServicesCentre ∧ entitlementOrObligation ∧ concernsEntrustedFunction)

/-- Section 50. Centre succeeds to rights and obligations of both identified joint procurement groups. -/
def jointProcurementGroupSuccession (applies : Prop) (easternOrWesternGroup rightsOrObligations : Prop) : Prop :=
  applies ∧ (easternOrWesternGroup ∧ rightsOrObligations)

/-- Section 51. Identified SigmaSanté contracts continue through Centre succession. -/
def sigmaSanteContractSuccession (applies : Prop) (sigmaSante procurementContract treasuryChairIdentified : Prop) : Prop :=
  applies ∧ (sigmaSante ∧ procurementContract ∧ treasuryChairIdentified)

/-- Section 52. Section 50 dissolutions and default residual assets transfer. -/
def groupDissolved (applies : Prop) (section50Group : Prop) : Prop :=
  applies ∧ (section50Group)

/-- Section 52. Section 50 dissolutions and default residual assets transfer. -/
def residualAssetsDevolveToChair (applies : Prop) (section50Group remainingAsset identifiedAsException : Prop) : Prop :=
  applies ∧ (section50Group ∧ remainingAsset ∧ ¬ identifiedAsException)

/-- Section 53. Succession for identified Collecto procurement contracts. -/
def collectoContractSuccession (applies : Prop) (collecto procurementContract treasuryChairIdentified : Prop) : Prop :=
  applies ∧ (collecto ∧ procurementContract ∧ treasuryChairIdentified)

/-- Section 54. Transfer without formality for eligible shared services employees identified by August 31, 2020. -/
def sharedServicesEmployeeTransferred (applies : Prop) (employee entrustedFunction identifiedByChair : Prop) (identificationDate : Nat) : Prop :=
  applies ∧ (employee ∧ entrustedFunction ∧ identifiedByChair ∧ identificationDate ≤ 20200831)

/-- Section 55. Three transfer routes. -/
def employeesTransferred (applies : Prop) (easternOrWesternGroupEmployee collectoOrSigmaEmployee collectoSecondeeWithEducationNetworkHome relatedFunction chairIdentifiedByCutoff : Prop) : Prop :=
  applies ∧ (easternOrWesternGroupEmployee ∨ ((collectoOrSigmaEmployee ∨ collectoSecondeeWithEducationNetworkHome) ∧ relatedFunction ∧ chairIdentifiedByCutoff))

/-- Section 56. Transfer of relevant records from listed predecessors. -/
def recordsTransferred (applies : Prop) (listedPredecessorRecord relatesToEntrustedFunctions : Prop) : Prop :=
  applies ∧ (listedPredecessorRecord ∧ relatesToEntrustedFunctions)

/-- Section 57. Joins related proceedings without continuance of suit. -/
def centreSucceedsAsParty (applies : Prop) (listedPredecessorParty relatesToEntrustedFunctions : Prop) : Prop :=
  applies ∧ (listedPredecessorParty ∧ relatesToEntrustedFunctions)

/-- Section 58. Continuity before earlier ending date. -/
def transitionalSupplyDuty (applies : Prop) (providedByListedPredecessorOn20200831 relatedToEntrustedFunctions : Prop) (date contraryOrderEffectiveDate : Nat) : Prop :=
  applies ∧ (providedByListedPredecessorOn20200831 ∧ relatedToEntrustedFunctions ∧ date < min 20210221 contraryOrderEffectiveDate)

/-- Section 59. Continuation of listed tariffs and other remuneration until first Centre regulation takes effect. -/
def formerTariffContinues (applies : Prop) (eligiblePredecessorTariff inForceOn20200831 relevantPublicBody firstCentreRegulationNotYetEffective : Prop) : Prop :=
  applies ∧ (eligiblePredecessorTariff ∧ inForceOn20200831 ∧ relevantPublicBody ∧ firstCentreRegulationNotYetEffective)

/-- Section 60. Historic service continuation for covered non-public clients. -/
def nonPublicClientServiceContinues (applies : Prop) (nonPublicClient servedByListedGroupOn20200831 applicableProcurement : Prop) (date : Nat) : Prop :=
  applies ∧ (nonPublicClient ∧ servedByListedGroupOn20200831 ∧ applicableProcurement ∧ date < 20210221)

/-- Section 61. Uninterrupted continuation of qualifying tenders. -/
def tenderContinuesWithCentre (applies : Prop) (publishedOnCutoff inApprovedElectronicSystem listedPredecessorResponsible relatedToEntrustedFunctions : Prop) : Prop :=
  applies ∧ (publishedOnCutoff ∧ inApprovedElectronicSystem ∧ listedPredecessorResponsible ∧ relatedToEntrustedFunctions)

/-- Section 62. Post-cutoff amendment ineffective except for the needed SigmaSanté amendment. -/
def constitutingActAmendmentIneffective (applies : Prop) (listedGroup necessarySigmaSanteAmendment : Prop) (amendmentDate : Nat) : Prop :=
  applies ∧ (listedGroup ∧ 20190917 < amendmentDate ∧ ¬ necessarySigmaSanteAmendment)

/-- Section 63. References redirect for entrusted functions subject to contextual and statutory exceptions. -/
def referenceRedirected (applies : Prop) (coveredReference relevantFunction contextOrActProvidesOtherwise : Prop) : Prop :=
  applies ∧ (coveredReference ∧ relevantFunction ∧ ¬ contextOrActProvidesOtherwise)

/-- Section 64. Pre-office establishment contracting authority. -/
def secretaryMayContractForEstablishment (applies : Prop) (secretary deemsContractNecessary : Prop) (contractDate firstPresidentTakesOffice : Nat) : Prop :=
  applies ∧ (secretary ∧ deemsContractNecessary ∧ contractDate < firstPresidentTakesOffice)

/-- Section 66. Treasury Board Chair administers the Act. -/
def treasuryChairAdministers (applies : Prop) (actorIsTreasuryChair : Prop) : Prop :=
  applies ∧ (actorIsTreasuryChair)

end QuebecLaw.GovernmentProcurementCentre.Provisions034To066
