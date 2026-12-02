%% CreateSimulinkBusObjects.m
% Generates Simulink Bus Objects from Simulink.typ (B&R IEC 61131-3 type definitions)
% Type mapping: BOOL->boolean  REAL->single  UINT->uint16  UDINT->uint32
% MATLAB R2025b / Simulink
%
% Usage:
%   CreateSimulinkBusObjects          % assigns to base workspace
%   CreateSimulinkBusObjects('dd')    % also saves to SimulinkBus.sldd

function fnc_LoadBusList_AS(designData)

% ------------------------------------------------------------------ %
%  1. SimulinkInputCommon_typ                                         %
% ------------------------------------------------------------------ %
b = Simulink.Bus;
b.Description = 'Common PLC->Simulink signals (I/O module shared fields)';
b.Elements = [
    mkElem('DigitalInput',            'boolean', 16, 'Processed DI after source selection')
    mkElem('DigitalInputValid',       'boolean', 16, 'Selected DI availability independent of its TRUE or FALSE value')
    mkElem('AnalogInput',             'single',   8, 'Processed AI in Recipe defined engineering units')
    mkElem('AnalogInputValid',        'boolean',  8, 'Selected engineering value availability')
    mkElem('AnalogInputCurrent',      'single',   8, 'Electrical current in mA from the AI FB')
    mkElem('AnalogInputCurrentValid', 'boolean',  8, 'Selected current availability including valid low current measurements')
    mkElem('ModuleFault',             'boolean',  1, 'Effective fault after debug or simulation health override')
    mkElem('Installed',               'boolean',  1, 'Installation state independent of physical module presence')
    mkElem('ParameterReady',          'boolean',  1, 'Accepted parameters available for this unit')
    mkElem('ProcessedDigitalOutput',  'boolean', 16, 'Framework result not physical terminal readback')
    mkElem('ProcessedAnalogOutput',   'single',   4, 'Engineering output before raw INT quantization not terminal readback')
    ];
assignin('base', 'SimInCommon_typ', b);

% ------------------------------------------------------------------ %
%  2. SimulinkOutputCommon_typ                                        %
% ------------------------------------------------------------------ %
b = Simulink.Bus;
b.Description = 'Common Simulink->PLC signals';
b.Elements = [
    mkElem('DigitalOutput',          'boolean', 16, 'Normal output command from the model')
    mkElem('AnalogOutput',           'single',   4, 'Normal output command in Recipe defined engineering units')
    mkElem('SimulationDigitalInput', 'boolean', 16, 'Simulated DI source consumed when simulation is selected')
    mkElem('SimulationAnalogInput',  'single',   8, 'Simulated AI source in engineering units')
    mkElem('Monitoring',             'single',  50, 'Model produced monitoring values')
    mkElem('Status',                 'uint16',  10, 'Model produced UINT status values')
    mkElem('Flag',                   'boolean', 16, 'Model produced Boolean flags')
    ];
assignin('base', 'SimOutCommon_typ', b);

% ------------------------------------------------------------------ %
%  3. SimulinkInputEngine_typ                                         %
% ------------------------------------------------------------------ %
b = Simulink.Bus;
b.Description = 'Per-engine PLC->Simulink signals (24 AI channels)';
b.Elements = [
    mkElem('StopRequired',            'boolean',  1, 'Application stop request this field does not execute a stop')
    mkElem('DigitalInput',            'boolean', 16, 'Processed DI after source selection')
    mkElem('DigitalInputValid',       'boolean', 16, 'Selected DI availability independent of its TRUE or FALSE value')
    mkElem('AnalogInput',             'single',  24, 'Processed AI in Recipe defined engineering units')
    mkElem('AnalogInputValid',        'boolean', 24, 'Selected engineering value availability')
    mkElem('AnalogInputCurrent',      'single',  24, 'Electrical current in mA from the AI FB')
    mkElem('AnalogInputCurrentValid', 'boolean', 24, 'Selected current availability including valid low current measurements')
    mkElem('ModuleFault',             'boolean',  1, 'Effective fault after debug or simulation health override')
    mkElem('Installed',               'boolean',  1, 'Installation state independent of physical module presence')
    mkElem('ParameterReady',          'boolean',  1, 'Accepted parameters available for this unit')
    mkElem('ProcessedDigitalOutput',  'boolean', 16, 'Framework result not physical terminal readback')
    mkElem('ProcessedAnalogOutput',   'single',   4, 'Engineering output before raw INT quantization not terminal readback')
    ];
