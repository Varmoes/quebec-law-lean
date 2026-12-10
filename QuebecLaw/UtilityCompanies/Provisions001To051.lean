namespace QuebecLaw.UtilityCompanies.Provisions001To051

/-- Verify the applicability of the selected provision version independently. -/
def archivedEditionApplies (verifiedApplicableVersion : Prop) : Prop := verifiedApplicableVersion

/-- Section 1. Statutory company definition. -/
def registeredJointStockCompany (applicableEdition jointStockCompany
    constitutedByRegistrationUnderAct : Prop) : Prop :=
  applicableEdition ∧ (jointStockCompany ∧ constitutedByRegistrationUnderAct)

/-- Section 2. Act grants no authority to infringe another company’s exclusive privilege. -/
def exclusivePrivilegeInterferenceNotAuthorized (applicableEdition companyUnderAct
    interferesWithGrantedExclusivePrivilege : Prop) : Prop :=
  applicableEdition ∧ (companyUnderAct ∧ interferesWithGrantedExclusivePrivilege)

/-- Section 3. Interpretation of legacy trustee terminology in covered proceedings. -/
def legacyTrusteeTerminologyApplies (applicableEdition qualifyingHistoricalProceeding
    legacyTrusteeTermUsed : Prop) : Prop :=
  applicableEdition ∧ (qualifyingHistoricalProceeding ∧ legacyTrusteeTermUsed)

/-- Section 4. Bilingual posting, public reading, location and deadline where no local newspaper. -/
def alternativeNoticeComplies (applicableEdition noQualifyingLocalPaper postedInBothLanguages
    appropriatePublicLocation publiclyRead timely : Prop) : Prop :=
  applicableEdition ∧ (noQualifyingLocalPaper ∧ postedInBothLanguages ∧ appropriatePublicLocation ∧
    publiclyRead ∧ timely)

/-- Section 5. Minimum founders and written memorandum, with capital and terms modeled separately. -/
def formationMemorandumComplies (applicableEdition atLeastFivePersons coveredSupplyPurpose
    signedWrittenMemorandum allStatutoryFieldsIncluded : Prop) : Prop :=
  applicableEdition ∧ (atLeastFivePersons ∧ coveredSupplyPurpose ∧ signedWrittenMemorandum ∧
    allStatutoryFieldsIncluded)

/-- Section 5.1. Company name must comply with Companies Act. -/
def companyNameComplies (applicableEdition conformsToCompaniesActSection9_1 : Prop) : Prop :=
  applicableEdition ∧ (conformsToCompaniesActSection9_1)

/-- Section 6. Duplicate acknowledgment and mayor’s certificate. -/
def acknowledgmentComplies (applicableEdition duplicateAcknowledgedBeforeMayor
    mayorReceivedAndCertified : Prop) : Prop :=
  applicableEdition ∧ (duplicateAcknowledgedBeforeMayor ∧ mayorReceivedAndCertified)

/-- Section 7. Council authorization on petition within statutory period. -/
def municipalAuthorizationBylawAvailable (applicableEdition foundersPetitioned
    responsibleMunicipalCouncil timelyAfterAcknowledgment : Prop) : Prop :=
  applicableEdition ∧ (foundersPetitioned ∧ responsibleMunicipalCouncil ∧ timelyAfterAcknowledgment)

/-- Section 8. Constituting documents, timely transmission and name-based registrar refusal. -/
def constitutingDocumentsComply (applicableEdition duplicateMemorandumWithMayorCertificate
    certifiedBylawCopy forthwithTransmittedToRegistrar namingCriteriaMet : Prop) : Prop :=
  applicableEdition ∧ (duplicateMemorandumWithMayorCertificate ∧ certifiedBylawCopy ∧
    forthwithTransmittedToRegistrar ∧ namingCriteriaMet)

/-- Section 9. Legal personality of signers and later shareholders. -/
def legalPersonConstituted (applicableEdition earlierFormalitiesSatisfied : Prop) : Prop :=
  applicableEdition ∧ (earlierFormalitiesSatisfied)

