;--------------------------------------------------------------------------------------------
;  Copyright (c) Ji-Feng Tsai. All rights reserved.
;  Code released under the MIT license.
;--------------------------------------------------------------------------------------------

EnableExplicit

IncludeFile "../Core/Nng.pbi"

Global lpszCurrentDir.s = GetCurrentDirectory()

; NNG version (x64)
CompilerIf #PB_Compiler_Processor = #PB_Processor_x64
  Global lpszLibNngDir.s = "/usr/lib/x86_64-linux-gnu"
  Global lpszLibNngDll.s = lpszLibNngDir + "/libnng.so"
  
  SetCurrentDirectory(lpszCurrentDir)
CompilerElse
  CompilerError "Only x64 libnng.so is bundled."
CompilerEndIf

Global hLibrary.i = NngDllOpen(lpszLibNngDll)

If hLibrary And NngInit(hLibrary) = #NNG_OK
  OpenConsole()
  
  PrintN("NNG loaded OK.")
  PrintN("NNG_OK = " + Str(#NNG_OK))
  PrintN("Sample strerror(NNG_ETIMEDOUT): " + NngStrerror(hLibrary, #NNG_ETIMEDOUT))
  
  Input()
  CloseConsole()
  
  NngFini(hLibrary)
  NngDllClose(hLibrary)
EndIf
; IDE Options = PureBasic 6.12 LTS (Windows - x64)
; CursorPosition = 1
; Folding = -
; EnableXP
; Executable = ..\Nng.exe
; CurrentDirectory = ../
; IncludeVersionInfo
; VersionField2 = Inwazy Technology
; VersionField3 = PureBasicNNG
; VersionField9 = Ji-Feng Tsai
; VersionField13 = jiowcl@gmail.com
