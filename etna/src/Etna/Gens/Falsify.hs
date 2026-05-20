module Etna.Gens.Falsify where

import qualified Test.Falsify.Generator as F
import qualified Test.Falsify.Range     as FR

import Etna.Properties
  ( Wheel210Index(..)
  , FromInfArgs(..)
  )

-- Widen across the full Word domain. The wheel-210 bug recurs every
-- 210 indices, so spanning maxBound still hits buggy slots densely.
gen_to_wheel210_monotonic :: F.Gen Wheel210Index
gen_to_wheel210_monotonic = do
  i <- F.inRange (FR.between (0 :: Word, maxBound))
  pure (Wheel210Index i)

-- fromInfinite construction-time bug is value- and index-agnostic;
-- give Falsify the full Word domain on both axes.
gen_from_infinite_index_equals_head :: F.Gen FromInfArgs
gen_from_infinite_index_equals_head = do
  n <- F.inRange (FR.between (0 :: Word, maxBound))
  k <- F.inRange (FR.between (0 :: Word, maxBound))
  pure (FromInfArgs n k)