/-- Section 9.1. Adapted statutory name remedy. -/
def companyNameRemedyAvailable (applicableEdition remedyUnderCompaniesActAsAdapted
    concernsCompanyName : Prop) : Prop :=
  applicableEdition ∧ (remedyUnderCompaniesActAsAdapted ∧ concernsCompanyName)

/-- Section 12. Holding land for necessary works subject to $30,000 total limit. -/
def companyLandHoldingComplies (applicableEdition companyConstitutedUnderAct
    usedOnlyForNecessaryWorks valueAtMost30000 : Prop) : Prop :=
  applicableEdition ∧ (companyConstitutedUnderAct ∧ usedOnlyForNecessaryWorks ∧ valueAtMost30000)

/-- Section 13. Three to nine shareholder directors; majority quorum modeled separately. -/
def boardCompositionComplies (applicableEdition betweenThreeAndNine asProvidedByBylaws
    allDirectorsStockholders : Prop) : Prop :=
  applicableEdition ∧ (betweenThreeAndNine ∧ asProvidedByBylaws ∧ allDirectorsStockholders)

/-- Section 14. Majority at special general meeting and listed purposes. -/
def specialGeneralMeetingBylawAuthorized (applicableEdition majorityOfShareholdersPresent
    specialGeneralMeeting coveredBylawPurpose : Prop) : Prop :=
  applicableEdition ∧ (majorityOfShareholdersPresent ∧ specialGeneralMeeting ∧ coveredBylawPurpose)

/-- Section 15. Evidentiary copy of bylaw with officer attestation and corporate seal. -/
def bylawCopyAdmissible (applicableEdition purportsSignedBySecretaryOrOfficer corporateSealAffixed :
    Prop) : Prop :=
  applicableEdition ∧ (purportsSignedBySecretaryOrOfficer ∧ corporateSealAffixed)

/-- Section 16. Annual election following first year at bylaw time and place. -/
def annualDirectorElectionComplies (applicableEdition afterFirstYear electedByShareholders
    annuallyAtBylawTimeAndPlace : Prop) : Prop :=
  applicableEdition ∧ (afterFirstYear ∧ electedByShareholders ∧ annuallyAtBylawTimeAndPlace)

/-- Section 17. At least ten days before election and prescribed publication. -/
def electionNoticeComplies (applicableEdition statesTimeAndPlace publishedByRequiredRoute
    atLeastTenDaysBefore : Prop) : Prop :=
  applicableEdition ∧ (statesTimeAndPlace ∧ publishedByRequiredRoute ∧ atLeastTenDaysBefore)

/-- Section 18. Shareholder attendance in person or proxy. -/
def stockholderMayAttendElection (applicableEdition stockholder personallyOrByProxy : Prop) : Prop
    :=
  applicableEdition ∧ (stockholder ∧ personallyOrByProxy)

/-- Section 19. Ballot and one vote per share. -/
def electionVotingComplies (applicableEdition ballot eachStockholderVotesAccordingToShares : Prop) :
    Prop :=
  applicableEdition ∧ (ballot ∧ eachStockholderVotesAccordingToShares)

/-- Section 20. Election by greatest numbers of votes. -/
def highestVoteRecipientsBecomeDirectors (applicableEdition receivedOneOfHighestVoteTotals : Prop) :
    Prop :=
  applicableEdition ∧ (receivedOneOfHighestVoteTotals)

/-- Section 21. Vacancy filled under company bylaws for rest of year. -/
def vacancyFillingComplies (applicableEdition directorVacancy bylawsFollowed fillsRemainderOfYear :
    Prop) : Prop :=
  applicableEdition ∧ (directorVacancy ∧ bylawsFollowed ∧ fillsRemainderOfYear)

/-- Section 22. No dissolution from missed election and continued validity of directors’ acts. -/
def missedElectionAloneDoesNotDissolve (applicableEdition electionNotHeldOnBylawDay : Prop) : Prop
    :=
  applicableEdition ∧ (electionNotHeldOnBylawDay)

