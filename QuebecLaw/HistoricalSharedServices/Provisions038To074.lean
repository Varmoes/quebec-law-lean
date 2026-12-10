namespace QuebecLaw.HistoricalSharedServices.Provisions038To074

/-- C-8.1.1, s. 37. -/
def boardEthicsStandardsPublicationSatisfied
    (verifiedHistoricalApplicability : Prop) (adoptedBoardStandardsUnderExecutiveCouncilRegulation includedInAnnualManagementReport : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (adoptedBoardStandardsUnderExecutiveCouncilRegulation ∧ includedInAnnualManagementReport)

/-- C-8.1.1, s. 38. -/
def centrePersonnelAppointmentCompliant
    (verifiedHistoricalApplicability : Prop) (secretaryOrOtherCentrePersonnel appointedUnderPublicServiceAct : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (secretaryOrOtherCentrePersonnel ∧ appointedUnderPublicServiceAct)

/-- C-8.1.1, s. 39. -/
def treasuryBoardDirectiveBindingOnCentre
    (verifiedHistoricalApplicability : Prop) (treasuryBoardChairDirectiveOnPoliciesOrObjectives governmentApproved : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (treasuryBoardChairDirectiveOnPoliciesOrObjectives ∧ governmentApproved)

/-- C-8.1.1, s. 39. The applicable reference date is Government approval if the Assembly is
sitting, or resumption otherwise. -/
def treasuryBoardDirectiveTabledTimely
    (verifiedHistoricalApplicability approvedDirectiveTabled : Prop)
    (daysSinceApprovalOrResumption : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ approvedDirectiveTabled ∧ daysSinceApprovalOrResumption ≤ 15

/-- C-8.1.1, s. 40. -/
def centreActsAsOfficialPublisher (verifiedHistoricalApplicability : Prop) (isCentreWithinHistoricalAct : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (isCentreWithinHistoricalAct)

/-- C-8.1.1, s. 41. -/
def officialPublisherPublicationDuty
    (verifiedHistoricalApplicability : Prop) (quebecStatute gazette requiredGovernmentAssemblyOrStatutoryPublication : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (quebecStatute ∨ gazette ∨ requiredGovernmentAssemblyOrStatutoryPublication)

/-- C-8.1.1, s. 42. -/
def statutorilyRequiredPublicationUsesGazette
    (verifiedHistoricalApplicability : Prop) (publicationRequiredByLaw lawPrescribesOtherMode : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (publicationRequiredByLaw ∧ ¬ lawPrescribesOtherMode)

/-- C-8.1.1, s. 43. -/
def historicalPublicationsDuQuebecFunction
    (verifiedHistoricalApplicability : Prop) (section5PublicationDistributionOrMarketing section41PublicationSale : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (section5PublicationDistributionOrMarketing ∨ section41PublicationSale)

/-- C-8.1.1, s. 44. -/
def gazettePublicationRegulationAvailable
    (verifiedHistoricalApplicability : Prop) (gazettePublicationCondition coveredFreeReceiptDesignation subscriptionPrice gazettePublishedItemsTariff : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (gazettePublicationCondition ∨ coveredFreeReceiptDesignation ∨ subscriptionPrice ∨ gazettePublishedItemsTariff)

/-- C-8.1.1, s. 45. -/
def centreGovernmentFinancialSupportAvailable
    (verifiedHistoricalApplicability : Prop) (conditionsSetByGovernmentSatisfied classifiedCentreGuaranteeOrAuthorizedAdvance : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (conditionsSetByGovernmentSatisfied ∧ classifiedCentreGuaranteeOrAuthorizedAdvance)

/-- C-8.1.1, s. 46. -/
def centreOperationsFundedByClassifiedReceipts
    (verifiedHistoricalApplicability : Prop) (agreementOrOrderFeesAndCommissions goodsAndServicesRevenue otherCentreReceipts : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (agreementOrOrderFeesAndCommissions ∨ goodsAndServicesRevenue ∨ otherCentreReceipts)

/-- C-8.1.1, s. 47. -/
def centreRetainsSurplus (verifiedHistoricalApplicability : Prop) (centreSurplus governmentDecidesOtherwise : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (centreSurplus ∧ ¬ governmentDecidesOtherwise)

/-- C-8.1.1, s. 48. -/
def centreBudgetEstimatesCompliant
    (verifiedHistoricalApplicability : Prop) (submittedAnnuallyToTreasuryChair forFollowingFiscalYear meetsChairFormContentAndSchedule governmentApproved : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (submittedAnnuallyToTreasuryChair ∧
    forFollowingFiscalYear ∧ meetsChairFormContentAndSchedule ∧ governmentApproved)

/-- C-8.1.1, s. 49. -/
def centreFiscalYearEnds (verifiedHistoricalApplicability : Prop) (month day : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (month = 3 ∧ day = 31)

/-- C-8.1.1, s. 50. -/
def centreFinancialStatementsFiledTimely
    (verifiedHistoricalApplicability : Prop) (precedingFiscalYearStatements filedWithTreasuryChair byJuly31 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (precedingFiscalYearStatements ∧ filedWithTreasuryChair ∧ byJuly31)

/-- C-8.1.1, s. 51. -/
def centreFinancialStatementsTabledTimely
    (verifiedHistoricalApplicability : Prop) (treasuryChairTabledBeforeAssembly : Prop) (daysSinceReceiptOrResumption : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (treasuryChairTabledBeforeAssembly ∧ daysSinceReceiptOrResumption ≤ 30)

/-- C-8.1.1, s. 52. -/
def centreFinancialAuditRequired (verifiedHistoricalApplicability : Prop) (annualAuditDue governmentOrderedAudit : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (annualAuditDue ∨ governmentOrderedAudit)

/-- C-8.1.1, s. 53. -/
def centreAnnualManagementReportContentsSatisfied
    (verifiedHistoricalApplicability : Prop) (chairRequiredInformationIncluded accountOfPersonalInformationSafeguardsIncluded : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (chairRequiredInformationIncluded ∧ accountOfPersonalInformationSafeguardsIncluded)

end QuebecLaw.HistoricalSharedServices.Provisions038To074
