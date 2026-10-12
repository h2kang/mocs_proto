SHELL := cmd.exe
CYGWIN=nontsec
export PATH := C:\Windows\system32;C:\Windows;C:\Windows\System32\Wbem;C:\Windows\System32\WindowsPowerShell\v1.0\;C:\Program Files\NVIDIA Corporation\NVIDIA App\NvDLISR;C:\Program Files\dotnet\;C:\Program Files\MATLAB\R2025b\runtime\win64;C:\Program Files\MATLAB\R2025b\bin;C:\Program Files\MATLAB\R2022b\runtime\win64;C:\Program Files\MATLAB\R2022b\bin;C:\Users\h2kan\AppData\Local\Microsoft\WindowsApps;C:\Users\h2kan\AppData\Local\Programs\Microsoft VS Code\bin;C:\Program Files (x86)\Common Files\Hilscher GmbH\TLRDecode;C:\Users\h2kan\AppData\Local\Microsoft\WindowsApps;C:\Users\h2kan\AppData\Local\Programs\Microsoft VS Code\bin;C:\Program Files (x86)\Common Files\Hilscher GmbH\TLRDecode;C:\Program Files (x86)\BrAutomation\AS6\bin-en
export AS_BUILD_MODE := Build
export AS_VERSION := 6.7.0.187
export AS_WORKINGVERSION := 6.7
export AS_COMPANY_NAME :=  
export AS_USER_NAME := h2kan
export AS_PATH := C:/Program Files (x86)/BrAutomation/AS6
export AS_BIN_PATH := C:/Program Files (x86)/BrAutomation/AS6/bin-en
export AS_PROJECT_PATH := C:/Users/h2kan/Work/Git/mocs_proto/MOCS_AS/AS_MOCS_proto
export AS_PROJECT_NAME := AS_MOCS_proto
export AS_SYSTEM_PATH := C:/Program\ Files\ (x86)/BrAutomation/AS6/AS/System
export AS_VC_PATH := C:/Program\ Files\ (x86)/BrAutomation/AS6/AS/VC
export AS_TEMP_PATH := C:/Users/h2kan/Work/Git/mocs_proto/MOCS_AS/AS_MOCS_proto/Temp
export AS_CONFIGURATION := Config1
export AS_BINARIES_PATH := C:/Users/h2kan/Work/Git/mocs_proto/MOCS_AS/AS_MOCS_proto/Binaries
export AS_GNU_INST_PATH := C:/Program\ Files\ \(x86\)/BrAutomation/AS6/AS/GnuInst/V11.3.0
export AS_GNU_BIN_PATH := C:/Program\ Files\ \(x86\)/BrAutomation/AS6/AS/GnuInst/V11.3.0/6.3/bin
export AS_GNU_INST_PATH_SUB_MAKE := C:/Program Files (x86)/BrAutomation/AS6/AS/GnuInst/V11.3.0
export AS_GNU_BIN_PATH_SUB_MAKE := C:/Program Files (x86)/BrAutomation/AS6/AS/GnuInst/V11.3.0/6.3/bin
export AS_INSTALL_PATH := C:/Program\ Files\ \(x86\)/BrAutomation/AS6
export WIN32_AS_PATH := "C:\Program Files (x86)\BrAutomation\AS6"
export WIN32_AS_BIN_PATH := "C:\Program Files (x86)\BrAutomation\AS6\bin-en"
export WIN32_AS_PROJECT_PATH := "C:\Users\h2kan\Work\Git\mocs_proto\MOCS_AS\AS_MOCS_proto"
export WIN32_AS_SYSTEM_PATH := "C:\Program Files (x86)\BrAutomation\AS6\AS\System"
export WIN32_AS_VC_PATH := "C:\Program Files (x86)\BrAutomation\AS6\AS\VC"
export WIN32_AS_TEMP_PATH := "C:\Users\h2kan\Work\Git\mocs_proto\MOCS_AS\AS_MOCS_proto\Temp"
export WIN32_AS_BINARIES_PATH := "C:\Users\h2kan\Work\Git\mocs_proto\MOCS_AS\AS_MOCS_proto\Binaries"
export WIN32_AS_GNU_INST_PATH := "C:\Program Files (x86)\BrAutomation\AS6\AS\GnuInst\V11.3.0"
export WIN32_AS_GNU_BIN_PATH := "C:\Program Files (x86)\BrAutomation\AS6\AS\GnuInst\V11.3.0\bin"
export WIN32_AS_INSTALL_PATH := "C:\Program Files (x86)\BrAutomation\AS6"

.suffixes:

ProjectMakeFile:

	@'$(AS_BIN_PATH)/BR.AS.AnalyseProject.exe' '$(AS_PROJECT_PATH)/AS_MOCS_proto.apj' -t '$(AS_TEMP_PATH)' -c '$(AS_CONFIGURATION)' -o '$(AS_BINARIES_PATH)'   -sfas -buildMode 'Build'   