/-- Section 23. Directors elect a president from among themselves. -/
def presidentSelectionComplies (applicableEdition directorsElect memberOfBoardChosen : Prop) : Prop
    :=
  applicableEdition ∧ (directorsElect ∧ memberOfBoardChosen)

/-- Section 24. Officer appointment and performance security under bylaws. -/
def officerAppointmentComplies (applicableEdition appointedByDirectors bylawSecurityGivenIfRequired
    : Prop) : Prop :=
  applicableEdition ∧ (appointedByDirectors ∧ bylawSecurityGivenIfRequired)

/-- Section 25. Calling authority and ten-day notice routes. -/
def specialMeetingCallComplies (applicableEdition presidentOrThreeDirectors noticesByPermittedRoute
    atLeastTenDaysBefore : Prop) : Prop :=
  applicableEdition ∧ (presidentOrThreeDirectors ∧ noticesByPermittedRoute ∧ atLeastTenDaysBefore)

/-- Section 26. Annual reporting deadline, publication and required financial contents. -/
def annualCompanyReportComplies (applicableEdition madeWithinTwentyDaysAfterJanuary1
    publishedByPermittedRoute statesCapitalPaidInAndDebt : Prop) : Prop :=
  applicableEdition ∧ (madeWithinTwentyDaysAfterJanuary1 ∧ publishedByPermittedRoute ∧
    statesCapitalPaidInAndDebt)

/-- Section 27. Signatures and verification under oath. -/
def annualReportAttestationComplies (applicableEdition signedByChairOrPresident
    signedByDirectorMajority verifiedByPresidentOrSecretaryOath : Prop) : Prop :=
  applicableEdition ∧ (signedByChairOrPresident ∧ signedByDirectorMajority ∧
    verifiedByPresidentOrSecretaryOath)

/-- Section 28. Solidary liability for debts in the reporting default period. -/
def nonreportingDirectorSolidarityApplies (applicableEdition failureUnderSection26Or27
    debtExistingOrContractedBeforeReport : Prop) : Prop :=
  applicableEdition ∧ (failureUnderSection26Or27 ∧ debtExistingOrContractedBeforeReport)

/-- Section 29. Solidary liability for specified dividends with qualifying objection exception. -/
def prohibitedDividendLiabilityApplies (applicableEdition declaredAndPaidDividend
    insolventOrWouldBecomeInsolventOrCapitalReduced withinCoveredDebtPeriod
    writtenObjectionBeforePayment : Prop) : Prop :=
  applicableEdition ∧ (declaredAndPaidDividend ∧ insolventOrWouldBecomeInsolventOrCapitalReduced ∧
    withinCoveredDebtPeriod ∧ ¬ writtenObjectionBeforePayment)

/-- Section 30. Timely written objection exempts director. -/
def writtenDividendObjectionExempts (applicableEdition directorObjects
    writtenStatementFiledWithSecretary beforeFixedPaymentTime : Prop) : Prop :=
  applicableEdition ∧ (directorObjects ∧ writtenStatementFiledWithSecretary ∧
    beforeFixedPaymentTime)

/-- Section 31. Company loan of money to shareholder barred. -/
def shareholderLoanProhibited (applicableEdition companyLoanOfMoney recipientStockholder : Prop) :
    Prop :=
  applicableEdition ∧ (companyLoanOfMoney ∧ recipientStockholder)

/-- Section 32. Solidary liability for approving officers up to amount plus legal interest. -/
def officerLoanLiabilityApplies (applicableEdition prohibitedShareholderLoan officerMadeOrAssented
    debtContractedBeforeRepaymentAfterLoan : Prop) : Prop :=
  applicableEdition ∧ (prohibitedShareholderLoan ∧ officerMadeOrAssented ∧
    debtContractedBeforeRepaymentAfterLoan)

