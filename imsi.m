
%% =========================================================
% B&R ST Structure -> Simulink Bus Objects
% AMS / Alarm Interface
%% =========================================================

%% 1. SimulinkInputAmsEngine_typ

createBus('SimulinkInputAmsEngine_typ', {
    'GasTrip',                  'boolean', 1
    'PilotTrip',                'boolean', 1
    'Shutdown',                 'boolean', 1
    'MSSRun',                   'boolean', 1
    'GasMode',                  'boolean', 1
    'DVT1On',                   'boolean', 1
    'DVT2On',                   'boolean', 1
    'DWReserved',               'boolean', 1
    'MOCSAllowed',              'boolean', 1
    'SCRTier3Request',          'boolean', 1
    'LoadPercent',              'single',  1
    'SpeedRpm',                 'single',  1
    'RackPercent',              'single',  1
    'Heartbeat',                'uint16',  1
    'GacGlobalDuration_deg',    'single',  1
});

%% 2. SimulinkInputAms_typ

createBus('SimulinkInputAms_typ', {
    'DriverReady',  'boolean', 1
    'DriverStatus', 'uint16',  1
    'BankSequence', 'uint32',  1
    'Heartbeat',    'uint16',  1
    'Engine',       'Bus: SimulinkInputAmsEngine_typ', 8
});

%% 3. SimulinkInputAlarmCommon_typ

createBus('SimulinkInputAlarmCommon_typ', {
    'HDActive',      'boolean', 60
    'HDEnabled',     'boolean', 60
    'HDEvalValid',   'boolean', 60
    'HDReaction',    'uint16',  60
    'HDLock',        'boolean', 60
    'HDSystemUnit',  'uint16',  60
    'Ready',         'boolean', 1
});

%% 4. SimulinkInputAlarmEngine_typ

createBus('SimulinkInputAlarmEngine_typ', {
    'HDActive',      'boolean', 142
    'HDEnabled',     'boolean', 142
    'HDEvalValid',   'boolean', 142
    'HDReaction',    'uint16',  142
    'HDLock',        'boolean', 142
    'HDSystemUnit',  'uint16',  142
    'Ready',         'boolean', 1
});

%% 5. SimulinkInputAlarmReset_typ

createBus('SimulinkInputAlarmReset_typ', {
    'Start',        'boolean', 1
    'WindowOpen',   'boolean', 1
    'RemainingMs',  'uint16',  1
    'Sequence',     'uint32',  1
});

%% 6. SimulinkInputAlarm_typ

createBus('SimulinkInputAlarm_typ', {
    'Common', 'Bus: SimulinkInputAlarmCommon_typ', 1
    'Engine', 'Bus: SimulinkInputAlarmEngine_typ', 8
    'Reset',  'Bus: SimulinkInputAlarmReset_typ',  1
});

disp('All 6 AMS / Alarm Bus objects created.');

%% =========================================================
% Local Function
%% =========================================================

function createBus(busName, specifications)

    n = size(specifications, 1);
    elements(1,n) = Simulink.BusElement;

    for k = 1:n

        elem = Simulink.BusElement;

        elem.Name = specifications{k,1};
        elem.DataType = specifications{k,2};
        elem.Dimensions = specifications{k,3};

        elements(k) = elem;

    end

    busObj = Simulink.Bus;
    busObj.Elements = elements;

    assignin('base', busName, busObj);

    fprintf('Created Bus: %s\n', busName);

end
