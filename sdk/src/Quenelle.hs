module Quenelle where

import System.IO -- IO ()
import Header (readHeader, initHeader, writeHeaderFilename, writeHeader)
import Utils (helpHdrGen)

dumpHeader :: String -> IO ()
dumpHeader path = do
  hdl <- openBinaryFile path ReadMode;
  readHeader hdl "title";
  readHeader hdl "logo";
  readHeader hdl "checkSum";
  readHeader hdl "fixedValue";
  hClose hdl;

genHeader :: String -> String -> String -> IO ()
genHeader input output filename = do
  hdlIn <- openBinaryFile input ReadMode;
  hdlOut <- openBinaryFile output ReadWriteMode;
  initHeader hdlOut;
  writeHeaderFilename hdlOut filename;
  writeHeader hdlOut "logo";
  writeHeader hdlOut "fixedValue";
  writeHeader hdlOut "checkSum";
  content <- hGetContents hdlIn;
  hPutStr hdlOut content;
  hClose hdlIn;
  hClose hdlOut;

parseWrite :: [String] -> IO ()
parseWrite [] = helpHdrGen
parseWrite ("--help":_) = helpHdrGen
parseWrite ("-b":x:"-o":y:"-n":z:[]) = genHeader x y z
parseWrite ("-b":x:"-o":y:_) = genHeader x y "filename"

parseHeader :: [String] -> IO ()
parseHeader [] = return ()
parseHeader ("dump":x:_) = dumpHeader x
parseHeader ("gen":xs) = parseWrite xs
parseHeader _ = print "Bad arguments."

parseArgs :: [String] -> IO ()
parseArgs ("hdr":xs) = parseHeader xs
parseArgs _ = print "Arguments do not exist."
