module Utils where

import System.IO
import qualified Data.ByteString as B
import Data.ByteString.UTF8 as B8


logoNintendo :: String
logoNintendo = "07F8D42172AC0A388BE425D6AF3CF087637CC065943A1188CB90007844033EBBFF34A2F9E2384E0103BE63A92580D66085C0FB97F130956F03FE52FFFD0EA740008438BF56AE040361C71D23769803FC27A39758619ACAA3734D849FFCA77213C08A5694C1094BCE94DFF485BFCEE38233E8C758EC3127F84A4A461020CE099319BE52A3217F81C0988B2411AD09E4840A82843D21A29A6951AEFF24"


helpHdrGen :: IO ()
helpHdrGen = putStrLn "Help for `hdr gen`."

toLittleEndian :: String -> String
toLittleEndian [] = []
toLittleEndian (x:xs) = toLittleEndian xs ++ [x]

writeBytes :: String -> Handle -> IO ()
writeBytes str hdl = do
  B.hPut hdl $ B8.fromString str

readBytes :: Int -> Handle -> IO String
readBytes 0 _ = return []
readBytes i hdl = do
  a <- hGetChar hdl;
  b <- readBytes (i - 1) hdl
  return (a : b)
