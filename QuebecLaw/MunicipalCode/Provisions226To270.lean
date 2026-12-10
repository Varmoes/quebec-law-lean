namespace QuebecLaw.MunicipalCode.Provisions226To270

/-- C-27.1, art. 168. Act protected against challenge solely because office is held illegally. -/
def officialMunicipalActSurvivesOfficeDefect (officialCapacityAct soleGroundIllegalOfficeHolding : Prop) : Prop :=
  officialCapacityAct ∧ soleGroundIllegalOfficeHolding

/-- C-27.1, art. 170. Replacement term limited to predecessor’s remainder. -/
def replacementOfficerTermMatchesRemainder (statedTerm predecessorRemainingTerm : Nat) : Prop :=
  statedTerm = predecessorRemainingTerm

/-- C-27.1, art. 171. Former officer delivery to office within eight days. -/
def formerMunicipalOfficerDeliveryComplies (propertyDeliveredToMunicipalOffice : Prop) (daysAfterOfficeCeased : Nat) : Prop :=
  propertyDeliveredToMunicipalOffice ∧ daysAfterOfficeCeased ≤ 8

/-- C-27.1, art. 172. Recovery by seizure before judgment. -/
def municipalPropertySeizureBeforeJudgmentAvailable (propertySubjectToReturn officerOrRepresentativeHoldsProperty : Prop) : Prop :=
  propertySubjectToReturn ∧ officerOrRepresentativeHoldsProperty

/-- C-27.1, art. 173. Ordinary fine for failure to obey lawful municipal officer order. -/
def ordinaryMunicipalOrderOffenceFineRange : Nat × Nat :=
  (1, 5)

/-- C-27.1, art. 174. Receipt on demand. -/
def municipalDocumentReceiptRequired (documentDepositedWithOfficer receiptDemanded : Prop) : Prop :=
  documentDepositedWithOfficer ∧ receiptDemanded

/-- C-27.1, art. 175. Municipality responsible for official acts or damages from refusal or negligence. -/
def municipalResponsibilityForOfficerApplies (actWithinOfficerDuties damagesFromRefusalOrNeglect : Prop) : Prop :=
  actWithinOfficerDuties ∨ damagesFromRefusalOrNeglect

/-- C-27.1, art. 176. Preparation and certification with required financial statements. -/
def municipalFinancialReportSelectedDutiesComply (fiscalYearReportPrepared accuracyCertified financialStatementsIncluded : Prop) : Prop :=
  fiscalYearReportPrepared ∧ accuracyCertified ∧ financialStatementsIncluded

/-- C-27.1, art. 176.1. Selected documents tabled at council sitting. -/
def municipalFinancialReportsTabled (atCouncilSitting financialReportTabled auditorReportTabled : Prop) : Prop :=
  atCouncilSitting ∧ financialReportTabled ∧ auditorReportTabled

/-- C-27.1, art. 176.2. Transmission after tabling by June 30. -/
def ordinaryFinancialReportsTransmissionComplies (afterTabling requisiteReportsSentToMinister byJune30 : Prop) : Prop :=
  afterTabling ∧ requisiteReportsSentToMinister ∧ byJune30

/-- C-27.1, art. 176.2.1. Next regular sitting and five-day minimum public notice. -/
def correctedFinancialReportTablingComplies (tabledAtNextRegularSitting publicNoticeGiven : Prop) (noticeDays : Nat) : Prop :=
  tabledAtNextRegularSitting ∧ publicNoticeGiven ∧ 5 ≤ noticeDays

/-- C-27.1, art. 176.2.2. Council report on financial and audit highlights and dissemination. -/
def mayoralFinancialHighlightsReportComplies (regularSittingBySeptember reportedHighlights disseminatedAsCouncilDetermined : Prop) : Prop :=
  regularSittingBySeptember ∧ reportedHighlights ∧ disseminatedAsCouncilDetermined

/-- C-27.1, art. 176.3. Council may require detailed revenue and expenditure account. -/
def detailedMunicipalAccountCanBeRequired (councilRequest : Prop) : Prop :=
  councilRequest

/-- C-27.1, art. 176.4. Two statements at the last eligible regular sitting at least four weeks before budget adoption. -/
def ordinaryComparativeStatementTablingGate (atLastQualifyingRegularSitting : Prop) (weeksBeforeBudgetSitting statementsTabled : Nat) : Prop :=
  atLastQualifyingRegularSitting ∧ 4 ≤ weeksBeforeBudgetSitting ∧ statementsTabled = 2

