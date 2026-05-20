{-# LANGUAGE FlexibleInstances #-}
{-# LANGUAGE MultiParamTypeClasses #-}

module Etna.Gens.SmallCheck where

import qualified Test.SmallCheck.Series as SC

import Etna.Properties
  ( Wheel210Index(..)
  , FromInfArgs(..)
  )

-- Enumerate Wheel210 indices densely, scaling with the depth budget
-- and not artificially capping inside the period. SmallCheck's depth
-- already controls how far we go; capping at 209 silently dropped
-- buggy slots beyond the period (212, 222, ...), which though
-- equivalent under (mod 210) are different witnesses for the runner.
series_to_wheel210_monotonic :: Monad m => SC.Series m Wheel210Index
series_to_wheel210_monotonic = do
  i <- SC.generate (\d -> map fromIntegral [0 .. (max 0 d :: Int)])
  pure (Wheel210Index i)

-- The fromInfinite construction bug fires for any (n, k); enumerate
-- the full depth budget on both axes rather than capping at 5.
series_from_infinite_index_equals_head :: Monad m => SC.Series m FromInfArgs
series_from_infinite_index_equals_head = do
  n <- SC.generate (\d -> map fromIntegral [0 .. (max 0 d :: Int)])
  k <- SC.generate (\d -> map fromIntegral [0 .. (max 0 d :: Int)])
  pure (FromInfArgs n k)
