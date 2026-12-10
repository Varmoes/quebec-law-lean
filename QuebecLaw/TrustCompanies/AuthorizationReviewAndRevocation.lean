namespace QuebecLaw.TrustCompanies.AuthorizationReviewAndRevocation

/-- Section 120. Three authorization review routes. -/
def AuthorizationReviewTriggered
    (authorityInitiative qualifyingCompanyApplication noticeOfReviewableOperation : Prop) : Prop :=
  authorityInitiative ∨ qualifyingCompanyApplication ∨ noticeOfReviewableOperation

/-- Section 121. Available reviewed-authorization outcomes. -/
def IsAuthorizationReviewDisposition
    (maintained attachedTerms withdrewTerms revoked suspended : Prop) : Prop :=
  maintained ∨ attachedTerms ∨ withdrewTerms ∨ revoked ∨ suspended

/-- Section 122. Authority may initiate a review when necessary for compliance in its opinion. -/
def AuthorityInitiatedReviewAvailable
    (authorityConsidersNecessaryToEnsureCompliance : Prop) : Prop :=
  authorityConsidersNecessaryToEnsureCompliance

/-- Section 123. Review duty for company-initiated removal request. -/
def CompanyReviewRequired
    (companyAppliesToWithdrawAttachedConditionOrRestriction : Prop) : Prop :=
  companyAppliesToWithdrawAttachedConditionOrRestriction

/-- Section 124. Information, reasons and prescribed filing costs. -/
def ReviewApplicationContentsSatisfied
    (conditionOrRestrictionSpecified reasonsIncluded otherPrescribedInformationIncluded costsAndFeesFiled : Prop) : Prop :=
  conditionOrRestrictionSpecified ∧ reasonsIncluded ∧ otherPrescribedInformationIncluded ∧ costsAndFeesFiled

/-- Section 125. Receipt of complete filing triggers Authority review. -/
def CompleteReviewApplicationTriggersReview
    (applicationReceived informationReceived costsAndFeesReceived : Prop) : Prop :=
  applicationReceived ∧ informationReceived ∧ costsAndFeesReceived

/-- Section 126. Review trigger for listed operations with Québec and significance gates for asset/control cases. -/
def NotifiedOperationRequiresReview
    (notified amalgamation homeRegulatorChange changeOfFormOrDivision otherName authorizedQuebecCompany significantListedAssetOrControlOperation : Prop) : Prop :=
  notified ∧ (amalgamation ∨ homeRegulatorChange ∨ changeOfFormOrDivision ∨ otherName ∨ (authorizedQuebecCompany ∧ significantListedAssetOrControlOperation))

/-- Section 127. Five-percent safe threshold for positive prior-year closing assets. -/
def AssetVariationDeemedNotSignificant
    (precedingFiscalYearEndAssets absoluteAssetValueVariation : Nat) : Prop :=
  0 < precedingFiscalYearEndAssets ∧ 20 * absoluteAssetValueVariation ≤ precedingFiscalYearEndAssets

/-- Section 128. Filing form, costs and thirty days before the sole or first operation. -/
def OperationNoticeFilingSatisfied
    (authorityForm costsAndFeesFiled : Prop) (daysBeforeFirstListedOperation : Nat) : Prop :=
  authorityForm ∧ costsAndFeesFiled ∧ 30 ≤ daysBeforeFirstListedOperation

/-- Section 129. Core amalgamation notice fields. -/
def AmalgamationNoticeCoreItemsPresent
    (partyNamesAndAddresses resultingName resultingForm resultingHeadOffice additionalInformation : Prop) : Prop :=
  partyNamesAndAddresses ∧ resultingName ∧ resultingForm ∧ resultingHeadOffice ∧ additionalInformation

/-- Section 130. Core description, identity and new legislation references. -/
def RegulatorChangeNoticeCoreItemsPresent
    (operationDescribed companyNameAndAddress exactNewGoverningActs : Prop) : Prop :=
  operationDescribed ∧ companyNameAndAddress ∧ exactNewGoverningActs

/-- Section 131. Operation description and applicable new form and legislation. -/
def ReorganizationNoticeFormDetailsSatisfied
    (operationDescribed applicableFormAndGoverningActIncluded : Prop) : Prop :=
  operationDescribed ∧ applicableFormAndGoverningActIncluded

/-- Section 132. Three name change notice fields. -/
def NameChangeNoticeContentsSatisfied
    (currentName address proposedName : Prop) : Prop :=
  currentName ∧ address ∧ proposedName

/-- Section 133. Description, party particulars and Authority requirements. -/
def AssetOperationNoticeContentsSatisfied
    (operationAndAssetsDescribed partyNamesAndAddresses additionalInformation : Prop) : Prop :=
  operationAndAssetsDescribed ∧ partyNamesAndAddresses ∧ additionalInformation

/-- Section 134. Bulletin publication with exception for paragraph 5 operations. -/
def OperationNoticePublicationRequired
    (qualifyingNoticeReceived assetOrControlOperationUnder126Paragraph5 : Prop) : Prop :=
  qualifyingNoticeReceived ∧ ¬ assetOrControlOperationUnder126Paragraph5

