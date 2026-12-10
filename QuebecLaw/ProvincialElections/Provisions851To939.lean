namespace QuebecLaw.ProvincialElections.Provisions851To939

/-- The case and applicable statutory version, including any commencement rule. -/
structure Applicability where
  verified : Prop

/-- Ranges express dollars, conditional on a legally established offence. -/
structure FineRange where
  lower : Nat
  upper : Nat
  deriving DecidableEq, Repr

def FineRange.contains (range : FineRange) (amount : Nat) : Prop :=
  range.lower ≤ amount ∧ amount ≤ range.upper

/-- A legally established first offense or repeat offense within the section's
    specified window. The applicable time window is a statutory input. -/
inductive OffenceHistory where
  | first
  | qualifyingRepeat
  deriving DecidableEq, Repr

def historyRange (history : OffenceHistory) (first repeatRange : FineRange) : FineRange :=
  match history with
  | .first => first
  | .qualifyingRepeat => repeatRange

def doubledRange (history : OffenceHistory) (first : FineRange) : FineRange :=
  historyRange history first ⟨2 * first.lower, 2 * first.upper⟩

/-- The non-natural category must qualify under the specific section, which
    can restrict it to legal persons. -/
def actorRange (naturalPerson : Bool) (natural other : FineRange) : FineRange :=
  if naturalPerson then natural else other

/-- E-3.3, s. 550. Drafting, committee approval and Gazette commencement at 15 days or later specified date. Approval may include amendments. -/
def regulationProcess (scope : Applicability)
    (outsideSection549 draftedByChiefElectoralOfficer approvedByAuthorizedAssemblyCommittee gazettePublished fifteenthDayOrLaterDateIndicated : Prop) : Prop :=
  scope.verified ∧ (outsideSection549 ∧ draftedByChiefElectoralOfficer ∧ approvedByAuthorizedAssemblyCommittee ∧ gazettePublished ∧ fifteenthDayOrLaterDateIndicated)

/-- E-3.3, s. 551. Access for authorized enumeration/document delivery or refusal or neglect of enumerator or revisor duties. Paragraph 4 is repealed. -/
def enumerationAccessOrDutyFine (scope : Applicability) (offenceEstablished : Prop)
    (history : OffenceHistory) (amount : Nat) : Prop :=
  scope.verified ∧ offenceEstablished ∧ (historyRange history ⟨500, 2000⟩ ⟨3000, 30000⟩).contains amount

/-- E-3.3, s. 551.1. Specified false declarations, wrongful inclusion, omission or deletion of electoral records. -/
def falseElectorEntriesFine (scope : Applicability) (offenceEstablished : Prop)
    (history : OffenceHistory) (amount : Nat) : Prop :=
  scope.verified ∧ offenceEstablished ∧ (historyRange history ⟨5000, 20000⟩ ⟨10000, 30000⟩).contains amount

/-- E-3.3, s. 551.1.0.1. Recording information from documents produced under s. 335.2 or s. 337, second paragraph. -/
def recordingProtectedDocumentInformationFine (scope : Applicability) (offenceEstablished : Prop) (amount : Nat) : Prop :=
  scope.verified ∧ offenceEstablished ∧ (FineRange.mk 500 2000).contains amount

/-- E-3.3, s. 551.1.1. Contravention of ss. 40.43–40.45, nonstatutory purpose or disclosure to an unauthorized recipient. -/
def misuseOfElectorInformationFine (scope : Applicability) (offenceEstablished : Prop) (naturalPerson : Bool) (amount : Nat) : Prop :=
  scope.verified ∧ offenceEstablished ∧ (actorRange naturalPerson ⟨5000, 50000⟩ ⟨15000, 150000⟩).contains amount

/-- E-3.3, s. 551.2. Commercial or for-profit use of elector lists or specified documents. -/
def commercialUseOfElectorInformationFine (scope : Applicability) (offenceEstablished : Prop) (naturalPerson : Bool) (amount : Nat) : Prop :=
  scope.verified ∧ offenceEstablished ∧ (actorRange naturalPerson ⟨5000, 50000⟩ ⟨15000, 150000⟩).contains amount

