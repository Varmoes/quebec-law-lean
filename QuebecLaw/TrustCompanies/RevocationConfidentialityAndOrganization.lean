namespace QuebecLaw.TrustCompanies.RevocationConfidentialityAndOrganization

/-- Section 150. Cessation date and applicable successor identities and addresses. -/
def RevocationNoticeContentsSatisfied
    (cessationDateIncluded successorApplicable namesAndAddressesIncluded : Prop) : Prop :=
  cessationDateIncluded ∧ (successorApplicable → namesAndAddressesIncluded)

/-- Section 151. Bulletin publication and successor-triggered distribution by the company. -/
def RevocationNoticeDistributionSatisfied
    (publishedInAuthorityBulletin successorApplicable sentToAllAffectedRightHolders : Prop) : Prop :=
  publishedInAuthorityBulletin ∧ (successorApplicable → sentToAllAffectedRightHolders)

/-- Section 152. Three alternatives the applicant must show for a revocation grant. -/
def RevocationGrantGateSatisfied
    (noCoveredObligations coveredObligationsCanContinueToMaturityInCompliance adequateSuccessorProtectsRightHolders noticeSentToRightHolders : Prop) : Prop :=
  noCoveredObligations ∨ coveredObligationsCanContinueToMaturityInCompliance ∨ (adequateSuccessorProtectsRightHolders ∧ noticeSentToRightHolders)

/-- Section 153. Decision document to company and publication in bulletin. -/
def RevocationDecisionDistributionSatisfied
    (attestingDocumentSentToCompany publishedInBulletin : Prop) : Prop :=
  attestingDocumentSentToCompany ∧ publishedInBulletin

/-- Section 154. Authority duty to maintain authorized company register. -/
def TrustCompanyRegisterDutySatisfied
    (registerEstablished keptCurrent containsRequiredCompanyInformation : Prop) : Prop :=
  registerEstablished ∧ keptCurrent ∧ containsRequiredCompanyInformation

/-- Section 155. Duty within thirty days unless Authority informed under the Act. -/
def RegisterChangeDeclarationSatisfied
    (registerInformationChanged authorityOtherwiseInformed conformingDeclarationFiled : Prop) (daysFromChange : Nat) : Prop :=
  registerInformationChanged ∧ ¬ authorityOtherwiseInformed → conformingDeclarationFiled ∧ daysFromChange ≤ 30

/-- Section 156. Core conditions for privilege against evidentiary use and compulsion. -/
def SupervisoryEvidenceProtected
    (informationDeterminedByMinister heldByTrustCompany relatesToAuthoritySupervision civilOrAdministrativeProceeding : Prop) : Prop :=
  informationDeterminedByMinister ∧ heldByTrustCompany ∧ relatesToAuthoritySupervision ∧ civilOrAdministrativeProceeding

/-- Section 157. Concerned company may use evidence in qualifying proceedings on regulatory conditions. -/
def ConcernedCompanyMayUseConfidentialEvidence
    (companyConcerned regulatoryConditionsMet coveredAdministrationOrEnforcementProceeding listedPartyBroughtProceeding : Prop) : Prop :=
  companyConcerned ∧ regulatoryConditionsMet ∧ coveredAdministrationOrEnforcementProceeding ∧ listedPartyBroughtProceeding

/-- Section 158. Protected information sent to Authority does not waive protection. -/
def PrivilegedDisclosureToAuthorityDoesNotWaive
    (communicationToAuthority protectedBySecrecyPrivilegeOrOtherEvidenceRule : Prop) : Prop :=
  communicationToAuthority ∧ protectedBySecrecyPrivilegeOrOtherEvidenceRule

/-- Section 159. Two confidentiality chapter exclusions. -/
def ConfidentialityChapterExcluded
    (informationRequiredPublic heldByAuthorizedCompany containedInDocumentSentUnderAnotherAct : Prop) : Prop :=
  informationRequiredPublic ∨ (heldByAuthorizedCompany ∧ containedInDocumentSentUnderAnotherAct)

/-- Section 160. Business Corporations Act origin and election under Title III. -/
def TitleThreeScopeSatisfied
    (constitutedContinuedOrAmalgamatedUnderBusinessCorporationsAct electedRegulation : Prop) : Prop :=
  constitutedContinuedOrAmalgamatedUnderBusinessCorporationsAct ∧ electedRegulation

/-- Section 161. Regulated status through filing, publication and ministerial decision. -/
def CorporationBecomesRegulated
    (applicationFiledWithAuthority noticeOfIntentionPublished ministerSoDecided : Prop) : Prop :=
  applicationFiledWithAuthority ∧ noticeOfIntentionPublished ∧ ministerSoDecided

/-- Section 162. Shareholder authorization is necessary to apply. -/
def CorporationMayApplyForRegulation
    (shareholdersAuthorized : Prop) : Prop :=
  shareholdersAuthorized

/-- Section 163. Special resolution and authority to prepare and sign documents. -/
def ShareholderResolutionContentsSatisfied
    (specialResolution authorizesApplication authorizesDirectorOrOfficerToPrepareAndSign : Prop) : Prop :=
  specialResolution ∧ authorizesApplication ∧ authorizesDirectorOrOfficerToPrepareAndSign

