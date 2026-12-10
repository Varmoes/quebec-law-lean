namespace QuebecLaw.MunicipalElections.Provisions761To800

/-- E-2.2, s. 592. Inducement branch respecting waiver or demand for poll. Reciprocal conduct and factual classification remain open. -/
def referendumWaiverInducementOffence (purposeInfluencesHoldingPoll inducesOrAttemptsOrIncitesAbstention prohibitedBenefitOrThreat : Prop) : Prop := purposeInfluencesHoldingPoll ∧ inducesOrAttemptsOrIncitesAbstention ∧ prohibitedBenefitOrThreat

/-- E-2.2, s. 593. Inducement branch respecting the referendum vote. Reciprocal provisions and factual classification remain open. -/
def referendumVoteInducementOffence (purposeInfluencesReferendumVote obtainsAttemptsOrIncitesAbstention prohibitedBenefitOrThreat : Prop) : Prop := purposeInfluencesReferendumVote ∧ obtainsAttemptsOrIncitesAbstention ∧ prohibitedBenefitOrThreat

/-- E-2.2, s. 594. Election officer branch for partisan activity on duty day. Other actors and §284 remain open. -/
def partisanActivityOfficerOffence (electionOfficer dayOfficerToPerformDuties partisanActivity : Prop) : Prop := electionOfficer ∧ dayOfficerToPerformDuties ∧ partisanActivity

/-- E-2.2, s. 595. Excess election expense branch. Incomplete filing, claim payment and elector offences remain open. -/
def agentExcessExpenseOffence (officialAgentOrDeputy incursOrAuthorizes abovePermittedMaximum : Prop) : Prop := officialAgentOrDeputy ∧ incursOrAuthorizes ∧ abovePermittedMaximum

/-- E-2.2, s. 595.0.1. Incomplete or false financial filing. Payment under §§499.14–499.15 remains open. -/
def leadershipFinancialFilingOffence (leadershipFinancialRepresentativeOrDeputy filesQualifyingDocument incompleteOrFalse : Prop) : Prop := leadershipFinancialRepresentativeOrDeputy ∧ filesQualifyingDocument ∧ incompleteOrFalse

/-- E-2.2, s. 595.1. Offence gate for permitting improperly incurred or paid election or leadership expenses. External rules remain classified. -/
def candidateOrLeaderImproperExpenseOffence (candidateLeaderOrInterimLeader permitsCoveredExpense contraryToApplicableDivisions : Prop) : Prop := candidateLeaderOrInterimLeader ∧ permitsCoveredExpense ∧ contraryToApplicableDivisions

/-- E-2.2, s. 596. Payment of known contested election claim subject to official representative §473 route. Knowledge and payment remain external. -/
def contestedElectionClaimPaymentOffence (paysCoveredClaim knowsOfficialAgentContests officialRepresentative compliantWithSection473 : Prop) : Prop := paysCoveredClaim ∧ knowsOfficialAgentContests ∧ ¬ (officialRepresentative ∧ compliantWithSection473)

/-- E-2.2, s. 597. Incomplete or false filing by official representative or delegate. Evidence remains external. -/
def officialRepresentativeDefectiveFilingOffence (officialRepresentativeOrDelegate filesCoveredDocument incompleteOrFalse : Prop) : Prop := officialRepresentativeOrDelegate ∧ filesCoveredDocument ∧ incompleteOrFalse

/-- E-2.2, s. 598. Knowledge element for auditor’s incomplete or false report. Report and knowledge proof remain external. -/
def authorizedPartyAuditorDefectiveReportOffence (authorizedPartyAuditor producesReport knowsIncompleteOrFalse : Prop) : Prop := authorizedPartyAuditor ∧ producesReport ∧ knowsIncompleteOrFalse

/-- E-2.2, s. 599. Actor’s direct conduct relating to unauthorized party or candidate. Allowance and leadership branches remain open. -/
def unauthorizedPartyFinancingOffence (actsForUnauthorizedPartyOrCandidate solicitsCollectsIncursExpenseOrContractsLoan : Prop) : Prop := actsForUnauthorizedPartyOrCandidate ∧ solicitsCollectsIncursExpenseOrContractsLoan

/-- E-2.2, s. 600. Knowing acceptance of listed role while disqualified. Roles and disqualification remain classified. -/
def acceptsDisqualifiedElectionAppointmentOffence (acceptsListedAppointment knowsDisqualified : Prop) : Prop := acceptsListedAppointment ∧ knowsDisqualified

/-- E-2.2, s. 601. Both signature offence branches. Proof of signature and elector status remains open. -/
def improperPartyApplicationSignatureOffence (signsAsMemberKnowingNotMunicipalElector affixesOthersNameAsSupport : Prop) : Prop := signsAsMemberKnowingNotMunicipalElector ∨ affixesOthersNameAsSupport

/-- E-2.2, s. 602. Knowledge and allowance by collector. Signature context and authorization remain external. -/
def partyApplicationSignatureCollectorOffence (responsibleForCollectingSignatures allowsCoveredSignature knowsSignerIneligibleOrWrongIdentity : Prop) : Prop := responsibleForCollectingSignatures ∧ allowsCoveredSignature ∧ knowsSignerIneligibleOrWrongIdentity