/-- E-3.3, s. 551.3. Sanction for statutorily covered attempted or completed access without authorization. The non-natural range applies to a legal person. -/
def unauthorizedRegisterAccessFine (scope : Applicability) (offenceEstablished : Prop) (naturalPerson : Bool) (amount : Nat) : Prop :=
  scope.verified ∧ offenceEstablished ∧ (actorRange naturalPerson ⟨5000, 10000⟩ ⟨10000, 30000⟩).contains amount

/-- E-3.3, s. 551.4. Discretionary additional fine for specified convictions, equal to monetary benefit attributable to offence. Prosecutor's application must be attached to statement of offence. -/
def additionalBenefitFine (scope : Applicability)
    (convictionUnder55111Or5512Or5513 applicationAttachedToStatement : Prop) (fine benefit : Nat) : Prop :=
  scope.verified ∧ (convictionUnder55111Or5512Or5513 ∧ applicationAttachedToStatement ∧ fine = benefit)

/-- E-3.3, s. 552. Nomination offences specified in the section. -/
def nominationOffenseFine (scope : Applicability) (offenceEstablished : Prop)
    (history : OffenceHistory) (amount : Nat) : Prop :=
  scope.verified ∧ offenceEstablished ∧ (historyRange history ⟨500, 10000⟩ ⟨3000, 30000⟩).contains amount

/-- E-3.3, s. 553. Covered advance voting/access and official duty offences. -/
def advanceVotingAccessOrDutyFine (scope : Applicability) (offenceEstablished : Prop)
    (history : OffenceHistory) (amount : Nat) : Prop :=
  scope.verified ∧ offenceEstablished ∧ (historyRange history ⟨500, 2000⟩ ⟨3000, 30000⟩).contains amount

/-- E-3.3, s. 553.1. Covered voting and admission offences. -/
def ballotAdmissionOrMultipleVotingFine (scope : Applicability) (offenceEstablished : Prop)
    (history : OffenceHistory) (amount : Nat) : Prop :=
  scope.verified ∧ offenceEstablished ∧ (historyRange history ⟨5000, 20000⟩ ⟨10000, 30000⟩).contains amount

/-- E-3.3, s. 554. Covered statement, ballot preservation, declaration and related offences. -/
def countOrResultsOffenseFine (scope : Applicability) (offenceEstablished : Prop)
    (history : OffenceHistory) (amount : Nat) : Prop :=
  scope.verified ∧ offenceEstablished ∧ (historyRange history ⟨5000, 20000⟩ ⟨10000, 30000⟩).contains amount

/-- E-3.3, s. 555. Covered election personnel and electoral administration offences. -/
def officerOrElectoralAdministrationOffenseFine (scope : Applicability) (offenceEstablished : Prop)
    (history : OffenceHistory) (amount : Nat) : Prop :=
  scope.verified ∧ offenceEstablished ∧ (historyRange history ⟨500, 2000⟩ ⟨3000, 30000⟩).contains amount

/-- E-3.3, s. 556. Covered employer misconduct, credentials, withdrawal reports and false ballots. The non-natural range applies to a legal person. -/
def employerOrElectoralIntegrityOffenseFine (scope : Applicability) (offenceEstablished : Prop) (naturalPerson : Bool)
    (history : OffenceHistory) (amount : Nat) : Prop :=
  scope.verified ∧ offenceEstablished ∧ (actorRange naturalPerson
      (historyRange history ⟨1000, 10000⟩ ⟨10000, 30000⟩)
      (historyRange history ⟨5000, 30000⟩ ⟨20000, 60000⟩)).contains amount

