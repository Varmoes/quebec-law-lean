namespace QuebecLaw.CitiesAndTowns.Provisions666To700

/-- C-19, s. 458.1. At least 50 businesses and strictly more than half of the zone. -/
def commercialDistrictFormationThreshold (placesInDistrict placesInZone : Nat) : Prop :=
  50 ≤ placesInDistrict ∧ placesInZone < 2 * placesInDistrict

/-- C-19, s. 458.2. Selected association powers. -/
def commercialAssociationSelectedPowers (promotesLocalEconomy providesJointServices operatesDistrictBusiness managesParking : Prop) : Prop :=
  promotesLocalEconomy ∨ providesJointServices ∨ operatesDistrictBusiness ∨ managesParking

/-- C-19, s. 458.3. Four statutory signature bands. -/
def minimumAssociationApplicationSignatures (districtBusinessRatepayers : Nat) : Nat :=
  if districtBusinessRatepayers < 100 then 10 else if districtBusinessRatepayers < 250 then 20 else if districtBusinessRatepayers < 500 then 30 else 40

/-- C-19, s. 458.4. 45-day deadline for council order. -/
def associationRegistrationNoticeOrderTimely (daysAfterApplicationReceipt : Nat) : Prop :=
  daysAfterApplicationReceipt ≤ 45

/-- C-19, s. 458.5. Selected mandatory notice information. -/
def associationRegistrationNoticeSelectedContents (objectStated rightToRequirePollStated thresholdAndDeemingStated scheduleStated : Prop) : Prop :=
  objectStated ∧ rightToRequirePollStated ∧ thresholdAndDeemingStated ∧ scheduleStated

/-- C-19, s. 458.6. Application, recipient list and statutory subdivision attached. -/
def associationRegistrationNoticeAttachmentsComply (applicationAndDocumentsAttached recipientsNamesAndAddressesAttached subdivisionTextAttached : Prop) : Prop :=
  applicationAndDocumentsAttached ∧ recipientsNamesAndAddressesAttached ∧ subdivisionTextAttached

/-- C-19, s. 458.7. Chapters IV and VI of Title II of E-2.2 apply subject to subdivision. -/
def adaptedElectionChaptersForAssociation : List Nat :=
  [4, 6]

/-- C-19, s. 458.8. Inside district or within two kilometres of perimeter, using whole-metre inputs. -/
def associationRegisterLocationEligible (insideDistrict : Prop) (metresFromPerimeter : Nat) : Prop :=
  insideDistrict ∨ metresFromPerimeter ≤ 2000

/-- C-19, s. 458.9. 15-day waiting period before opening register. -/
def associationRegisterOpeningTimely (daysFromSendingNotice : Nat) : Prop :=
  15 ≤ daysFromSendingNotice

/-- C-19, s. 458.10. Eligibility of non-recipient who proves district premises. -/
def ratepayerWithoutNoticeMaySign (isRatepayer provedDistrictPlaceOfBusiness : Prop) : Prop :=
  isRatepayer ∧ provedDistrictPlaceOfBusiness

/-- C-19, s. 458.11. One signature per place of business. -/
def maxRegisterSignaturesPerPlaceOfBusiness : Nat :=
  1

/-- C-19, s. 458.12. At least 15 days’ advance notice. -/
def associationPollNoticeTimely (daysBeforePoll : Nat) : Prop :=
  15 ≤ daysBeforePoll

/-- C-19, s. 458.13. Strict majority for discretionary authorizing resolution. -/
def associationPollThresholdMet (ratepayersInFavour ratepayersVoted : Nat) : Prop :=
  ratepayersVoted < 2 * ratepayersInFavour

/-- C-19, s. 458.14. Name, qualifying name and district boundaries. -/
def associationEstablishmentResolutionContentsComply (nameStated validName districtBoundariesStated : Prop) : Prop :=
  nameStated ∧ validName ∧ districtBoundariesStated

/-- C-19, s. 458.15. Municipal territory location gate. -/
def associationHeadOfficeLocationComplies (headOfficeInMunicipality : Prop) : Prop :=
  headOfficeInMunicipality

/-- C-19, s. 458.16. Three certified copies and qualifying name. -/
def associationResolutionFilingGate (threeCertifiedCopiesTransmitted nameComplies : Prop) : Prop :=
  threeCertifiedCopiesTransmitted ∧ nameComplies

/-- C-19, s. 458.17. Association becomes a legal person upon deposit. -/
def associationLegalPersonalityBegins (resolutionDeposited : Prop) : Prop :=
  resolutionDeposited

/-- C-19, s. 458.17.1. Dissolution petition deemed disapproved if poll threshold is unmet. -/
def associationDissolutionPetitionDeemedDisapproved (signaturesNeededForPoll signaturesReceived : Nat) : Prop :=
  signaturesReceived < signaturesNeededForPoll

/-- C-19, s. 458.17.2. Approval certificate and registrar filing. -/
def approvedDissolutionPetitionFilingComplies (clerkSentPetitionAndCertificate directorsFiledForDissolution : Prop) : Prop :=
  clerkSentPetitionAndCertificate ∧ directorsFiledForDissolution

/-- C-19, s. 458.18. Specified Part I cross-applied provisions. -/
def associationCompaniesActSelectedPartOneSections : List String :=
  ["103 except subsection 3", "113", "114", "123"]

/-- C-19, s. 458.19. Bylaw must be submitted to enterprise registrar. -/
def associationOrganizationBylawSubmissionRequired (bylawAdoptedUnderSection45819 : Prop) : Prop :=
  bylawAdoptedUnderSection45819

end QuebecLaw.CitiesAndTowns.Provisions666To700