/-- Section 33. Solidary liability of signers for material misrepresentation. -/
def falsePublicStatementLiabilityApplies (applicableEdition coveredCertificateReportOrNotice
    materiallyFalse officerSigned debtContractedWhileOfficerOrStockholder : Prop) : Prop :=
  applicableEdition ∧ (coveredCertificateReportOrNotice ∧ materiallyFalse ∧ officerSigned ∧
    debtContractedWhileOfficerOrStockholder)

/-- Section 34. Nominee lacks personal shareholder liability; held property remains liable. -/
def nomineeHolderNotPersonallyLiable (applicableEdition holdsStockInNameOfAnother : Prop) : Prop :=
  applicableEdition ∧ (holdsStockInNameOfAnother)

/-- Section 35. Collateral holder lacks personal shareholder liability, pledgor remains liable. -/
def securityHolderNotPersonallyLiable (applicableEdition holdsStockAsCollateral : Prop) : Prop :=
  applicableEdition ∧ (holdsStockAsCollateral)

/-- Section 36. Meeting representation and voting for nominee and pledgor. -/
def holderMayRepresentSharesAtMeeting (applicableEdition holdsForAnother pledgesOwnShares : Prop) :
    Prop :=
  applicableEdition ∧ (holdsForAnother ∨ pledgesOwnShares)

/-- Section 37. Nominee cannot be director or officer and votes given to nominee have no effect. -/
def nomineeIneligibleForOffice (applicableEdition holdsStockInNameOfAnother : Prop) : Prop :=
  applicableEdition ∧ (holdsStockInNameOfAnother)

/-- Section 38. Book custody and prescribed fields. -/
def shareholderBookComplies (applicableEdition responsibleOfficerKeeps
    alphabeticalCurrentAndFormerNames residences ownershipAndDates
    statementDebtLiabilityAndPaidStock : Prop) : Prop :=
  applicableEdition ∧ (responsibleOfficerKeeps ∧ alphabeticalCurrentAndFormerNames ∧ residences ∧
    ownershipAndDates ∧ statementDebtLiabilityAndPaidStock)

/-- Section 39. Inspection and extracts by specified parties in qualifying hours. -/
def shareholderBookInspectionAvailable (applicableEdition shareholderCreditorOrLawfulRepresentative
    usualBusinessHours notSundayOrHoliday atOfficeOrHeadOffice : Prop) : Prop :=
  applicableEdition ∧ (shareholderCreditorOrLawfulRepresentative ∧ usualBusinessHours ∧
    notSundayOrHoliday ∧ atOfficeOrHeadOffice)

/-- Section 40. Required entry with parties, except transferee liability for debts. -/
def stockTransferEffectiveForOrdinaryPurposes (applicableEdition
    bookEntryIdentifiesTransferorAndTransferee : Prop) : Prop :=
  applicableEdition ∧ (bookEntryIdentifiesTransferorAndTransferee)

/-- Section 41. Presumption in favour of plaintiff from shareholder book. -/
def shareholderBookPresumedEvidence (applicableEdition proceedingAgainstCompanyOrShareholders
    supportsPlaintiff : Prop) : Prop :=
  applicableEdition ∧ (proceedingAgainstCompanyOrShareholders ∧ supportsPlaintiff)

/-- Section 42. Offence and maximum $40 fine. -/
def recordkeepingOffenceApplies (applicableEdition companyOfficerOrAgent
    neglectsOrRefusesEntryExhibitionAccessOrExtracts : Prop) : Prop :=
  applicableEdition ∧ (companyOfficerOrAgent ∧ neglectsOrRefusesEntryExhibitionAccessOrExtracts)

/-- Section 43. Company forfeiture for neglect of inspection duty. -/
def companyMayForfeitPrivileges (applicableEdition neglectsRequiredBookInspectionAccess : Prop) :
    Prop :=
  applicableEdition ∧ (neglectsRequiredBookInspectionAccess)

/-- Section 44. Movable stock despite investment in immovables. -/
def stockIsMovableProperty (applicableEdition companyStock : Prop) : Prop :=
  applicableEdition ∧ (companyStock)

