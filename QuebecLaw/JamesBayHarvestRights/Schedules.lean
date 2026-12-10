namespace QuebecLaw.JamesBayHarvestRights.Schedules

inductive ArchiveLanguage where
  | french | english
  deriving DecidableEq, Repr

inductive ReservedMammal where
  | weasel | lynx | fisher | beaver | woodchuck | wolverine | marten
  | porcupine | ermine | skunk | muskRat | wolf | blackBear | fox | otter | polarBear | mink
  | phoqueDEauDouce | harbourSeal
  deriving DecidableEq, Repr

inductive ReservedFish where
  | suckers | mooneye | nonAnadromousWhitefish | goldeye | sturgeon | burbot
  deriving DecidableEq, Repr

/-- Schedule 2 predicates reproduce listed classes. Seal labels are edition-specific. -/
def schedule2Mammals (language : ArchiveLanguage) : List ReservedMammal :=
  let sealLabel := match language with
    | .french => ReservedMammal.phoqueDEauDouce
    | .english => ReservedMammal.harbourSeal
  [.weasel, .lynx, .fisher, .beaver, .woodchuck, sealLabel, .wolverine, .marten, .porcupine,
    .ermine, .skunk, .muskRat, .wolf, .blackBear, .fox, .otter, .polarBear, .mink]

def schedule2Fish : List ReservedFish :=
  [.suckers, .mooneye, .nonAnadromousWhitefish, .goldeye, .sturgeon, .burbot]

inductive Schedule7StartingShore where
  | southernShoreOfManereuilleLake | leftShoreOfManereuilleLake
  deriving DecidableEq, Repr

/-- Both editions join the stated lake shore to the left bank of the rivière à la Baleine. -/
def schedule7StartingShore : ArchiveLanguage → Schedule7StartingShore
  | .french => .southernShoreOfManereuilleLake
  | .english => .leftShoreOfManereuilleLake

inductive ListedCommercialWildlife where
  | caribou | willowPtarmigan | rockPtarmigan | arcticHare | snowshoeHare | spruceGrouse | muskOx
  deriving DecidableEq, Repr

/-- Schedule 8 species classification. Rights and permits are governed by separate sections. -/
def schedule8Species : List ListedCommercialWildlife :=
  [.caribou, .willowPtarmigan, .rockPtarmigan, .arcticHare, .snowshoeHare, .spruceGrouse]

/-- Schedule 9 species classification for captivity or raising. -/
def schedule9Species : List ListedCommercialWildlife :=
  schedule8Species ++ [.muskOx]

/-- Schedule 10 identifies the version of S.Q. 1978, c. 92 by this date. -/
def repealedChapterVersionDate : Nat := 19790601

/-- Repeal is triggered by coming into force of chapter D-13.1 of the Revised Statutes. -/
def repealTriggered (revisedChapterD13_1InForce : Prop) : Prop :=
  revisedChapterD13_1InForce

end QuebecLaw.JamesBayHarvestRights.Schedules