/-- E-3.3, s. 556.0.1. Targeted electoral deception with statutory purpose and parody or satire exclusion. The intent and exclusion gate is modeled separately. -/
def intentionalElectoralMisinformationFine (scope : Applicability) (offenceEstablished : Prop) (naturalPerson : Bool)
    (history : OffenceHistory) (amount : Nat) : Prop :=
  scope.verified ∧ offenceEstablished ∧ (actorRange naturalPerson
      (historyRange history ⟨1000, 10000⟩ ⟨10000, 30000⟩)
      (historyRange history ⟨5000, 30000⟩ ⟨20000, 60000⟩)).contains amount

/-- E-3.3, s. 556.1. Electoral posting contraventions and specified attachments to public utility poles. -/
def prohibitedElectionSignFine (scope : Applicability) (offenceEstablished : Prop) (amount : Nat) : Prop :=
  scope.verified ∧ offenceEstablished ∧ (FineRange.mk 500 2000).contains amount

/-- E-3.3, s. 557. Knowing voting interference, including covered attempts. The non-natural range applies to a legal person. -/
def votingInterferenceFine (scope : Applicability) (offenceEstablished : Prop) (naturalPerson : Bool)
    (history : OffenceHistory) (amount : Nat) : Prop :=
  scope.verified ∧ offenceEstablished ∧ (actorRange naturalPerson
      (historyRange history ⟨5000, 20000⟩ ⟨10000, 30000⟩)
      (historyRange history ⟨10000, 50000⟩ ⟨50000, 200000⟩)).contains amount

/-- E-3.3, s. 558. Elector inducement offences. Applicability input includes absence of the applicable statutory exceptions. -/
def electorInducementFine (scope : Applicability) (offenceEstablished : Prop)
    (history : OffenceHistory) (amount : Nat) : Prop :=
  scope.verified ∧ offenceEstablished ∧ (historyRange history ⟨5000, 20000⟩ ⟨10000, 30000⟩).contains amount

/-- E-3.3, s. 558.1. Party leadership or candidate designation inducement offences. Applicability input includes the provision's food or beverage exceptions. -/
def leadershipOrNominationInducementFine (scope : Applicability) (offenceEstablished : Prop)
    (history : OffenceHistory) (amount : Nat) : Prop :=
  scope.verified ∧ offenceEstablished ∧ (historyRange history ⟨5000, 20000⟩ ⟨10000, 30000⟩).contains amount

/-- E-3.3, s. 559. Specified expenses, filing, vouchers or claim payment by official agents and the separate covered-elector branch. -/
def officialAgentOrCoveredElectorOffenseFine (scope : Applicability) (offenceEstablished : Prop) (amount : Nat) : Prop :=
  scope.verified ∧ offenceEstablished ∧ (FineRange.mk 5000 20000).contains amount

/-- E-3.3, s. 559.0.1. Official representative false filings, false or falsified vouchers or claims paid contrary to s. 445. -/
def officialRepresentativeOffenseFine (scope : Applicability) (offenceEstablished : Prop) (amount : Nat) : Prop :=
  scope.verified ∧ offenceEstablished ∧ (FineRange.mk 5000 20000).contains amount

/-- E-3.3, s. 559.0.2. Leadership financial representative false filings, vouchers or claims paid contrary to ss. 127.14–127.15. -/
def leadershipFinancialRepresentativeOffenseFine (scope : Applicability) (offenceEstablished : Prop) (amount : Nat) : Prop :=
  scope.verified ∧ offenceEstablished ∧ (FineRange.mk 5000 20000).contains amount

/-- E-3.3, s. 559.1. Making or falsifying covered financial documents. Paragraph 1 is repealed. -/
def falseFinancialDocumentFine (scope : Applicability) (offenceEstablished : Prop) (amount : Nat) : Prop :=
  scope.verified ∧ offenceEstablished ∧ (FineRange.mk 5000 20000).contains amount

/-- E-3.3, s. 559.1.1. Contravention of s. 490.2 or 490.3; subsequent offence doubles the range without an explicit elapsed-year window in this provision. -/
def contraventionOf4902Or4903Fine (scope : Applicability) (offenceEstablished : Prop) (naturalPerson : Bool)
    (history : OffenceHistory) (amount : Nat) : Prop :=
  scope.verified ∧ offenceEstablished ∧ (doubledRange history (actorRange naturalPerson ⟨1000, 10000⟩ ⟨2000, 20000⟩)).contains amount