assignin('base', 'SimInEngine_typ', b);

% ------------------------------------------------------------------ %
%  4. SimulinkOutputEngine_typ                                        %
% ------------------------------------------------------------------ %
b = Simulink.Bus;
b.Description = 'Per-engine Simulink->PLC signals';
b.Elements = [
    mkElem('DigitalOutput',          'boolean', 16, 'Normal output command from the model')
    mkElem('AnalogOutput',           'single',   4, 'Normal output command in Recipe defined engineering units')
    mkElem('SimulationDigitalInput', 'boolean', 16, 'Simulated DI source consumed when simulation is selected')
    mkElem('SimulationAnalogInput',  'single',  24, 'Simulated AI source in engineering units')
    mkElem('Monitoring',             'single', 100, 'Model produced monitoring values')
    mkElem('Status',                 'uint16',  30, 'Model produced UINT status values')
    mkElem('Flag',                   'boolean', 48, 'Model produced Boolean flags')
    ];
assignin('base', 'SimOutEngine_typ', b);

% ------------------------------------------------------------------ %
%  5. SimulinkInputCems_typ                                           %
% ------------------------------------------------------------------ %
b = Simulink.Bus;
b.Description = 'CEMS analyzer PLC->Simulink signals';
b.Elements = [
    mkElem('Ch4Line1Measured',                'single',  1, 'Address list No 1')
    mkElem('Ch4Line2Measured',                'single',  1, 'Address list No 2')
    mkElem('So2Line2Measured',                'single',  1, 'Address list No 3')
    mkElem('CoLine2Measured',                 'single',  1, 'Address list No 4')
    mkElem('Ch4Line1Affected',                'single',  1, 'Address list No 5')
    mkElem('Ch4Line2Affected',                'single',  1, 'Address list No 6')
    mkElem('So2Line2Affected',                'single',  1, 'Address list No 7')
    mkElem('CoLine2Affected',                 'single',  1, 'Address list No 8')
    mkElem('AnalyzerCommonAlarm',             'boolean', 1, 'Address list No 9')
    mkElem('MaintenanceMode',                 'boolean', 1, 'Address list No 10')
    mkElem('MaintenanceRequest',              'boolean', 1, 'Address list No 11')
    mkElem('SystemCommonAlarm',               'boolean', 1, 'Address list No 16')
    mkElem('CabinetTemperatureAlarm',         'boolean', 1, 'Address list No 17')
    mkElem('CoolerTemperatureAlarm',          'boolean', 1, 'Address list No 19')
    mkElem('InCalibration',                   'boolean', 1, 'Address list No 20')
    mkElem('Line1MeasurementValid',           'boolean', 1, 'Address list No 21')
    mkElem('Line1InOperation',                'boolean', 1, 'Address list No 22')
    mkElem('Line1ProbePurging',               'boolean', 1, 'Address list No 23')
    mkElem('Line1CommonAlarm',                'boolean', 1, 'Address list No 24')
    mkElem('Line1SampleGasTemperatureAlarm',  'boolean', 1, 'Address list No 25')
    mkElem('Line1ProbeHeaterAlarm',           'boolean', 1, 'Address list No 26')
    mkElem('Line1SampleFlowAlarm',            'boolean', 1, 'Address list No 27')
    mkElem('Line1CoolerTemperatureAlarm',     'boolean', 1, 'Address list No 28')
    mkElem('Line1MoistureAlarm',              'boolean', 1, 'Address list No 29')
    mkElem('Line2MeasurementValid',           'boolean', 1, 'Address list No 30')
    mkElem('Line2InOperation',                'boolean', 1, 'Address list No 31')
    mkElem('Line2ProbePurging',               'boolean', 1, 'Address list No 32')
    mkElem('Line2CommonAlarm',                'boolean', 1, 'Address list No 33')
    mkElem('Line2SampleGasTemperatureAlarm',  'boolean', 1, 'Address list No 34')
    mkElem('Line2ProbeHeaterAlarm',           'boolean', 1, 'Address list No 35')
    mkElem('Line2SampleFlowAlarm',            'boolean', 1, 'Address list No 36')
    mkElem('Line2CoolerTemperatureAlarm',     'boolean', 1, 'Address list No 37')
    mkElem('Line2MoistureAlarm',              'boolean', 1, 'Address list No 38')
    mkElem('Line1Usable',                     'boolean', 1, 'PLC line 1 usable summary')
    mkElem('Line2Usable',                     'boolean', 1, 'PLC line 2 usable summary')
    ];
