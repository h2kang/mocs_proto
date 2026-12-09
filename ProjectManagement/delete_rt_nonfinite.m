rootpath = 'C:\Users\h2kan\Work\Git\MultiMOCS_ASproject\MOCS_Release\Logical\MOCSCtrl';
% 1. 모든 H 파일 검색
filesPath = fullfile(rootpath, '**',{'*.h';'*.c'});

files = [];
for k = 1:numel(filesPath)
    files = [files; dir(filesPath{k})];
end

targets = [
    "rt_nonfinite.h"
    "rt_nonfinite.c"
    ];

for k = 1:numel(files) %[output:group:622b01a1]
    filePath = fullfile(files(k).folder, files(k).name);

    txt = fileread(filePath);
    lines = splitlines(string(txt));

    % 삭제 대상 라인 검색
    idx = contains(lines, targets(1)) | contains(lines, targets(2));

    if any(idx)
        fprintf('\nFile: %s\n', filePath); %[output:55856e9e] %[output:77266c27] %[output:46dd82b8] %[output:6236fd2d] %[output:071d645c] %[output:1a6113ce] %[output:3b102426] %[output:3bd211a3] %[output:5cc40c04] %[output:866fd765] %[output:0dc1f8cd] %[output:2c3b063a] %[output:5c7b71be]
        fprintf('Deleted lines: %d\n', sum(idx)); %[output:6a9c4426] %[output:51b90344] %[output:48eacb9a] %[output:042f3157] %[output:1fe5f009] %[output:8e314144] %[output:62d75040] %[output:8d1064b9] %[output:1182f2e1] %[output:1f4451f4] %[output:4c7ec0cd] %[output:52843d08] %[output:92af02c9]

        for j = find(idx)'
            fprintf('  Line %d: %s\n', j, lines(j)); %[output:7ecb7586] %[output:9dfcda83] %[output:0a778d04] %[output:0fe36712] %[output:372956d8] %[output:4c09cceb] %[output:38d5f577] %[output:5dcc8d46] %[output:74345bda] %[output:7ce53f9c] %[output:042d8a53] %[output:9ae4e2b2] %[output:5d4f0737]
        end

        % 해당 라인 삭제
        lines(idx) = [];

        % 파일 저장
        fid = fopen(filePath, 'w');

        if fid == -1
            warning('Cannot open file: %s', filePath);
            continue;
        end

        fprintf(fid, '%s\n', lines);
        fclose(fid);
    end
end %[output:group:622b01a1]

% 2. rt_nonfinite.h 및 rt_nonfinite.c 파일 삭제
extensions = ["*.h", "*.c"];

for ext = extensions %[output:group:258b12b0]
    deleteFiles = dir(fullfile(rootpath, '**', ext)) %[output:3dc88906] %[output:4cdee8e5]
    ;

    for k = 1:numel(deleteFiles)
        if strcmpi(deleteFiles(k).name, ...
                "rt_nonfinite" + extractAfter(ext, "*"))

            filePath = fullfile(deleteFiles(k).folder, ...
                deleteFiles(k).name);

            fprintf('Deleting file: %s\n', filePath); %[output:01b4d550] %[output:7a14c207]
            delete(filePath);
        end
    end
end %[output:group:258b12b0]

