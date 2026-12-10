namespace QuebecLaw.HighwaySafety.RoadUseAndRegistration

/-- Section 39. Société request and statutory grounds for returning a certificate or plate. -/
def certificateAndPlateReturn
    (societeRequestsReturn coveredTransferDecisionOrPlateStatus : Prop) : Prop :=
  societeRequestsReturn ∧ coveredTransferDecisionOrPlateStatus

/-- Section 39.1. Prohibition on returning vehicle to operation. -/
def returnToRoadProhibition
    (specifiedDecisionInForce societeActsUnder189 : Prop) : Prop :=
  specifiedDecisionInForce ∨ societeActsUnder189

/-- Section 40. Registration duties on private vehicle transfer. -/
def privateTransferRegistration
    (neitherPartyIsDealer longLeaseException bothDeclareTransfer : Prop)
    (buyerRequestsNewRegistration : Prop) : Prop :=
  neitherPartyIsDealer ∧ ¬ longLeaseException → bothDeclareTransfer ∧ buyerRequestsNewRegistration

/-- Section 42. Certificate and plate duties when transferor does not acquire new vehicle. -/
def dealerTransferWithoutReplacement
    (transferredToDealer acquiresReplacement longLeaseException : Prop)
    (endorsedCertificateGivenToDealer plateReturnedToSociete : Prop) : Prop :=
  transferredToDealer ∧ ¬ acquiresReplacement ∧ ¬ longLeaseException → endorsedCertificateGivenToDealer ∧ plateReturnedToSociete

/-- Section 43. Duties when transferor acquires new vehicle. -/
def dealerTransferWithReplacement
    (transferredToDealer acquiresReplacement longLeaseException : Prop)
    (keepsPlate endorsedCertificateGivenToDealer requestsReplacementCertificate : Prop) : Prop :=
  transferredToDealer ∧ acquiresReplacement ∧ ¬ longLeaseException → keepsPlate ∧ endorsedCertificateGivenToDealer ∧ requestsReplacementCertificate

/-- Section 44. Lease of at least a year excludes sections 40–43. -/
def longLeaseTransferException
    (leaseMonths : Nat) : Prop :=
  12 ≤ leaseMonths

/-- Section 45. Certificate and plate return at end of qualifying lease. -/
def lesseeReturnDuty
    (leaseMonths : Nat)
    (leaseEnds returnedCertificateAndPlateToSociete : Prop) : Prop :=
  12 ≤ leaseMonths ∧ leaseEnds → returnedCertificateAndPlateToSociete

/-- Section 46. Registration obligations after listed transfers or succession. -/
def specialTransferRegistration
    (coveredSuccessionOrTransfer section17Controls returnedCertificate : Prop)
    (requestedNewRegistration : Prop) : Prop :=
  coveredSuccessionOrTransfer ∧ ¬ section17Controls → returnedCertificate ∧ requestedNewRegistration

/-- Section 48. Owner breaches of listed provisions and fine range. -/
def ownerRegistrationBreachFine
    (fineDollars : Nat)
    (ownerContravened29Or30Or31 : Prop) : Prop :=
  ownerContravened29Or30Or31 ∧ 30 ≤ fineDollars ∧ fineDollars ≤ 60

/-- Section 49. Listed plate requirement offences and fine range. -/
def plateRequirementBreachFine
    (fineDollars : Nat)
    (breached32Or33SecondParagraphOr35Or37 : Prop) : Prop :=
  breached32Or33SecondParagraphOr35Or37 ∧ 30 ≤ fineDollars ∧ fineDollars ≤ 60

/-- Section 50. Driving with plate too damaged to identify vehicle. -/
def unidentifiableDamagedPlateFine
    (fineDollars : Nat)
    (droveWithPlateTooDamagedToIdentifyVehicle : Prop) : Prop :=
  droveWithPlateTooDamagedToIdentifyVehicle ∧ 30 ≤ fineDollars ∧ fineDollars ≤ 60

/-- Section 51. Fine for section 27 first paragraph, 11.1, 28 or sections 40–46. -/
def transferOrRegistrationBreachFine
    (fineDollars : Nat)
    (contravenedListedProvision : Prop) : Prop :=
  contravenedListedProvision ∧ 60 ≤ fineDollars ∧ fineDollars ≤ 100

/-- Section 53. Fine for the first paragraph of section 36. -/
def section36FirstParagraphBreachFine
    (fineDollars : Nat)
    (contravened36FirstParagraph : Prop) : Prop :=
  contravened36FirstParagraph ∧ 100 ≤ fineDollars ∧ fineDollars ≤ 200

/-- Section 54. Mismatch between vehicle, use or plate and the registration. -/
def wrongClassUseOrPlateFine
    (fineDollars : Nat)
    (drivesOrOwnerAllowsOperation wrongPlateClass actualUseDiffersFromRegistration : Prop)
    (plateIssuedForOtherVehicle : Prop) : Prop :=
  drivesOrOwnerAllowsOperation ∧ (wrongPlateClass ∨ actualUseDiffersFromRegistration ∨ plateIssuedForOtherVehicle) ∧ 200 ≤ fineDollars ∧ fineDollars ≤ 300