/-- C-27.1, art. 176.5. Written duty report and accounting. -/
def municipalOfficerWrittenAccountingComplies (writtenDutyReport accountOfCollectedMoney : Prop) : Prop :=
  writtenDutyReport ∧ accountOfCollectedMoney

/-- C-27.1, art. 177. Action to account for municipal money held by employee. -/
def municipalActionToAccountAvailable (employeeResponsibleForMunicipalMoney : Prop) : Prop :=
  employeeResponsibleForMunicipalMoney

/-- C-27.1, art. 178. Tariff bylaw for municipal officer services. -/
def municipalServiceFeeBylawAvailable (coveredOfficerService classifiedFeeBylaw : Prop) : Prop :=
  coveredOfficerService ∧ classifiedFeeBylaw

/-- C-27.1, art. 178.1. Guarded duty for qualified local municipality. -/
def localMunicipalityServiceFundingDutyApplies (commenced localMunicipality municipalityExpresslyExempt : Prop) : Prop :=
  commenced ∧ localMunicipality ∧ ¬ municipalityExpresslyExempt

/-- Art. 178.1. Where the deferred duty applies, the municipality funds at
least one eligible service in accordance with the provider's rules. -/
def localMunicipalityServiceFundingDutySatisfied
    (commenced localMunicipality municipalityExpresslyExempt
      fundsEligibleService amountFollowsProviderRules : Prop) : Prop :=
  localMunicipalityServiceFundingDutyApplies commenced localMunicipality municipalityExpresslyExempt →
    fundsEligibleService ∧ amountFollowsProviderRules

/-- C-27.1, art. 179. Combined office or divided clerk and treasurer roles. -/
def municipalClerkTreasurerOfficeDutyComplies (combinedOfficerAppointed separateClerkAndTreasurer dutiesAndPowersApportioned : Prop) : Prop :=
  combinedOfficerAppointed ∨ (separateClerkAndTreasurer ∧ dutiesAndPowersApportioned)

/-- C-27.1, art. 183. Ordinary or resolution-designated location subject to venue restriction. -/
def clerkTreasurerOfficeLocationComplies (councilMeetingLocation alternativeFixedByResolution prohibitedLicensedLocation : Prop) : Prop :=
  (councilMeetingLocation ∨ alternativeFixedByResolution) ∧ ¬ prohibitedLicensedLocation

/-- C-27.1, art. 184. Director general serves in vacancy when no assistant is appointed. -/
def directorGeneralMustCoverClerkTreasurerVacancy (vacancy assistantAppointed : Prop) : Prop :=
  vacancy ∧ ¬ assistantAppointed

/-- C-27.1, art. 199. Clerk-treasurer custody over municipal property and filed records. -/
def municipalDocumentCustodyApplies (municipalProperty depositedAndPreservedInMunicipalOffice : Prop) : Prop :=
  municipalProperty ∨ depositedAndPreservedInMunicipalOffice

/-- C-27.1, art. 201. Minute book and two signatures. -/
def municipalCouncilMinutesExecutionComplies (enteredInMinuteBook chairSigned clerkTreasurerCountersigned : Prop) : Prop :=
  enteredInMinuteBook ∧ chairSigned ∧ clerkTreasurerCountersigned

/-- C-27.1, art. 202. Certified record or extract proves contents. -/
def clerkTreasurerCertifiedMunicipalCopyProvesContents (sourcePreservedInMunicipalOffice certifiedByClerkTreasurer : Prop) : Prop :=
  sourcePreservedInMunicipalOffice ∧ certifiedByClerkTreasurer

/-- C-27.1, art. 202.1. Clerical correction with record attachment and next-sitting filing. -/
def municipalCouncilActClericalCorrectionComplies (errorObviousFromSupportingDocuments correctionMinutesAttached amendedCopyAndMinutesFiledAtNextSitting : Prop) : Prop :=
  errorObviousFromSupportingDocuments ∧ correctionMinutesAttached ∧ amendedCopyAndMinutesFiledAtNextSitting

/-- C-27.1, art. 203. Collection and designated deposit route. -/
def municipalMoneyDepositComplies (allPayableMoneyCollected authorizedDesignatedDepository otherLegalRulesObserved : Prop) : Prop :=
  allPayableMoneyCollected ∧ authorizedDesignatedDepository ∧ otherLegalRulesObserved

end QuebecLaw.MunicipalCode.Provisions226To270
