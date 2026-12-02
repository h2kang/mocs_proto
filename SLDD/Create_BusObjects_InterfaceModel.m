%[text] **0. 초기화**
%[text]  Workspace, Command Window, Figures
clear
clc
close all
%[text] **1. 참조할 Bus List의 경로, Bus object를 등록할 파일명과 경로 입력**
%[text]  AS Project의 파일명과 동일하게 입력할 것.
% Referenced dir
proj = currentProject;
rootPath = proj.RootFolder;
DD_dir = rootPath + "\DesignDocuments\";

% Set Output file dir & name
out_dir = rootPath + "\SLDD\";
slddFile = "subDB_Bus.sldd";
dictObj = Simulink.data.dictionary.open(slddFile);
designData = getSection(dictObj, 'Design Data');

%[text] 2\. Interface 용 Bus 생성
b = Simulink.Bus;
b.Description = 'AMS Indv SimulinkInput->Model signals';
b.Elements = [
    mkElem('EngGasTrip',                'boolean', 1, ' Received GE gas trip request ')
    mkElem('EngPilotTrip',              'boolean', 1, ' Received GE pilot trip request ')
    mkElem('EngShutdown',               'boolean', 1, ' Received GE shutdown request ')
    mkElem('EngMSSRun',                 'boolean', 1, ' Received GE MSS running status ')
    mkElem('EngGasMode',                'boolean', 1, ' Received GE gas mode status ')
    mkElem('EngDVT1On',                 'boolean', 1, ' Received GE DVT1 status ')
    mkElem('EngDVT2On',                 'boolean', 1, ' Received GE DVT2 status ')
    mkElem('EngDWReserved',             'boolean', 1, ' Reserved receive bit forwarded without masking ')
    mkElem('EngMOCSAllowed',            'boolean', 1, ' Received MOCS permission ')
    mkElem('EngSCRTier3Request',        'boolean', 1, ' Received SCR Tier3 request ')
    mkElem('EngLoadPercent',            'single', 1, ' Received signed engineering value in percent ')
    mkElem('EngSpeedRpm',               'single', 1, ' Received signed engineering value in rpm ')
    mkElem('EngRackPercent',            'single', 1, ' Received signed engineering value in percent ')
    mkElem('EngHeartbeat',              'uint16', 1, ' Nominal 0 to 32767 original received 16 bits preserved ')
    mkElem('EngGacGlobalDuration_deg',  'single', 1, ' GE GAC global duration in degrees nominal 0 to 180 ')
    ];
assignin('base', 'AmsIndv_typ', b);

b = Simulink.Bus;
b.Description = 'Common Alarm SimulinkInput->Model signals';
b.Elements = [
    mkElem('AlarmCHD_Active',         'Bus: AlarmCmmnHD', 1, '')
    mkElem('AlarmCHD_Reaction',       'uint16', 60, '')
    mkElem('AlarmCHD_MOCSLock',       'boolean', 60, '')
    mkElem('AlarmCUD_Enable',         'Bus: AlarmCmmnUD', 1, '')
    mkElem('AlarmCUD_Threshold',      'Bus: AlarmCmmnUD_single', 1, '')
    mkElem('AlarmCUD_Delay',          'Bus: AlarmCmmnUD_single', 1, '')
    mkElem('AlarmCUD_ResetButtonReq', 'Bus: AlarmCmmnUD', 1, '')
    mkElem('AlarmCUD_Reaction',       'uint16', 16, '')
    mkElem('AlarmCUD_MOCSLock',       'boolean', 16, '')
    ];
assignin('base', 'IFbus_AlarmCmmn', b);


b = Simulink.Bus;
b.Description = 'No.# Alarm SimulinkInput->Model signals';
b.Elements = [
    mkElem('AlarmIHD_Active',         'Bus: AlarmIndvHD', 1, '')
    mkElem('AlarmIHD_Reaction',       'uint16', 142, '')
    mkElem('AlarmIHD_MOCSLock',       'boolean', 142, '')
    mkElem('AlarmIUD_Enable',         'Bus: AlarmIndvUD', 1, '')
    mkElem('AlarmIUD_Threshold',      'Bus: AlarmIndvUD_single', 1, '')
    mkElem('AlarmIUD_Delay',          'Bus: AlarmIndvUD_single', 1, '')
    mkElem('AlarmIUD_ResetButtonReq', 'Bus: AlarmIndvUD', 1, '')
    mkElem('AlarmIUD_Reaction',       'uint16', 50, '')
    mkElem('AlarmIUD_MOCSLock',       'boolean', 50, '')
    ];