assignin('base', 'SimInCems_typ', b);

% ------------------------------------------------------------------ %
%  6. SimulinkOutputCems_typ                                          %
% ------------------------------------------------------------------ %
b = Simulink.Bus;
b.Description = 'CEMS analyzer Simulink->PLC signals (two held command bits)';
b.Elements = [
    mkElem('Line1Online', 'boolean', 1, 'Address list No 12  FALSE=offline  TRUE=online')
    mkElem('Line2Gas',    'boolean', 1, 'Address list No 13  FALSE=Diesel  TRUE=Gas')
    ];
assignin('base', 'SimOutCems_typ', b);

% ------------------------------------------------------------------ %
%  7. SimulinkInputAms_typ                                            %
% ------------------------------------------------------------------ %
b = Simulink.Bus;
b.Description = 'AMS Simulink->PLC signals';
b.Elements = [
    mkElem('DriverReady',               'boolean', 1, ' Local slave open and healthy does not prove master writes or freshness ')
    mkElem('DriverStatus',              'uint16', 1, ' Native slave status or last driver error ')
    mkElem('BankSequence',              'uint32', 1, ' Local publication counter not a master write count or cross task synchronization ')
    mkElem('Heartbeat',                 'uint16', 1, ' AMS heartbeat original received 16 bits model owns freshness evaluation ')
    mkElem('EngGasTrip',                'boolean', 8, ' Received GE gas trip request ')
    mkElem('EngPilotTrip',              'boolean', 8, ' Received GE pilot trip request ')
    mkElem('EngShutdown',               'boolean', 8, ' Received GE shutdown request ')
    mkElem('EngMSSRun',                 'boolean', 8, ' Received GE MSS running status ')
    mkElem('EngGasMode',                'boolean', 8, ' Received GE gas mode status ')
    mkElem('EngDVT1On',                 'boolean', 8, ' Received GE DVT1 status ')
    mkElem('EngDVT2On',                 'boolean', 8, ' Received GE DVT2 status ')
    mkElem('EngDWReserved',             'boolean', 8, ' Reserved receive bit forwarded without masking ')
    mkElem('EngMOCSAllowed',            'boolean', 8, ' Received MOCS permission ')
    mkElem('EngSCRTier3Request',        'boolean', 8, ' Received SCR Tier3 request ')
    mkElem('EngLoadPercent',            'single', 8, ' Received signed engineering value in percent ')
    mkElem('EngSpeedRpm',               'single', 8, ' Received signed engineering value in rpm ')
    mkElem('EngRackPercent',            'single', 8, ' Received signed engineering value in percent ')
    mkElem('EngHeartbeat',              'uint16', 8, ' Nominal 0 to 32767 original received 16 bits preserved ')
    mkElem('EngGacGlobalDuration_deg',  'single', 8, ' GE GAC global duration in degrees nominal 0 to 180 ')
    ];
assignin('base', 'SimInAms_typ', b);