/-- Section 135. Authorization transfer subject to Authority’s revocation or suspension determination. -/
def AuthorizationPassesToResultingCompany
    (resultingCompany existsRevocationOrSuspensionNecessity : Prop) : Prop :=
  resultingCompany ∧ ¬ existsRevocationOrSuspensionNecessity

/-- Section 136. Operation notice does not discharge triggered applications. -/
def AdditionalOperationApplicationRequired
    (operationInvolvesVoluntaryRevocation operationInvolvesNewActivityRequiringAuthorization : Prop) : Prop :=
  operationInvolvesVoluntaryRevocation ∨ operationInvolvesNewActivityRequiringAuthorization

/-- Section 137. Chapter X route for specified actions. -/
def ChapterTenGovernsAuthorizationAction
    (revocation suspension attachingConditionsOrRestrictions : Prop) : Prop :=
  revocation ∨ suspension ∨ attachingConditionsOrRestrictions

/-- Section 138. Authority order on company request classified as voluntary. -/
def VoluntaryRevocationClassified
    (authorityOrdered companyApplied : Prop) : Prop :=
  authorityOrdered ∧ companyApplied

/-- Section 139. Finality when no covered contracts or other acts continue to bind. -/
def RevocationIsFinal
    (revocationOccurred stillBoundByContractsOrOtherActsUnderAuthorization : Prop) : Prop :=
  revocationOccurred ∧ ¬ stillBoundByContractsOrOtherActsUnderAuthorization

/-- Section 140. Prohibition on new commitment or offer with existing counterparty-right exception. -/
def NewCommitmentProhibited
    (effectiveRevocationOrSuspension coveredNewCommitmentOrOffer honoursPreexistingCounterpartyRight : Prop) : Prop :=
  effectiveRevocationOrSuspension ∧ coveredNewCommitmentOrOffer ∧ ¬ honoursPreexistingCounterpartyRight

/-- Section 141. Revocation by operation of law on external dissolution or liquidation. -/
def AuthorizationRevokedByLaw
    (externallyCausedDissolution externallyCausedLiquidation : Prop) : Prop :=
  externallyCausedDissolution ∨ externallyCausedLiquidation

/-- Section 142. Public-interest gate and alternative grounds for intervention. -/
def AuthorityMayRevokeOrSuspend
    (publicInterest authorityActDefault frequentContractualDefault significantInterestInterference threeYearsWithoutLocalActivities externalStatuteFailureAndPrudentialFinding complianceProgramDefault : Prop) : Prop :=
  publicInterest ∧ (authorityActDefault ∨ frequentContractualDefault ∨ significantInterestInterference ∨ threeYearsWithoutLocalActivities ∨ externalStatuteFailureAndPrudentialFinding ∨ complianceProgramDefault)

/-- Section 143. Necessary conditions may be imposed instead of revocation or suspension. -/
def RemedialAuthorizationTermsAvailable
    (section142Case termsNeededForCompliance : Prop) : Prop :=
  section142Case ∧ termsNeededForCompliance

/-- Section 144. Written prior notice and observation window before covered intervention. -/
def CompulsoryInterventionNoticeSatisfied
    (priorWrittenNotice : Prop) (observationDaysGranted : Nat) : Prop :=
  priorWrittenNotice ∧ 10 ≤ observationDaysGranted

/-- Section 145. Thirty-day contest period before Financial Markets Administrative Tribunal. -/
def InterventionContestTimely
    (decisionUnder142Or143 : Prop) (daysSinceNotification : Nat) : Prop :=
  decisionUnder142Or143 ∧ daysSinceNotification ≤ 30

/-- Section 146. Prompt publication on revocation by operation of law and expiry trigger for ordinary case. -/
def RevocationNoticeTimingSatisfied
    (revokedByLaw publishedWithoutDelay contestPeriodExpired : Prop) : Prop :=
  (revokedByLaw ∧ publishedWithoutDelay) ∨ (¬ revokedByLaw ∧ contestPeriodExpired)

/-- Section 147. Existing commitments require continuity or arranged qualified succession. -/
def VoluntaryRevocationContractGateSatisfied
    (boundAtApplication remainsBound qualifiedSuccessorArrangedAsObligationsEnd : Prop) : Prop :=
  boundAtApplication → remainsBound ∨ qualifiedSuccessorArrangedAsObligationsEnd

/-- Section 148. Application, notice, documentation and fee requirements. -/
def VoluntaryRevocationFilingSatisfied
    (applicationFiled writtenNoticeFiled prescribedDocumentsFiled prescribedCostsAndFeesFiled : Prop) : Prop :=
  applicationFiled ∧ writtenNoticeFiled ∧ prescribedDocumentsFiled ∧ prescribedCostsAndFeesFiled

/-- Section 149. Describe existing successor arrangements and other prescribed particulars. -/
def RevocationApplicationContentsSatisfied
    (anyQualifiedSuccessorArrangementsDescribed prescribedInformationIncluded : Prop) : Prop :=
  anyQualifiedSuccessorArrangementsDescribed ∧ prescribedInformationIncluded

end QuebecLaw.TrustCompanies.AuthorizationReviewAndRevocation