/-- E-3.3, s. 559.1.2. Obstruction or attempted obstruction during performance of the office, where no other penalty is prescribed. Subsequent offence doubles the range. -/
def obstructionOfElectionEnforcementFine (scope : Applicability) (offenceEstablished : Prop) (naturalPerson : Bool)
    (history : OffenceHistory) (amount : Nat) : Prop :=
  scope.verified ∧ offenceEstablished ∧ (doubledRange history (actorRange naturalPerson ⟨500, 10000⟩ ⟨1000, 20000⟩)).contains amount

/-- E-3.3, s. 559.2. Missing particulars under ss. 421, 421.1 or 127.33 for covered actors. -/
def missingElectionPublicityParticularsFine (scope : Applicability) (offenceEstablished : Prop) (amount : Nat) : Prop :=
  scope.verified ∧ offenceEstablished ∧ (FineRange.mk 500 10000).contains amount

/-- E-3.3, s. 560. Candidate, party leader or interim leader allows an expense incurred or paid outside the Act. -/
def unauthorizedExpenseAllowanceFine (scope : Applicability) (offenceEstablished : Prop) (amount : Nat) : Prop :=
  scope.verified ∧ offenceEstablished ∧ (FineRange.mk 5000 20000).contains amount

/-- E-3.3, s. 561. Statutorily covered solicitation, collection or expense without authorization. The non-natural range applies to a legal person. -/
def unauthorizedContributionOrExpenseFine (scope : Applicability) (offenceEstablished : Prop) (naturalPerson : Bool) (amount : Nat) : Prop :=
  scope.verified ∧ offenceEstablished ∧ (actorRange naturalPerson ⟨5000, 20000⟩ ⟨10000, 50000⟩).contains amount

/-- E-3.3, s. 562. $500 per day a Member sits or votes contrary to s. 127 or 442. -/
def unlawfulSittingFine (scope : Applicability)
    (memberSatOrVotedContraryTo127Or442 : Prop) (coveredDays fine : Nat) : Prop :=
  scope.verified ∧ (memberSatOrVotedContraryTo127Or442 ∧ fine = 500 * coveredDays)

/-- E-3.3, s. 563. $50 per day of delay. Covered filings, slips, claims, information and documents identified by statute are inputs. -/
def lateFilingOrPaymentFine (scope : Applicability)
    (coveredLateObligation : Prop) (daysLate fine : Nat) : Prop :=
  scope.verified ∧ (coveredLateObligation ∧ fine = 50 * daysLate)

/-- E-3.3, s. 564. The contravention list and limited cross-references in s. 564 are inputs. -/
def enumeratedContraventionsFine (scope : Applicability) (offenceEstablished : Prop) (amount : Nat) : Prop :=
  scope.verified ∧ offenceEstablished ∧ (FineRange.mk 500 10000).contains amount

/-- E-3.3, s. 564.1. False contribution declaration or prohibited contribution inducement. Additional double-contribution fine modeled separately. -/
def illegalContributionDeclarationOrInducementFine (scope : Applicability) (offenceEstablished : Prop)
    (history : OffenceHistory) (amount : Nat) : Prop :=
  scope.verified ∧ offenceEstablished ∧ (historyRange history ⟨5000, 20000⟩ ⟨10000, 30000⟩).contains amount

/-- E-3.3, s. 564.1.1. Elector false declaration concerning loan or suretyship. -/
def falseLoanOrSuretyDeclarationFine (scope : Applicability) (offenceEstablished : Prop)
    (history : OffenceHistory) (amount : Nat) : Prop :=
  scope.verified ∧ offenceEstablished ∧ (historyRange history ⟨5000, 20000⟩ ⟨10000, 30000⟩).contains amount

