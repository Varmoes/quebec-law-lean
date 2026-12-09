import QuebecLaw.Property.LostThingsAndOwnership

namespace QuebecLaw.Property

def localAuctionNotice (days : Nat) : Article942AuctionNotice := ⟨true, true, days⟩

example : article941PrescriptionDeclarationSatisfied true .other = false := rfl
example : article941OptionsAfterDeclaration true =
    [.keep, .disposeAsDetainer, .handToDeclarationRecipientForDetention] := rfl
example : article942AuctionAvailable true (localAuctionNotice 9) = false := rfl
example : article942AuctionAvailable true (localAuctionNotice 10) = true := rfl
example : article942MayDisposeImmediately true = true := rfl
example : article942AfterAuctionWithoutBidder true (.destroy false) = false := rfl
example : article943AuctionAvailable true (.competingClaimants true true) (localAuctionNotice 10) =
    false := rfl
example : article943AuctionAvailable true (.courtDepositNoticeImpossible true) (localAuctionNotice 10) =
    true := rfl
example : article944EntrustedThingForgotten true false = false := rfl
example : article944HolderMayDispose true false = false := rfl
example : article945DispositionPermitted true .privateSale = true := rfl
example : article945DispositionPermitted true (.charitableGift false) = false := rfl
example : article946OwnerMayRevendicate true false true true = false := rfl
example : article946HolderMayRetainUntilPayment false = true := rfl
example : article946NetSaleProceeds 100 10 5 20 = 65 := rfl
example : article946PostAlienationRecovery true false true 65 = some 65 := rfl
example : article947MayExercise .dispose true false = false := rfl
example : article947OwnershipConfigurations = [.modality, .dismemberment] := rfl
example : article948OwnerHasAccessionRight true (.naturalUnion false) = false := rfl
example : article949OwnerTakesFruitsAndRevenuesAndBearsOwnProductionCosts true = true := rfl
example : article950LossRiskOnOwner true = true := rfl
example : article951SoilOwnershipExtends .belowSurface true = true := rfl
example : article951OwnerMayConstructWorkOrPlant .aboveSurface true false = false := rfl
example : article952CompelledTransferPermitted true true true false = false := rfl
example : article953OwnerMayRevendicate true false false = false := rfl
example : article953OwnerMayObject true true false true = true := rfl
example : article954ImmovableAccessionKind false = .natural := rfl
example : article955Presumptions true = [.madeByOwner, .atOwnersExpense, .belongsToOwner] := rfl

end QuebecLaw.Property
