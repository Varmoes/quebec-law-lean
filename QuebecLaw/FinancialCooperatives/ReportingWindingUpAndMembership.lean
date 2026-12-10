namespace QuebecLaw.FinancialCooperatives.ReportingWindingUpAndMembership

private def ifApplicable (condition applicable otherwise : Prop) : Prop :=
  (condition → applicable) ∧ (¬ condition → otherwise)

/-- Section 163. Default accounting principles and prescribed alternative requirements. -/
def AccountingBasisSatisfied
    (specialStandardsPrescribed followsSpecialStandards followsGenerallyAcceptedPrinciples : Prop) : Prop :=
  ifApplicable specialStandardsPrescribed followsSpecialStandards followsGenerallyAcceptedPrinciples

/-- Section 164. Board approval certified by at least two directors. -/
def ReportApprovalSatisfied
    (boardApproved : Prop) (certifyingDirectors : Nat) : Prop :=
  boardApproved ∧ 2 ≤ certifyingDirectors

/-- Section 165. Entitlement from ten days before the presentation meeting. -/
def FreeReportCopyEntitlement
    (member requestedCopy : Prop) (daysBeforeAnnualMeeting : Nat) : Prop :=
  member ∧ requestedCopy ∧ daysBeforeAnnualMeeting ≤ 10

/-- Section 166. Four-month submission obligations for Authority and applicable federation. -/
def AnnualReportTransmissionSatisfied
    (authorityReceivedWithinFourMonths creditUnion federationReceivedWithinFourMonths : Prop) : Prop :=
  authorityReceivedWithinFourMonths ∧ (creditUnion → federationReceivedWithinFourMonths)

/-- Section 167. Authority request and compliance with specified form and dates. -/
def InformationFilingSatisfied
    (authorityRequested compliantWithFormAndDates transmitted : Prop) : Prop :=
  authorityRequested → compliantWithFormAndDates ∧ transmitted

/-- Section 168. Trigger for applying divisions II and III of the Winding-up Act, subject to this Division. -/
def WindingUpReferencesApply
    (financialServicesCooperativeWindingUp : Prop) : Prop :=
  financialServicesCooperativeWindingUp

/-- Section 169. Three-quarter threshold of members present at special meeting. -/
def WindingUpResolutionEligible
    (specialMeeting : Prop) (membersPresent votesInFavour : Nat) : Prop :=
  specialMeeting ∧ 0 < membersPresent ∧ votesInFavour ≤ membersPresent ∧ 3 * membersPresent ≤ 4 * votesInFavour

/-- Section 170. Security gate and exception for a federation or fund liquidating a member credit union. -/
def LiquidatorSecuritySatisfied
    (exemptFederationOrSecurityFund securityGivenBeforePossession securityMaintained : Prop) : Prop :=
  ¬ exemptFederationOrSecurityFund → securityGivenBeforePossession ∧ securityMaintained

/-- Section 171. Authority, registrar, publication and additional credit union notice requirements. -/
def WindingUpFilingsSatisfied
    (certifiedResolutionSentAuthority registrarDeclarationWithinTenDays noticePublished creditUnion federationNoticeAndCertifiedCopyWithinTenDays : Prop) : Prop :=
  certifiedResolutionSentAuthority ∧ registrarDeclarationWithinTenDays ∧ noticePublished ∧ (creditUnion → federationNoticeAndCertifiedCopyWithinTenDays)

/-- Section 172. Suspension upon register deposit, subject to judicial authorization. -/
def PropertyProceedingsSuspended
    (declarationDeposited proceedingsAgainstProperty courtAuthorizedProceedings : Prop) : Prop :=
  declarationDeposited ∧ proceedingsAgainstProperty ∧ ¬ courtAuthorizedProceedings

/-- Section 173. Initial payments precede ranked redemption. -/
def ShareRedemptionPrioritySatisfied
    (debtsPaid windingUpCostsPaid section713SharesPaid redeemingByRank : Prop) : Prop :=
  debtsPaid ∧ windingUpCostsPaid ∧ section713SharesPaid ∧ redeemingByRank

/-- Section 174. Government-designated recipient if no member credit unions remain. -/
def ResidualAssetsForDesignatedPerson
    (federationWindingUpOrDissolved noMemberCreditUnionRemains : Prop) : Prop :=
  federationWindingUpOrDissolved ∧ noMemberCreditUnionRemains

/-- Section 175. Unconfirmed account routing based on member credit-union status. -/
def UnconfirmedAccountRecipient
    (accountUnconfirmed memberCreditUnion sentToFederation sentToAuthority : Prop) : Prop :=
  accountUnconfirmed → ifApplicable memberCreditUnion sentToFederation sentToAuthority

/-- Section 176. Liquidator obligation triggered by Authority request. -/
def RequestedLiquidatorReportSatisfied
    (authorityRequested transmittedAsRequired : Prop) : Prop :=
  authorityRequested → transmittedAsRequired

/-- Section 177. Duty to transmit the general-meeting section 15 report. -/
def MeetingSummaryCopySatisfied
    (sentAuthorityCopyOfSummarySubmittedUnderSection15 : Prop) : Prop :=
  sentAuthorityCopyOfSummarySubmittedUnderSection15