/-- E-3.3, s. 564.2. Listed finance contraventions or attempts, with additional double-contribution fine limited to the second paragraph's subset. The non-natural range applies to a legal person. -/
def enumeratedFinanceContraventionsFine (scope : Applicability) (offenceEstablished : Prop) (naturalPerson : Bool)
    (history : OffenceHistory) (amount : Nat) : Prop :=
  scope.verified ∧ offenceEstablished ∧ (actorRange naturalPerson
      (historyRange history ⟨5000, 20000⟩ ⟨10000, 30000⟩)
      (historyRange history ⟨10000, 50000⟩ ⟨50000, 200000⟩)).contains amount

/-- E-3.3, s. 565. Residual fine only when the Act or regulation has no other penalty. -/
def residualContraventionFine (scope : Applicability) (offenceEstablished : Prop) (amount : Nat) : Prop :=
  scope.verified ∧ offenceEstablished ∧ (FineRange.mk 500 500).contains amount

/-- E-3.3, s. 566. Aiding or specified secondary participation and knowledge of probable consequence. Apply to each attributed offence; the absence of a proposed plan is outside the predicate. -/
def participationLiability (scope : Applicability)
    (aidedByActOrOmission knewOrShouldHaveKnownProbableAid inducedOrAuthorizedOffense knewOrShouldHaveKnownProbableCommission : Prop) : Prop :=
  scope.verified ∧ ((aidedByActOrOmission ∧ knewOrShouldHaveKnownProbableAid) ∨ (inducedOrAuthorizedOffense ∧ knewOrShouldHaveKnownProbableCommission))

/-- E-3.3, s. 566.1. Presumption that party committed the offence where a listed actor committed, allowed or tolerated it. Prosecution with or instead of party is outside this predicate. -/
def partyOffensePresumption (scope : Applicability)
    (listedPartyActor committedAllowedOrTolerated : Prop) : Prop :=
  scope.verified ∧ (listedPartyActor ∧ committedAllowedOrTolerated)

/-- E-3.3, s. 567. Corrupt practice classification with actual judicial ruling under the narrow s. 559(1) exception. Use this section's list independently of s. 569. -/
def corruptElectoralPractice (scope : Applicability)
    (enumeratedOffense qualifyingJudicialRulingExcludes : Prop) : Prop :=
  scope.verified ∧ (enumeratedOffense ∧ ¬ qualifyingJudicialRulingExcludes)

/-- E-3.3, s. 568. Five-year ordinary disqualification for partisan work, voting, candidacy and listed public appointments from judgment. Apply the separate voting exception in s. 568.0.1. Listed convictions of Members also void election (s. 556.0.1, 557 or 558), modeled separately. -/
def ordinaryCorruptPracticeDisqualification (scope : Applicability)
    (convictedOfCorruptElectoralPractice withinFiveYearsFromJudgment : Prop) : Prop :=
  scope.verified ∧ (convictedOfCorruptElectoralPractice ∧ withinFiveYearsFromJudgment)

/-- E-3.3, s. 568.0.1. Retains voting/list status for specified first convictions despite ss. 1 and 568. A subsequent offence within five years triggers five years of loss from its judgment. Selected E-3.3 s. 564.2 references and E-2.2 s. 610 and E-2.3 s. 219.8 cross-references must be verified. -/
def retainsVotingStatusDespiteCorruptPractice (scope : Applicability)
    (convictedOfEnumeratedOffense qualifyingRepeatWithinFiveYears : Prop) : Prop :=
  scope.verified ∧ (convictedOfEnumeratedOffense ∧ ¬ qualifyingRepeatWithinFiveYears)

/-- E-3.3, s. 568.1. Judge considers alleged factors for above-minimum penalty request, including recurrence, offender status and size of expense or contribution. -/
def aboveMinimumFactorsRequired (scope : Applicability)
    (prosecutorRequestedAboveMinimum allegedCoveredFactor : Prop) : Prop :=
  scope.verified ∧ (prosecutorRequestedAboveMinimum ∧ allegedCoveredFactor)