/-- E-2.2, s. 603. Knowledge of absent qualifying role or written authority. Receipt and authority proof remain external. -/
def contributionToKnownUnauthorizedPersonOffence (makesContribution knowsRecipientUnauthorized : Prop) : Prop := makesContribution ∧ knowsRecipientUnauthorized

/-- E-2.2, s. 604. Unpaid covered claim before filing and exclusion for contested claims. Period and proof remain external. -/
def agentUnpaidElectionClaimOffence (officialAgent receivedCoveredClaimWithinSixtyDays failedToPayBeforeFiling contestsClaim : Prop) : Prop := officialAgent ∧ receivedCoveredClaimWithinSixtyDays ∧ failedToPayBeforeFiling ∧ ¬ contestsClaim

/-- E-2.2, s. 605. Premature reimbursement branch. Recipient and other restrictions remain open. -/
def treasurerEarlyElectionReimbursementOffence (treasurer reimbursesCoveredElectionExpense applicableReturnFiled : Prop) : Prop := treasurer ∧ reimbursesCoveredElectionExpense ∧ ¬ applicableReturnFiled

/-- E-2.2, s. 605.1. Improper allowance offense. Underlying funding and payment circumstances remain classified. -/
def treasurerImproperAllowanceOffence (treasurer paysAuthorizedPartyAllowance circumstancesUnder449_1And449_2 : Prop) : Prop := treasurer ∧ paysAuthorizedPartyAllowance ∧ ¬ circumstancesUnder449_1And449_2

/-- E-2.2, s. 606. Seven-year records and remittance alternatives. Documentation and procedural classification remain external. -/
def partyRepresentativeRetentionOffence (authorizedPartyOfficialRepresentative failsRequiredSevenYearRetention failsRequiredRemittance : Prop) : Prop := authorizedPartyOfficialRepresentative ∧ (failsRequiredSevenYearRetention ∨ failsRequiredRemittance)

/-- E-2.2, s. 607. Post-event contribution-purpose offence. Remaining handling of funds or assets remains open. -/
def independentRepresentativePostEventSolicitationOffence (authorizedIndependentOfficialRepresentative afterApplicableEvent solicitsCollectsOrAllows purposeIsDebtDuringAuthorization : Prop) : Prop := authorizedIndependentOfficialRepresentative ∧ afterApplicableEvent ∧ solicitsCollectsOrAllows ∧ ¬ purposeIsDebtDuringAuthorization

/-- E-2.2, s. 608. Failure to remit after withdrawal notice within ten days. Receipt and statutory timing remain external. -/
def authorizationWithdrawalAssetRemittanceOffence (holdsCoveredFundsOrAssets withdrawalNoticeReceived tenDayPeriodExpired remittedTimely : Prop) : Prop := holdsCoveredFundsOrAssets ∧ withdrawalNoticeReceived ∧ tenDayPeriodExpired ∧ ¬ remittedTimely

/-- E-2.2, s. 609. Post-merger report branch. Withdrawal documents under §408 remain open. -/
def partyMergerReportOffence (partyMerged sixtyDaysElapsed section419ReportSentTimely : Prop) : Prop := partyMerged ∧ sixtyDaysElapsed ∧ ¬ section419ReportSentTimely

/-- E-2.2, s. 610. Knowing collection from ineligible contributor branch. Other grounds and electoral qualification remain open. -/
def knowinglyCollectsIneligibleContributionOffence (listedCollector collectedContribution knowsContributorIneligible : Prop) : Prop := listedCollector ∧ collectedContribution ∧ knowsContributorIneligible

/-- E-2.2, s. 610.1. Candidate receipt branch under applicable smaller-municipality conditions. Donor and intermediary offences remain open. -/
def candidateCollectsProhibitedGiftOffence (candidateInCoveredMunicipality collectedLegalPersonGift collectedNaturalPersonGiftExceedingCap : Prop) : Prop := candidateInCoveredMunicipality ∧ (collectedLegalPersonGift ∨ collectedNaturalPersonGiftExceedingCap)

/-- E-2.2, s. 611. Unqualified activity for authorized party or independent candidate. Appointment and writing remain classified. -/
def unauthorizedContributionOrOrdinaryExpenseOffence (coveredContributionActivityOrOrdinaryExpense lacksStatutoryRoleOrWrittenDesignation : Prop) : Prop := coveredContributionActivityOrOrdinaryExpense ∧ lacksStatutoryRoleOrWrittenDesignation

/-- E-2.2, s. 612. Receipt offence branch. -/
def receiptOmissionContributionOffence (coveredCollector collectsContribution issuesReceipt : Prop) : Prop := coveredCollector ∧ collectsContribution ∧ ¬ issuesReceipt

/-- E-2.2, s. 612.1. Strict amount boundary and §436 noncompliance. Financial evidence remains external. -/
def electorImproperLargeContributionOffence (elector compliesWithSection436 : Prop) (dollars : Nat) : Prop := elector ∧ 50 < dollars ∧ ¬ compliesWithSection436