/-- Section 164. Repurchase right on adoption, including shareholders without voting rights. -/
def ShareRepurchaseRightTriggered
    (shareholder qualifyingSpecialResolutionAdopted : Prop) : Prop :=
  shareholder ∧ qualifyingSpecialResolutionAdopted

/-- Section 165. Notice states business names, proposed regulated activities and head-office information. -/
def TitleThreeNoticeContentsSatisfied
    (nameInformationIncluded activitiesIncluded headOfficeInformationIncluded : Prop) : Prop :=
  nameInformationIncluded ∧ activitiesIncluded ∧ headOfficeInformationIncluded

/-- Section 166. Application must include intended notice and Minister-prescribed information. -/
def TitleThreeApplicationContentsSatisfied
    (noticeInformationIncluded prescribedMinisterialInformationIncluded : Prop) : Prop :=
  noticeInformationIncluded ∧ prescribedMinisterialInformationIncluded

/-- Section 167. Significant interest holder names and addresses. -/
def SignificantHolderDisclosureSatisfied
    (namesAndAddressesOfAllSignificantInterestHolders : Prop) : Prop :=
  namesAndAddressesOfAllSignificantInterestHolders

/-- Section 168. Six prescribed components accompanying application. -/
def CorporationApplicationAttachmentsSatisfied
    (notice articles capitalStructurePlanBusinessPlanThreeYearForecasts certifiedSpecialResolution otherPrescribedDocuments prescribedFees : Prop) : Prop :=
  notice ∧ articles ∧ capitalStructurePlanBusinessPlanThreeYearForecasts ∧ certifiedSpecialResolution ∧ otherPrescribedDocuments ∧ prescribedFees

/-- Section 169. Filing with Authority and required materials. -/
def TitleThreeApplicationFiledProperly
    (filedWithAuthority requiredDocumentsAccompany requiredFeesAccompany : Prop) : Prop :=
  filedWithAuthority ∧ requiredDocumentsAccompany ∧ requiredFeesAccompany

/-- Section 170. Complete receipt triggers publication. -/
def TitleThreeBulletinPublicationTriggered
    (applicationReceived requiredDocumentsAndFeesReceived : Prop) : Prop :=
  applicationReceived ∧ requiredDocumentsAndFeesReceived

/-- Section 171. Core reasons and market and consumer assessments. -/
def AuthorityReportCoreAssessmentSatisfied
    (reasonsForGrantOrDenial assessesConsumerInterest assessesImpactOnRelevantQuebecMarkets : Prop) : Prop :=
  reasonsForGrantOrDenial ∧ assessesConsumerInterest ∧ assessesImpactOnRelevantQuebecMarkets

/-- Section 172. Name compliance gates onward submission. -/
def ReportToMinisterSubmissionTriggered
    (proposedNameCompliant : Prop) : Prop :=
  proposedNameCompliant

/-- Section 173. Ministerial discretion when corporation applied. -/
def MinisterMaySubjectCorporationToTitleThree
    (applicationFiled considersAdvisable : Prop) : Prop :=
  applicationFiled ∧ considersAdvisable

/-- Section 174. Attestation recipients and required dates/times. -/
def MinisterDecisionAttestationSatisfied
    (sentToCorporation sentToAuthority decisionDateTimeIncluded differentAppliedDateTime applicableAppliedDateTimeIncluded : Prop) : Prop :=
  sentToCorporation ∧ sentToAuthority ∧ decisionDateTimeIncluded ∧ (differentAppliedDateTime → applicableAppliedDateTimeIncluded)

/-- Section 175. Continued Business Corporations Act application subject to carve-outs. -/
def BusinessCorporationsProvisionContinues
    (regulatedCorporation expresslyExcepted limitedOrExcludedByTitleThree : Prop) : Prop :=
  regulatedCorporation ∧ ¬ expresslyExcepted ∧ ¬ limitedOrExcludedByTitleThree

/-- Section 176. Organization includes necessary post-regulation actions to obtain authorization. -/
def ActionClassifiedAsOrganization
    (afterSubjectToTitleThree necessaryForAuthorityAuthorization : Prop) : Prop :=
  afterSubjectToTitleThree ∧ necessaryForAuthorityAuthorization

/-- Section 177. Required deposit with eligible institution for shares paid in cash during organization. -/
def OrganizationShareDepositSatisfied
    (cashPaidForSharesIssuedDuringOrganization bankReceiver authorizedDepositInstitutionReceiver : Prop) : Prop :=
  cashPaidForSharesIssuedDuringOrganization → bankReceiver ∨ authorizedDepositInstitutionReceiver

/-- Section 178. Conclusion on grant, refusal or expiry without grant. -/
def CorporationOrganizationConcludes
    (trustAuthorizationGranted applicableDepositAuthorizationGranted authorizationRefused periodExpiredWithoutAuthorization : Prop) : Prop :=
  trustAuthorizationGranted ∨ applicableDepositAuthorizationGranted ∨ authorizationRefused ∨ periodExpiredWithoutAuthorization

/-- Section 179. Trust authorization gives status regardless of separate deposit authorization. -/
def AuthorizedQuebecTrustCompanyClassified
    (regulatedCorporation trustActivityAuthorizationObtained : Prop) : Prop :=
  regulatedCorporation ∧ trustActivityAuthorizationObtained

end QuebecLaw.TrustCompanies.RevocationConfidentialityAndOrganization