% ------------------------------------------------------------------ %
%  8. SimulinkInputAlarm_typ                                          %
% ------------------------------------------------------------------ %
b = Simulink.Bus;
b.Description = 'Alarm PLC->Simulink signals';
b.Elements = [
    mkElem('CmnHDActive', 'boolean', 60, ' Active code output including retained alarms ')
    mkElem('CmnHDEnabled', 'boolean', 60, ' Configured point enable combined with task enable and unit installed ')
    mkElem('CmnHDEvalValid', 'boolean', 60, ' Occurrence evaluation validity independent of retained active output ')
    mkElem('CmnHDReaction', 'uint16', 60, ' Configured reaction metadata qualify with the corresponding active bit ')
    mkElem('CmnHDLock', 'boolean', 60, ' Configured MOCS lock metadata qualify with the corresponding active bit ')
    mkElem('CmnHDSystemUnit', 'uint16', 60, ' Configured system unit identifier for model routing ')
    mkElem('EngHDActive', 'boolean', 1136, ' Active code output including retained alarms ')
    mkElem('EngHDEnabled', 'boolean', 1136, ' Configured point enable combined with task enable and unit installed ')
    mkElem('EngHDEvalValid', 'boolean', 1136, ' Occurrence evaluation validity independent of retained active output ')
    mkElem('EngHDReaction', 'uint16', 1136, ' Configured reaction metadata qualify with the corresponding active bit ')
    mkElem('EngHDLock', 'boolean', 1136, ' Configured MOCS lock metadata qualify with the corresponding active bit ')
    mkElem('EngHDSystemUnit', 'uint16', 1136, ' Configured system unit identifier for model routing ')
    mkElem('CmnReady', 'boolean', 1, ' PLC owned use permission always TRUE because Common is included not execution health ')
    mkElem('EngReady', 'boolean', 8, ' PLC owned permission from installed and enabled engine configuration ')
    mkElem('ResetStart', 'boolean', 1, ' One HDAlarm cycle accepted Reset pulse use ResetSequence across slower cycles ')
    mkElem('ResetWindowOpen', 'boolean', 1, ' Manual Reset request eligibility window owned by the PLC Reset manager ')
    mkElem('ResetRemainingMs', 'uint16', 1, ' Remaining accepted Reset window in milliseconds zero when closed ')
    mkElem('ResetSequence', 'uint32', 1, ' Accepted Reset request counter wraps to zero not an alarm event counter ')
    mkElem('UDConfigReady', 'boolean', 1, ' Validated active UD settings are available not model execution health ')
    mkElem('UDConfigRevision', 'uint32', 1, ' PLC owned accepted Alarm settings revision including HD edits not an alarm reset request ')
    mkElem('CmnUDEnable', 'boolean', 16, ' Configured UD enable model owns evaluation ')
    mkElem('CmnUDThreshold', 'single', 16, ' Applied UD threshold in point specific units model owns comparison ')
    mkElem('CmnUDOnDelay_s', 'single', 16, ' Applied UD occurrence delay in seconds model owns timer ')
    mkElem('CmnUDActiveLevel', 'boolean', 16, ' Applied abnormal Boolean level if used by this model point ')
    mkElem('CmnUDResetButtonRequired', 'boolean', 16, ' Applied manual Reset requirement model owns recovery ')
    mkElem('CmnUDReactionId', 'uint16', 16, ' Applied reaction identifier model owns reaction processing ')
    mkElem('CmnUDMOCSLock', 'boolean', 16, ' Applied MOCS lock setting model qualifies with alarm state ')
    mkElem('CmnUDSystemUnitId', 'uint16', 16, ' Applied routing identifier for model alarm processing ')
    mkElem('EngUDEnable', 'boolean', 400, ' Configured UD enable model owns evaluation ')
    mkElem('EngUDThreshold', 'single', 400, ' Applied UD threshold in point specific units model owns comparison ')
    mkElem('EngUDOnDelay_s', 'single', 400, ' Applied UD occurrence delay in seconds model owns timer ')
    mkElem('EngUDActiveLevel', 'boolean', 400, ' Applied abnormal Boolean level if used by this model point ')
    mkElem('EngUDResetButtonRequired', 'boolean', 400, ' Applied manual Reset requirement model owns recovery ')
    mkElem('EngUDReactionId', 'uint16', 400, ' Applied reaction identifier model owns reaction processing ')
    mkElem('EngUDMOCSLock', 'boolean', 400, ' Applied MOCS lock setting model qualifies with alarm state ')
    mkElem('EngUDSystemUnitId', 'uint16', 400, ' Applied routing identifier for model alarm processing ')
    ];
assignin('base', 'SimInAlarm_typ', b);


% ------------------------------------------------------------------ %
%  8. SimulinkOutputAlarm_typ                                         %
% ------------------------------------------------------------------ %
b = Simulink.Bus;
b.Description = 'Alarm Simulink->PLC signals';
b.Elements = [
    mkElem('CmnUDActive', 'boolean', 16, ' Final model Common UD flags including spare slots no PLC qualification ')
    mkElem('EngUDActive', 'boolean', 400, ' Final model engine UD flags engine slot times 50 plus local index ')
    ];