/-- E-2.2, s. 613. Deposit omission branch. Other remittance offences remain open. -/
def officialRepresentativeDepositOffence (officialRepresentative coveredFunds depositsInQuebecFinancialInstitutionBranch : Prop) : Prop := officialRepresentative ∧ coveredFunds ∧ ¬ depositsInQuebecFinancialInstitutionBranch

/-- E-2.2, s. 614. Immediate remittance upon awareness. Valuation and proof remain external. -/
def unremittedContraryContributionOffence (holdsCoveredContraryContribution knowsOfContravention immediatelyRemitsRequiredAmount : Prop) : Prop := holdsCoveredContraryContribution ∧ knowsOfContravention ∧ ¬ immediatelyRemitsRequiredAmount

/-- E-2.2, s. 615. Free media allocation with inequitable service. Election period and comparator categories remain externally classified. -/
def inequitableFreeMediaOffence (coveredMediaActor coveredFreeAllocation equitableOfferToProperComparators : Prop) : Prop := coveredMediaActor ∧ coveredFreeAllocation ∧ ¬ equitableOfferToProperComparators

/-- E-2.2, s. 616. Six-month nonpayment and contested-account exception. Calendar and evidence remain external. -/
def unpaidOrdinaryAccountOffence (officialRepresentative receivedCoveredAccount sixMonthsElapsed paidTimely contested : Prop) : Prop := officialRepresentative ∧ receivedCoveredAccount ∧ sixMonthsElapsed ∧ ¬ paidTimely ∧ ¬ contested

/-- E-2.2, s. 617. Unauthorized borrowing and knowing lending branches. Office and knowledge remain external. -/
def unauthorizedPartyLoanOffence (contractsCoveredLoanWhileNotOfficialRepresentative lendsKnowingRecipientNotOfficialRepresentative : Prop) : Prop := contractsCoveredLoanWhileNotOfficialRepresentative ∨ lendsKnowingRecipientNotOfficialRepresentative

/-- E-2.2, s. 618. Written loan detail branch only. Elector payment method, surety and other offences remain open. -/
def loanDocumentationOffence (officialRepresentative contractedLoan writingWithRequiredSection447Details : Prop) : Prop := officialRepresentative ∧ contractedLoan ∧ ¬ writingWithRequiredSection447Details

/-- E-2.2, s. 619. Improper deposit branch. Mixed-use expenditure and fund tracing remain separate. -/
def improperElectionFundDepositOffence (officialRepresentative depositsIntoElectionFund collectedUnderChapter : Prop) : Prop := officialRepresentative ∧ depositsIntoElectionFund ∧ ¬ collectedUnderChapter

/-- E-2.2, s. 620. Payment from outside election fund. Fund and expense classification remain external. -/
def payingElectionExpenseFromWrongFundOffence (agentOrDeputy paysElectionExpense fromApplicableElectionFund : Prop) : Prop := agentOrDeputy ∧ paysElectionExpense ∧ ¬ fromApplicableElectionFund

/-- E-2.2, s. 621. Québec financial institution account branch. Separate account requirement remains open. -/
def electionFundDepositOffence (officialAgent fundsPlacedAtDisposal depositsAtQuebecBranch : Prop) : Prop := officialAgent ∧ fundsPlacedAtDisposal ∧ ¬ depositsAtQuebecBranch

/-- E-2.2, s. 622. Authority offence branch, with authority classified for ordinary and §452 expenses. Other use offence remains open. -/
def unauthorizedElectionExpenseOffence (incursOrAuthorizesElectionExpense coveredAuthority : Prop) : Prop := incursOrAuthorizesElectionExpense ∧ ¬ coveredAuthority

/-- E-2.2, s. 623. Unauthorized order branch including applicable §452 route. Price branches and evidence remain open. -/
def unauthorizedElectionExpenseOrderOffence (acceptsOrExecutesCoveredOrder authorizedOrder : Prop) : Prop := acceptsOrExecutesCoveredOrder ∧ ¬ authorizedOrder

/-- E-2.2, s. 624. Producer/disseminator disclosure branch. §463–463.1 particulars and other actors remain classified. -/
def electionAdvertisingDisclosureOffence (coveredActor manufacturesPrintsOrDisseminatesElectionMaterial requiredInformationPresent : Prop) : Prop := coveredActor ∧ manufacturesPrintsOrDisseminatesElectionMaterial ∧ ¬ requiredInformationPresent

/-- E-2.2, s. 624.1. Offence cross-reference to specified provisions. Underlying contraventions remain separate. -/
def privateIntervenorSpecifiedContraventionOffence (contravenesProvisionListedIn624_1 : Prop) : Prop := contravenesProvisionListedIn624_1

/-- E-2.2, s. 625. Payment without qualifying invoice. Voucher evidence and statutory particulars remain external. -/
def electionExpensePaymentWithoutInvoiceOffence (authorizedToIncurExpense paysElectionExpense invoiceWithSection466Particulars : Prop) : Prop := authorizedToIncurExpense ∧ paysElectionExpense ∧ ¬ invoiceWithSection466Particulars

end QuebecLaw.MunicipalElections.Provisions761To800
