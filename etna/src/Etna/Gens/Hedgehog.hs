module Etna.Gens.Hedgehog where

import           Hedgehog       (Gen)
import qualified Hedgehog.Gen   as Gen
import qualified Hedgehog.Range as Range

import Etna.Properties
  ( Wheel210Index(..)
  , FromInfArgs(..)
  )

-- Widen across the full Word domain (linearly biased towards small
-- values for shrinking efficacy, but spanning the entire range).
-- The wheel-210 bug fires at every period-210 buggy slot, so any
-- well-distributed Word will hit one quickly.
gen_to_wheel210_monotonic :: Gen Wheel210Index
gen_to_wheel210_monotonic = do
  i <- Gen.word (Range.linear 0 maxBound)
  pure (Wheel210Index i)

-- fromInfinite construction-time bug fires for any (n, k); span the
-- full Word range for both arguments.
gen_from_infinite_index_equals_head :: Gen FromInfArgs
gen_from_infinite_index_equals_head = do
  n <- Gen.word (Range.linear 0 maxBound)
  k <- Gen.word (Range.linear 0 maxBound)
  pure (FromInfArgs n k)