/-- E-3.3, s. 569. Chief Electoral Officer prosecution power with D-9.1.1, s. 18 excluded, and seven-year default versus ten-year list in archived text. List and applicable temporal law verified independently. -/
def electoralProceedingPrescribed (scope : Applicability)
    (coveredTitleOffense : Prop) (extendedListOffense : Bool) (elapsedAnniversaryYears : Nat) : Prop :=
  scope.verified ∧ (coveredTitleOffense ∧ (if extendedListOffense then 10 else 7) ≤ elapsedAnniversaryYears)

/-- E-3.3, s. 569.1. C-65.1 Schedule I penalty proceedings and qualifying findings of guilt. Content under s. 21.7 first para. (1)–(3), (5) and agreement procedure are inputs. -/
def publicProcurementReporting (scope : Applicability)
    (scheduleIListed coveredProceeding coveredFindingOfGuilt proceedingInformationSent findingInformationSent agreementModeUsed : Prop) : Prop :=
  scope.verified ∧ (((scheduleIListed ∧ coveredProceeding) → proceedingInformationSent ∧ agreementModeUsed) ∧ ((scheduleIListed ∧ coveredFindingOfGuilt) → findingInformationSent ∧ agreementModeUsed))

/-- E-3.3, s. 570. Correction of permanent or election list and access to ballots limited to the Election Act procedures, despite A-2.1 ss. 89 and 9 respectively. -/
def electoralCorrectionAndBallotAccess (scope : Applicability)
    (correctionRequested correctionUnderAct ballotsAccessed accessUnderAct : Prop) : Prop :=
  scope.verified ∧ ((correctionRequested → correctionUnderAct) ∧ (ballotsAccessed → accessUnderAct))

/-- E-3.3, s. 571. Bar on executing an arrest warrant against an election officer on polling day. -/
def pollingDayArrestWarrantBar (scope : Applicability)
    (electionOfficer pollingDay : Prop) : Prop :=
  scope.verified ∧ (electionOfficer ∧ pollingDay)

/-- E-3.3, s. 572. Qualified elector is excused from compelled witness appearance on polling day. -/
def pollingDayWitnessExcused (scope : Applicability)
    (electorQualified pollingDay : Prop) : Prop :=
  scope.verified ∧ (electorQualified ∧ pollingDay)

/-- E-3.3, s. 572.1. No compelled testimony or document production about covered official duty information. -/
def electoralInvestigatorEvidenceProtection (scope : Applicability)
    (coveredOfficial informationObtainedInDuties : Prop) : Prop :=
  scope.verified ∧ (coveredOfficial ∧ informationObtainedInDuties)

/-- E-3.3, s. 572.2. Immunity for covered officials' good-faith acts or omissions in performance of duties. -/
def electoralOfficialGoodFaithImmunity (scope : Applicability)
    (coveredOfficial goodFaithActOrOmission inPerformanceOfDuties : Prop) : Prop :=
  scope.verified ∧ (coveredOfficial ∧ goodFaithActOrOmission ∧ inPerformanceOfDuties)

/-- E-3.3, s. 572.3. Civil action bar for publication of report, or good-faith publication of its extract or summary. -/
def officialReportCivilActionBar (scope : Applicability)
    (publicationOfChiefElectoralOfficerReport goodFaithPublicationOfExtractOrSummary : Prop) : Prop :=
  scope.verified ∧ (publicationOfChiefElectoralOfficerReport ∨ goodFaithPublicationOfExtractOrSummary)

/-- E-3.3, s. 573. Jurisdiction exception to review/provisional remedy bar. Court of Appeal summary annulment authority is outside this predicate. -/
def judicialReviewRestriction (scope : Applicability)
    (coveredActor inPerformanceOfDuties reviewOrProvisionalRemedy jurisdictionIssue : Prop) : Prop :=
  scope.verified ∧ (coveredActor ∧ inPerformanceOfDuties ∧ reviewOrProvisionalRemedy ∧ ¬ jurisdictionIssue)

