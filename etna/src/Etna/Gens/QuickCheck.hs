module Etna.Gens.QuickCheck where

import qualified Test.QuickCheck as QC

import Etna.Properties
  ( Wheel210Index(..)
  , FromInfArgs(..)
  )

-- Widen across the full Word domain. The bug is visible at many
-- indices throughout (every i mod 210 for which the buggy sparse
-- table disagrees with the running-max table — 11, 13, 17, 19, ...
-- and their period-210 translates), so any sufficiently random Word
-- has a high probability of hitting a buggy slot. We use QC's
-- default arbitrary to mirror upstream's `Word -> ...` properties.
gen_to_wheel210_monotonic :: QC.Gen Wheel210Index
gen_to_wheel210_monotonic = Wheel210Index <$> QC.arbitrary

-- The fromInfinite construction bug fires for any (n, k); use the
-- full Word domain for both. Upstream's Test.hs property for
-- fromInfinite is `\bs jx -> ...` with arbitrary Word jx, so this
-- matches the natural pattern.
gen_from_infinite_index_equals_head :: QC.Gen FromInfArgs
gen_from_infinite_index_equals_head = do
  n <- QC.arbitrary
  k <- QC.arbitrary
  pure (FromInfArgs n k)