assignin('base', 'SimOutAlarm_typ', b);


% ------------------------------------------------------------------ %
%  9. SimulinkInputHMI_typ                                           %
% ------------------------------------------------------------------ %
b = Simulink.Bus;
b.Description = 'HMI PLC->Simulink signals';
b.Elements = [
    mkElem('BypassVvSystemCMD',             'uint16',  1, 'Bypass Valve System CMD')
    mkElem('MasterFOSPump',                 'uint16',  1, 'F.O Supply Unit CMD')
    mkElem('FOSPumpMode',                   'uint16',  1, 'F.O Supply Unit CMD')
    mkElem('FOSPumpAutoCMD',                'uint16',  1, 'F.O Supply Unit CMD')
    mkElem('FOSPump1CMD',                   'uint16',  1, 'F.O Supply Unit CMD')
    mkElem('FOSPump2CMD',                   'uint16',  1, 'F.O Supply Unit CMD')
    mkElem('DosingCMD',                     'uint16',  1, 'F.O Dosing Unit CMD')
    mkElem('VentingCMD',                    'uint16',  1, 'F.O Venting Unit CMD')
    ];
assignin('base', 'SimInHMI_typ', b);

% ------------------------------------------------------------------ %
%  10. SimulinkOutputHMI_typ                                         %
% ------------------------------------------------------------------ %
b = Simulink.Bus;
b.Description = 'HMI Simulink->PLC signals';
b.Elements = [
    mkElem('MasterFOSPumpSet',             'uint16',  1, 'F.O Supply Unit CMD')
    ];
assignin('base', 'SimOutHMI_typ', b);

% ------------------------------------------------------------------ %
%  11. SimulinkInput_typ  (composite – created AFTER leaf buses)     %
% ------------------------------------------------------------------ %
b = Simulink.Bus;
b.Description = 'Top-level PLC->Simulink bus (Common + 8 Engines + CEMS)';
b.Elements = [
    mkElem('Common',   'Bus: SimulinkInputCommon_typ',  1, 'Common I/O module inputs')
    mkElem('Engine',   'Bus: SimulinkInputEngine_typ',  8, 'Engine array index 1..8 preserves physical engine numbering')
    mkElem('Sequence', 'uint32',                         1, 'IO publication counter refreshed after output image preparation')
    mkElem('Cems',     'Bus: SimulinkInputCems_typ',    1, 'Single analyzer written only by the CEMS adapter')
    ];
assignin('base', 'SimIn_typ', b);

% ------------------------------------------------------------------ %
%  12. SimulinkOutput_typ (composite – created AFTER leaf buses)     %
% ------------------------------------------------------------------ %
b = Simulink.Bus;
b.Description = 'Top-level Simulink->PLC bus (Common + 8 Engines + CEMS)';
b.Elements = [
    mkElem('Common',   'Bus: SimulinkOutputCommon_typ', 1, 'Common I/O module outputs')
    mkElem('Engine',   'Bus: SimulinkOutputEngine_typ', 8, 'Engine array index 1..8 preserves physical engine numbering')
    mkElem('Sequence', 'uint32',                         1, 'Written by future model integration')
    mkElem('Cems',     'Bus: SimulinkOutputCems_typ',   1, 'Model or bench writes the two held command bits directly')
    ];
assignin('base', 'SimOut_typ', b);

% ------------------------------------------------------------------ %
%  Optional: save to a Simulink Data Dictionary                      %
% ------------------------------------------------------------------ %

busNames = {
    'SimInCommon_typ'
    'SimOutCommon_typ'
    'SimInEngine_typ'
    'SimOutEngine_typ'
    'SimInCems_typ'
    'SimOutCems_typ'
    'SimInAms_typ'
    'SimInAlarm_typ'
    'SimOutAlarm_typ'
    'SimInHMI_typ'
    'SimOutHMI_typ'
    'SimIn_typ'
    'SimOut_typ'
    };
for k = 1:numel(busNames)
    busVal = evalin('base', busNames{k});
    %% 기존 Bus가 있는 경우 삭제
    if exist(designData, busNames{k})
        deleteEntry(designData, busNames{k});
    end

    %% SLDD에 저장
    addEntry(designData, busNames{k}, busVal);

end
end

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