/-- Section 54.1. Owner offence for unactivated plate. -/
def notActivatedPlateFine
    (fineDollars : Nat)
    (ownerDrivesOrAllowsOperation plateNotActivatedUnder32Point2 : Prop) : Prop :=
  ownerDrivesOrAllowsOperation ∧ plateNotActivatedUnder32Point2 ∧ 100 ≤ fineDollars ∧ fineDollars ≤ 200

/-- Section 54.2. Owner offence for invalid personalized plate. -/
def invalidPersonalizedPlateFine
    (fineDollars : Nat)
    (ownerDrivesOrAllowsOperation personalizedPlateInvalid : Prop) : Prop :=
  ownerDrivesOrAllowsOperation ∧ personalizedPlateInvalid ∧ 200 ≤ fineDollars ∧ fineDollars ≤ 300

/-- Section 55. Owner liability for sections 7 or 8. -/
def section7Or8OwnerFine
    (fineDollars : Nat)
    (ownerContravened7Or8 : Prop) : Prop :=
  ownerContravened7Or8 ∧ 200 ≤ fineDollars ∧ fineDollars ≤ 300

/-- Section 56. Driving with a plate or sticker within section 34. -/
def drivingWithSection34PlateFine
    (fineDollars : Nat)
    (drivingWithPlateOrStickerDescribedIn34 : Prop) : Prop :=
  drivingWithPlateOrStickerDescribedIn34 ∧ 200 ≤ fineDollars ∧ fineDollars ≤ 300

/-- Section 57. Listed plate and sticker offences. -/
def incorrectPlateAttachmentFine
    (fineDollars : Nat)
    (contravened34 attachesOtherVehiclePlate affixesOtherVehicleSticker : Prop) : Prop :=
  (contravened34 ∨ attachesOtherVehiclePlate ∨ affixesOtherVehicleSticker) ∧ 200 ≤ fineDollars ∧ fineDollars ≤ 300

/-- Section 58. Owner liability for sections 6 or 39. -/
def section6Or39OwnerFine
    (fineDollars : Nat)
    (ownerContravened6Or39 : Prop) : Prop :=
  ownerContravened6Or39 ∧ 300 ≤ fineDollars ∧ fineDollars ≤ 600

/-- Section 59. General section 59 fine range. -/
def ordinaryRegistrationFine
    (fineDollars : Nat)
    (ordinarySection59Case : Prop) : Prop :=
  ordinarySection59Case ∧ 300 ≤ fineDollars ∧ fineDollars ≤ 600

/-- Section 59. Special fine range for a heavy-vehicle owner who knowingly
gives false or misleading information in a registration or section 28 change. -/
def heavyVehicleFalseInformationFine (fineDollars : Nat)
    (heavyVehicleOwner knowinglyGaveFalseOrMisleadingRegistrationOrChangeInformation : Prop) : Prop :=
  heavyVehicleOwner ∧ knowinglyGaveFalseOrMisleadingRegistrationOrChangeInformation ∧
    500 ≤ fineDollars ∧ fineDollars ≤ 1500

/-- Section 59. Special fine range for an owner who violates section 39.1
while a section 202.0.1 decision is in force. -/
def section202Point0Point1OperationFine (fineDollars : Nat) (repeatOffence : Bool)
    (ownerViolated39Point1 decisionUnder202Point0Point1InForce : Prop) : Prop :=
  ownerViolated39Point1 ∧ decisionUnder202Point0Point1InForce ∧
    if repeatOffence then 3000 ≤ fineDollars ∧ fineDollars ≤ 6000
    else 1500 ≤ fineDollars ∧ fineDollars ≤ 3000

/-- Section 60. Manufacturing offence and fine range. -/
def manufacturingSection34PlateFine
    (fineDollars : Nat)
    (madePlateOrStickerDescribedIn34 : Prop) : Prop :=
  madePlateOrStickerDescribedIn34 ∧ 600 ≤ fineDollars ∧ fineDollars ≤ 2000

/-- Section 60.1. Statutory purpose for licence requirements. -/
def licenceSafetyPurpose
    (proficiencyAndCareNecessaryForPublicSafety : Prop) : Prop :=
  proficiencyAndCareNecessaryForPublicSafety

/-- Section 60.2. Territorial scope of driver licensing title. -/
def driverLicensingTerritory
    (publicHighway ministryAdministeredOrMaintainedHighway privateRoadOpenToPublicVehicularTraffic : Prop)
    (shoppingCentreOrOtherPublicTrafficArea : Prop) : Prop :=
  publicHighway ∨ ministryAdministeredOrMaintainedHighway ∨ privateRoadOpenToPublicVehicularTraffic ∨ shoppingCentreOrOtherPublicTrafficArea

end QuebecLaw.HighwaySafety.RoadUseAndRegistration