fprintf('\nAll tasks completed.\n'); %[output:9396a526]

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright"}
%---
%[output:55856e9e]
%   data: {"dataType":"text","outputData":{"text":"\nFile: C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl\\MOCS_AS_Gen.h\n","truncated":false}}
%---
%[output:6a9c4426]
%   data: {"dataType":"text","outputData":{"text":"Deleted lines: 1\n","truncated":false}}
%---
%[output:7ecb7586]
%   data: {"dataType":"text","outputData":{"text":"  Line 29: #include \"rt_nonfinite.h\"\n","truncated":false}}
%---
%[output:77266c27]
%   data: {"dataType":"text","outputData":{"text":"\nFile: C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl\\rt_nonfinite.h\n","truncated":false}}
%---
%[output:51b90344]
%   data: {"dataType":"text","outputData":{"text":"Deleted lines: 1\n","truncated":false}}
%---
%[output:9dfcda83]
%   data: {"dataType":"text","outputData":{"text":"  Line 5:  * File: rt_nonfinite.h\n","truncated":false}}
%---
%[output:46dd82b8]
%   data: {"dataType":"text","outputData":{"text":"\nFile: C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl\\referencedModels\\Act00_Chart_Idle.h\n","truncated":false}}
%---
%[output:48eacb9a]
%   data: {"dataType":"text","outputData":{"text":"Deleted lines: 1\n","truncated":false}}
%---
%[output:0a778d04]
%   data: {"dataType":"text","outputData":{"text":"  Line 29: #include \"rt_nonfinite.h\"\n","truncated":false}}
%---
%[output:6236fd2d]
%   data: {"dataType":"text","outputData":{"text":"\nFile: C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl\\referencedModels\\Act01_Chart_Sealing.h\n","truncated":false}}
%---
%[output:042f3157]
%   data: {"dataType":"text","outputData":{"text":"Deleted lines: 1\n","truncated":false}}
%---
%[output:0fe36712]
%   data: {"dataType":"text","outputData":{"text":"  Line 29: #include \"rt_nonfinite.h\"\n","truncated":false}}
%---
%[output:071d645c]
%   data: {"dataType":"text","outputData":{"text":"\nFile: C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl\\referencedModels\\Act02_Chart_Engage.h\n","truncated":false}}
%---
%[output:1fe5f009]
%   data: {"dataType":"text","outputData":{"text":"Deleted lines: 1\n","truncated":false}}
%---
%[output:372956d8]
%   data: {"dataType":"text","outputData":{"text":"  Line 29: #include \"rt_nonfinite.h\"\n","truncated":false}}
%---
%[output:1a6113ce]
%   data: {"dataType":"text","outputData":{"text":"\nFile: C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl\\referencedModels\\Act03_Chart_Active.h\n","truncated":false}}
%---
%[output:8e314144]
%   data: {"dataType":"text","outputData":{"text":"Deleted lines: 1\n","truncated":false}}
%---
%[output:4c09cceb]
%   data: {"dataType":"text","outputData":{"text":"  Line 29: #include \"rt_nonfinite.h\"\n","truncated":false}}
%---
%[output:3b102426]
%   data: {"dataType":"text","outputData":{"text":"\nFile: C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl\\referencedModels\\Act04_Chart_Disengage.h\n","truncated":false}}
%---
%[output:62d75040]
%   data: {"dataType":"text","outputData":{"text":"Deleted lines: 1\n","truncated":false}}
%---
%[output:38d5f577]
%   data: {"dataType":"text","outputData":{"text":"  Line 29: #include \"rt_nonfinite.h\"\n","truncated":false}}
%---
%[output:3bd211a3]
%   data: {"dataType":"text","outputData":{"text":"\nFile: C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl\\referencedModels\\Act05_Chart_AirVenting.h\n","truncated":false}}
%---
%[output:8d1064b9]
%   data: {"dataType":"text","outputData":{"text":"Deleted lines: 1\n","truncated":false}}
%---
%[output:5dcc8d46]
%   data: {"dataType":"text","outputData":{"text":"  Line 29: #include \"rt_nonfinite.h\"\n","truncated":false}}
%---
%[output:5cc40c04]
%   data: {"dataType":"text","outputData":{"text":"\nFile: C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl\\referencedModels\\Act06_Chart_TMBBypass.h\n","truncated":false}}
%---
%[output:1182f2e1]
%   data: {"dataType":"text","outputData":{"text":"Deleted lines: 1\n","truncated":false}}
%---
%[output:74345bda]
%   data: {"dataType":"text","outputData":{"text":"  Line 29: #include \"rt_nonfinite.h\"\n","truncated":false}}
%---
%[output:866fd765]
%   data: {"dataType":"text","outputData":{"text":"\nFile: C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl\\referencedModels\\Act09_Chart_MOCSShutdown.h\n","truncated":false}}
%---
%[output:1f4451f4]
%   data: {"dataType":"text","outputData":{"text":"Deleted lines: 1\n","truncated":false}}
%---
%[output:7ce53f9c]
%   data: {"dataType":"text","outputData":{"text":"  Line 29: #include \"rt_nonfinite.h\"\n","truncated":false}}
%---
%[output:0dc1f8cd]
%   data: {"dataType":"text","outputData":{"text":"\nFile: C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl\\referencedModels\\Act10_Chart_ValveShutdown.h\n","truncated":false}}
%---
%[output:4c7ec0cd]
%   data: {"dataType":"text","outputData":{"text":"Deleted lines: 1\n","truncated":false}}
%---
%[output:042d8a53]
%   data: {"dataType":"text","outputData":{"text":"  Line 29: #include \"rt_nonfinite.h\"\n","truncated":false}}
%---
%[output:2c3b063a]
%   data: {"dataType":"text","outputData":{"text":"\nFile: C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl\\referencedModels\\Model_MOCSPath.h\n","truncated":false}}
%---
%[output:52843d08]
%   data: {"dataType":"text","outputData":{"text":"Deleted lines: 1\n","truncated":false}}
%---
%[output:9ae4e2b2]
%   data: {"dataType":"text","outputData":{"text":"  Line 29: #include \"rt_nonfinite.h\"\n","truncated":false}}
%---
%[output:5c7b71be]
%   data: {"dataType":"text","outputData":{"text":"\nFile: C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl\\rt_nonfinite.c\n","truncated":false}}
%---
%[output:92af02c9]
%   data: {"dataType":"text","outputData":{"text":"Deleted lines: 2\n","truncated":false}}
%---
%[output:5d4f0737]
%   data: {"dataType":"text","outputData":{"text":"  Line 5:  * File: rt_nonfinite.c\n  Line 21: #include \"rt_nonfinite.h\"\n","truncated":false}}
%---
%[output:3dc88906]
%   data: {"dataType":"tabular","outputData":{"columnNames":["name","folder","date","bytes","isdir","datenum"],"columns":6,"cornerText":"Fields","dataTypes":["char","char","char","double","logical","double"],"header":"57×1 struct array with fields:","name":"deleteFiles","rows":57,"type":"struct","value":[["'FallingHoldYoiZqcCr.h'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","3202","0","7.4032e+05"],["'FallingHoldg8AjVlUJ.h'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","3202","0","7.4032e+05"],["'Lib_Alarm_FRUsNtRD.h'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","4701","0","7.4032e+05"],["'Lib_Alarm_ao92zogB.h'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","4701","0","7.4032e+05"],["'MOCS_AS_Gen.h'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'09-12-2026 13:53:18'","234640","0","7.4033e+05"],["'MOCS_AS_Gen_private.h'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'09-12-2026 13:52:26'","83879","0","7.4033e+05"],["'MOCS_AS_Gen_types.h'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'09-12-2026 13:52:26'","31899","0","7.4033e+05"],["'NonZeroAdJqFx1l.h'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","1900","0","7.4032e+05"],["'NonZerohJFsIDTR.h'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","1900","0","7.4032e+05"],["'complex_types.h'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'09-12-2026 13:52:19'","11677","0","7.4033e+05"],["'intrp1d_fu32fl.h'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","1335","0","7.4032e+05"],["'intrp1d_fu32fla.h'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","1362","0","7.4032e+05"],["'look1_iflf_binlca.h'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","1371","0","7.4032e+05"],["'look1_iflf_binlx.h'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","1366","0","7.4032e+05"]]}}
%---
%[output:01b4d550]
%   data: {"dataType":"text","outputData":{"text":"Deleting file: C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl\\rt_nonfinite.h\n","truncated":false}}
%---
%[output:4cdee8e5]
%   data: {"dataType":"tabular","outputData":{"columnNames":["name","folder","date","bytes","isdir","datenum"],"columns":6,"cornerText":"Fields","dataTypes":["char","char","char","double","logical","double"],"header":"29×1 struct array with fields:","name":"deleteFiles","rows":29,"type":"struct","value":[["'FallingHoldYoiZqcCr.c'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","5072","0","7.4032e+05"],["'FallingHoldg8AjVlUJ.c'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","5072","0","7.4032e+05"],["'Lib_Alarm_FRUsNtRD.c'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","7873","0","7.4032e+05"],["'Lib_Alarm_ao92zogB.c'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","7873","0","7.4032e+05"],["'MOCSCtrl.c'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'09-12-2026 13:52:26'","3875","0","7.4033e+05"],["'MOCS_AS_Gen.c'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'09-12-2026 13:52:26'","720714","0","7.4033e+05"],["'MOCS_AS_Gen_data.c'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'09-12-2026 13:52:21'","60019","0","7.4033e+05"],["'NonZeroAdJqFx1l.c'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","3025","0","7.4032e+05"],["'NonZerohJFsIDTR.c'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","3025","0","7.4032e+05"],["'intrp1d_fu32fl.c'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","2839","0","7.4032e+05"],["'intrp1d_fu32fla.c'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","2985","0","7.4032e+05"],["'look1_iflf_binlca.c'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","4153","0","7.4032e+05"],["'look1_iflf_binlx.c'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","4156","0","7.4032e+05"],["'plook_u32ff_evenca.c'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","3316","0","7.4032e+05"]]}}
%---
%[output:7a14c207]
%   data: {"dataType":"text","outputData":{"text":"Deleting file: C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl\\rt_nonfinite.c\n","truncated":false}}
%---
%[output:9396a526]
%   data: {"dataType":"text","outputData":{"text":"\nAll tasks completed.\n","truncated":false}}
%---
