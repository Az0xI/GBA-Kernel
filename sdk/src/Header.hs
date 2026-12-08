module Header where

import System.IO
import qualified Data.ByteString as B
import Data.Word
import Data.Bits
import Data.Char (ord)
import Numeric (showHex)
import Data.Hex (hex)

import Utils

sumString :: String -> Word8
sumString [] = 0
sumString (x:xs) = negate (fromIntegral (ord x) - sumString xs);

initHeader :: Handle -> IO ()
initHeader hdl = initHeader' hdl 192
  where
    initHeader' :: Handle -> Int -> IO ()
    initHeader' _ 0 = return ()
    initHeader' _hdl i = do
      B.hPut hdl $ B.pack [0x0];
      initHeader' _hdl (i - 1);

algoCheckSum :: Handle -> IO Word8
algoCheckSum hdl = do
  hSeek hdl AbsoluteSeek 0x0a0;
  algo <- readBytes 29 hdl;
  return $ (sumString algo - 0x19) .&. 0x0FF

writeHeaderFilename :: Handle -> String -> IO ()
writeHeaderFilename hdl name = do
  hSeek hdl AbsoluteSeek 0x0a0;
  writeBytes name hdl;

writeHeader :: Handle -> String -> IO ()
writeHeader _ [] = return ()
writeHeader hdl "logo" = do
  hSeek hdl AbsoluteSeek 0x04;
  B.hPut hdl $ B.pack logoNintendo;
writeHeader hdl "fixedValue" = do
  hSeek hdl AbsoluteSeek 0x0b2;
  B.hPut hdl $ B.pack [0x96];
writeHeader hdl "checkSum" = do
  checkSum <- algoCheckSum hdl;
  hSeek hdl AbsoluteSeek 0x0bd;
  B.hPut hdl $ B.pack ([checkSum] ++ [0x0, 0x0]);

readHeader :: Handle -> String -> IO ()
readHeader hdl "title" = do
  hSeek hdl AbsoluteSeek 0x0a0;
  content <- readBytes 12 hdl;
  putStrLn $ "game title: " ++ content;
readHeader hdl "logo" = do
  hSeek hdl AbsoluteSeek 0x04;
  content <- readBytes 156 hdl;
  putStrLn $ "Logo: " ++ hex (toLittleEndian content);
readHeader hdl "checkSum" = do
  hSeek hdl AbsoluteSeek 0x0bd;
  content <- readBytes 1 hdl;
  algo <- algoCheckSum hdl;
  putStrLn $ "File check sum: " ++ hex (toLittleEndian content) ++ " (" ++ showHex algo ")";
readHeader hdl "fixedValue" = do
  hSeek hdl AbsoluteSeek 0x0b2;
  content <- readBytes 1 hdl;
  putStrLn $ "Fixed value: " ++ hex (toLittleEndian content) ++ " (Should be 96)";
readHeader _ _ = return ()