assignin('base', 'IFbus_AlarmIndv', b);

b = Simulink.Bus;
b.Description = 'Common IO SimulinkInput->Model signals';
b.Elements = [
    mkElem('CommDI',    'Bus: DICmmn', 1, '')
    mkElem('CommAI',    'Bus: AICmmn', 1, '')
    mkElem('CommDO',    'Bus: DOCmmn', 1, '')
    mkElem('CommAO',    'Bus: AOCmmn', 1, '')
    ];
assignin('base', 'SimInCommon', b);

b = Simulink.Bus;
b.Description = 'Common Interface SimulinkInput->Model signals';
b.Elements = [
    mkElem('IF_CmmnPara',   'Bus: ParaCmmn', 1, '')
    mkElem('IF_CmmnIO',     'Bus: SimInCommon', 1, '')
    mkElem('IF_CmmnAMS_Heartbeat',    'uint16', 1, '')
    mkElem('IF_CmmnAalrm',  'Bus: IFbus_AlarmCmmn', 1, '')
    mkElem('NoxDI_MOCSRemote',  'boolean', 8, '')
    ];
assignin('base', 'IFbus_Common', b);

b = Simulink.Bus;
b.Description = 'No.# IO SimulinkInput->Model signals';
b.Elements = [
    mkElem('IndvDI',    'Bus: DIIndv', 1, '')
    mkElem('IndvAI',    'Bus: AIIndv', 1, '')
    mkElem('IndvDO',    'Bus: DOIndv', 1, '')
    mkElem('IndvAO',    'Bus: AOIndv', 1, '')
    ];
assignin('base', 'SimInEngine', b);

b = Simulink.Bus;
b.Description = 'No.# Interface SimulinkInput->Model signals';
b.Elements = [
    mkElem('IF_IndvPara',   'Bus: ParaIndv', 1, '')
    mkElem('IF_IndvIO',     'Bus: SimInEngine', 1, '')
    mkElem('IF_IndvAMS',    'Bus: AmsIndv_typ', 1, '')
    mkElem('IF_IndvAalrm',  'Bus: IFbus_AlarmIndv', 1, '')
    ];
assignin('base', 'IFbus_Engine', b);

b = Simulink.Bus;
b.Description = 'No.# Interface SimulinkInput->Model signals';
b.Elements = [
    mkElem('ALInfoC_MOCSLock',  'boolean', 1, '')
    mkElem('ALInfoC_DEN',       'boolean', 1, '')
    mkElem('ALInfoC_MSD',       'boolean', 1, '')
    mkElem('ALInfoC_VSD',       'boolean', 1, '')
    ];
assignin('base', 'IFbus_CommonALInfo', b);

busNames = {
    'AmsIndv_typ'
    'IFbus_AlarmCmmn'
    'IFbus_AlarmIndv'
    'SimInCommon'
    'IFbus_Common'
    'SimInEngine'
    'IFbus_Common'
    'IFbus_Engine'
    'IFbus_CommonALInfo'
    };
%[text] 3\. sldd에 bus 등록
for k = 1:numel(busNames)
    busVal = evalin('base', busNames{k});
    %%\ 기존 Bus가 있는 경우 삭제
    if exist(designData, busNames{k})
        deleteEntry(designData, busNames{k});
    end

    %%\ SLDD에 저장
    addEntry(designData, busNames{k}, busVal);

end
%[text] x. subfunction
% --------------------------------------------------------------------------
% Local helper – build a single BusElement
% --------------------------------------------------------------------------
function e = mkElem(name, dtype, dims, desc)
e = Simulink.BusElement;
e.Name        = name;
e.DataType    = dtype;
e.Dimensions  = dims;
e.Description = desc;
% Scalar elements: DimensionsMode Fixed (default); no change needed for arrays
end

clear

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright","rightPanelPercent":22}
%---