/-- Section 45. Payment or declared forfeiture alternatives. -/
def sharesTransferableUnderPaymentRule (applicableEdition previousCallsAndAllCompanyDebtsPaid
    sharesDeclaredForfeitedForNonpaymentOfCalls : Prop) : Prop :=
  applicableEdition ∧ (previousCallsAndAllCompanyDebtsPaid ∨
    sharesDeclaredForfeitedForNonpaymentOfCalls)

/-- Section 46. Transfer registration and section 40 qualification. -/
def transferRegistrationComplies (applicableEdition registeredUnderBylaws
    section40OtherwiseSatisfied : Prop) : Prop :=
  applicableEdition ∧ (registeredUnderBylaws ∧ section40OtherwiseSatisfied)

/-- Section 47. Restriction on company-funded stock purchase. -/
def corporatePurchaseOfOtherStockProhibited (applicableEdition usesCompanyFunds
    toBuyOtherLegalPersonStock : Prop) : Prop :=
  applicableEdition ∧ (usesCompanyFunds ∧ toBuyOtherLegalPersonStock)

/-- Section 48. Majority opinion and ten-day meeting notice. -/
def capitalIncreaseMeetingCallComplies (applicableEdition directorMajorityFindsCapitalInsufficient
    noticeByPermittedRoute tenDaysAdvance : Prop) : Prop :=
  applicableEdition ∧ (directorMajorityFindsCapitalInsufficient ∧ noticeByPermittedRoute ∧
    tenDaysAdvance)

/-- Section 49. Majority bylaw subject to cap and $20 new shares. -/
def capitalIncreaseBylawAuthorized (applicableEdition majorityOfShareholdersPresent
    increaseNecessaryForCompanyPurposes withinSection5Cap
    raisesCapitalByAdditionalTwentyDollarShares : Prop) : Prop :=
  applicableEdition ∧ (majorityOfShareholdersPresent ∧ increaseNecessaryForCompanyPurposes ∧
    withinSection5Cap ∧ raisesCapitalByAdditionalTwentyDollarShares)


/-- Section 5. The statutory face value and limits depend on supplying one or both utilities. -/
def shareFaceValueDollars : Nat := 20

def authorizedCapitalCapDollars (suppliesBothGasAndWater : Bool) : Nat :=
  if suppliesBothGasAndWater then 600000 else 300000

def formationNumericalLimitsComply (suppliesBothGasAndWater : Bool)
    (founders totalShares proposedTermYears : Nat) : Prop :=
  5 ≤ founders ∧ shareFaceValueDollars * totalShares ≤
    authorizedCapitalCapDollars suppliesBothGasAndWater ∧ proposedTermYears ≤ 50

/-- Section 7. Authorization bylaw deadline measured from acknowledgment. -/
def councilBylawWithinTime (daysAfterAcknowledgment : Nat) : Prop :=
  daysAfterAcknowledgment ≤ 30

/-- Section 13. The quorum uses a strict majority. -/
def directorsWithinStatutoryRange (total : Nat) : Prop := 3 ≤ total ∧ total ≤ 9

def directorsHaveQuorum (present total : Nat) : Prop := present ≤ total ∧ total < 2 * present

/-- Sections 17, 25 and 48. Minimum advance notice measured against the event date. -/
def tenDayNoticeTimely (daysBeforeEvent : Nat) : Prop := 10 ≤ daysBeforeEvent

/-- Section 26. Reporting window runs for twenty days after January 1. -/
def annualReportWithinTime (daysAfterJanuary1 : Nat) : Prop :=
  0 < daysAfterJanuary1 ∧ daysAfterJanuary1 ≤ 20

/-- Section 40. Exception concerns transferee exposure to company debts, regardless of entry. -/
def stockTransferEffectiveForDebtLiability (applicableEdition transferToPerson : Prop) : Prop :=
  applicableEdition ∧ transferToPerson

end QuebecLaw.UtilityCompanies.Provisions001To051