/-- Section 178. Final report and document routing after completion. -/
def FinalWindingUpFilingsSatisfied
    (windingUpComplete finalReportToAuthority memberCreditUnion recordsToFederation recordsToAuthority : Prop) : Prop :=
  windingUpComplete → finalReportToAuthority ∧ ifApplicable memberCreditUnion recordsToFederation recordsToAuthority

/-- Section 178.1. Former member credit-union debtor may obtain acquittance from federation. -/
def FederationAcquittanceAvailable
    (debtorOtherwiseEntitled previousFederationMember unobtainableBecauseOfWindingUp : Prop) : Prop :=
  debtorOtherwiseEntitled ∧ previousFederationMember ∧ unobtainableBecauseOfWindingUp

/-- Section 179. Authority may act before courts in winding-up matters. -/
def AuthorityCourtInterventionAvailable
    (matterConcernsWindingUp : Prop) : Prop :=
  matterConcernsWindingUp

/-- Section 180. Four cooperative dissolution grounds and advice gate. -/
def MinisterialDissolutionRequestEligible
    (advisable authorityAdviceObtained membersReducedBelowTwelve meetingMissing consecutiveThreeYearDefault liquidatorReportingDefault : Prop) : Prop :=
  advisable ∧ authorityAdviceObtained ∧ (membersReducedBelowTwelve ∨ meetingMissing ∨ consecutiveThreeYearDefault ∨ liquidatorReportingDefault)

/-- Section 181. Alternative credit-union dissolution grounds with completion of complex tests as inputs. -/
def CreditUnionDissolutionRequestEligible
    (advisable noncompliance191 alternativesFailedUnder191 noncompliance192 alternativesFailedUnder192 : Prop) : Prop :=
  advisable ∧ (noncompliance191 ∨ alternativesFailedUnder191 ∨ noncompliance192 ∨ alternativesFailedUnder192)

/-- Section 182. Sequential notice, observations, maintained default and expired cure period gate. -/
def DissolutionRequestRequiredAfterNotice
    (defaultAndPenaltyNotified observationsWindowAndReviewSatisfied defaultNoticeMaintained curePeriodExpired defaultRemedied : Prop) : Prop :=
  defaultAndPenaltyNotified ∧ observationsWindowAndReviewSatisfied ∧ defaultNoticeMaintained ∧ curePeriodExpired ∧ ¬ defaultRemedied

/-- Section 183. Register deposit date determines dissolution. -/
def DissolutionEffectiveOn
    (depositDate dateConsidered : Nat) : Prop :=
  depositDate = dateConsidered

/-- Section 184. Dissolution triggers Minister of Revenue role. -/
def MinisterOfRevenueLiquidates
    (financialServicesCooperativeDissolved : Prop) : Prop :=
  financialServicesCooperativeDissolved

/-- Section 185. Dissolved credit-union asset destination by former federation membership. -/
def CreditUnionResidualAssetRouting
    (creditUnionDissolved formerMemberOfFederation toFormerFederation toGovernmentDesignee : Prop) : Prop :=
  creditUnionDissolved → ifApplicable formerMemberOfFederation toFormerFederation toGovernmentDesignee

/-- Section 185.1. Applies section 178.1 with necessary modifications on dissolution. -/
def AdaptedAcquittanceRuleApplies
    (creditUnionDissolved : Prop) : Prop :=
  creditUnionDissolved

/-- Section 185.2. Winding-up or dissolution does not itself bar designated contractual performance or compensation. -/
def FederationEndDoesNotBarContract
    (windingUpOrDissolved designatedFinancialContract enteredByFederation proposedActionUnderTerms : Prop) : Prop :=
  windingUpOrDissolved ∧ designatedFinancialContract ∧ enteredByFederation ∧ proposedActionUnderTerms

/-- Section 186. General credit-union membership requirement subject to exemptions. -/
def FederationMembershipRequired
    (creditUnion exemption188 exemption189 : Prop) : Prop :=
  creditUnion ∧ ¬ exemption188 ∧ ¬ exemption189

/-- Section 187. Federation undertaking for admission and sufficient guarantees upon request. -/
def OrdinaryEstablishmentGate
    (federationUndertookAdmission federationUndertookGuaranteesOnRequest : Prop) : Prop :=
  federationUndertookAdmission ∧ federationUndertookGuaranteesOnRequest

/-- Section 188. Discretionary establishment or membership exemption gate based on advice and founders’ guarantees. -/
def EstablishmentExemptionEligible
    (ministerConsidersAdvisable authorityAdviceObtained foundersFurnishedSufficientGuarantees : Prop) : Prop :=
  ministerConsidersAdvisable ∧ authorityAdviceObtained ∧ foundersFurnishedSufficientGuarantees

/-- Section 189. Discretionary membership exemption for an existing member credit union. -/
def ExistingMemberExemptionEligible
    (memberCreditUnion ministerConsidersAdvisable authorityAdviceObtained obligationsFulfilledOrAgreement sufficientlyGuaranteed : Prop) : Prop :=
  memberCreditUnion ∧ ministerConsidersAdvisable ∧ authorityAdviceObtained ∧ obligationsFulfilledOrAgreement ∧ sufficientlyGuaranteed

end QuebecLaw.FinancialCooperatives.ReportingWindingUpAndMembership