/-- E-3.3, s. 575. Limited to the incumbent on April 24, 1989, whose office, remuneration, dismissal and pension rules continued. T-16 contribution computation, midpoint interest and 90-day notice are outside this predicate. -/
def incumbentChiefElectoralOfficerContinues (scope : Applicability)
    (heldOfficeOnApril241989 : Prop) : Prop :=
  scope.verified ∧ (heldOfficeOnApril241989)

/-- E-3.3, s. 576. Baseline incumbent continuity. Deeming and continuation after term where law provides remain open. -/
def incumbentAppointeeContinues (scope : Applicability)
    (inOfficeApril241989 appointedUnderReplacedProvision termUnexpired notReplaced hasNotLawfullyCeased : Prop) : Prop :=
  scope.verified ∧ (inOfficeApril241989 ∧ appointedUnderReplacedProvision ∧ termUnexpired ∧ notReplaced ∧ hasNotLawfullyCeased)

/-- E-3.3, s. 577. Continues E-3.2 regulations, orders and directives before a valid successor repeal, replacement or amendment, with amended versions assessed separately. -/
def formerElectionInstrumentsContinue (scope : Applicability)
    (madeUnderE32 notRepealedReplacedOrAmended : Prop) : Prop :=
  scope.verified ∧ (madeUnderE32 ∧ notRepealedReplacedOrAmended)

/-- E-3.3, s. 578. Continuation of covered former election authorizations. -/
def formerElectionAuthorizationContinues (scope : Applicability)
    (qualifyingPartyAuthorityOrCandidate grantedUnderE32 beforeApril241989 : Prop) : Prop :=
  scope.verified ∧ (qualifyingPartyAuthorityOrCandidate ∧ grantedUnderE32 ∧ beforeApril241989)

/-- E-3.3, s. 579. Proceedings for former E-3.2 offences instituted or continued under E-3.2. -/
def formerElectionOffenseProcedure (scope : Applicability)
    (proceedingForE32Offense : Prop) : Prop :=
  scope.verified ∧ (proceedingForE32Offense)

/-- E-3.3, s. 580. Former statutory funding transfers to the corresponding bodies without other formality. -/
def formerElectionFundsTransfer (scope : Applicability)
    (coveredOfficerFundsUnderE32 coveredCommissionFundsUnderR241 : Prop) : Prop :=
  scope.verified ∧ (coveredOfficerFundsUnderE32 ∨ coveredCommissionFundsUnderR241)

/-- E-3.3, s. 556.0.1. Controls legal qualification only. -/
def intentionalDeceptionGate (scope : Applicability)
    (coveredConduct statutoryElectionIntent applicableParodyOrSatire : Prop) : Prop :=
  scope.verified ∧ coveredConduct ∧ statutoryElectionIntent ∧ ¬ applicableParodyOrSatire

/-- E-3.3, ss. 564.1 and 564.2. For s. 564.2 the qualifying conviction is
    limited to the narrower list in its second paragraph. -/
def doubleContributionFine (scope : Applicability)
    (qualifyingConviction prosecutorApplicationAttached : Prop)
    (illegalContribution fine : Nat) : Prop :=
  scope.verified ∧ qualifyingConviction ∧ prosecutorApplicationAttached ∧
    fine = 2 * illegalContribution

/-- E-3.3, s. 568. The tailored conviction list is separate from disqualification. -/
def memberElectionVoid (scope : Applicability)
    (memberOfNationalAssembly convictionUnder55601_557_or558 : Prop) : Prop :=
  scope.verified ∧ memberOfNationalAssembly ∧ convictionUnder55601_557_or558

/-- E-3.3, s. 568.0.1. Date inputs refer to the second conviction's judgment. -/
def repeatedOffenseVotingLoss (scope : Applicability)
    (qualifyingRepeatWithinFiveYears withinFiveYearsFromSecondJudgment : Prop) : Prop :=
  scope.verified ∧ qualifyingRepeatWithinFiveYears ∧ withinFiveYearsFromSecondJudgment

end QuebecLaw.ProvincialElections.Provisions851To939
