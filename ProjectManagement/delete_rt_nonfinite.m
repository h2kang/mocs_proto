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

for k = 1:numel(files)
    filePath = fullfile(files(k).folder, files(k).name);

    txt = fileread(filePath);
    lines = splitlines(string(txt));

    % 삭제 대상 라인 검색
    idx = contains(lines, targets(1)) | contains(lines, targets(2));

    if any(idx)
        fprintf('\nFile: %s\n', filePath);
        fprintf('Deleted lines: %d\n', sum(idx));

        for j = find(idx)'
            fprintf('  Line %d: %s\n', j, lines(j));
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
end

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

            fprintf('Deleting file: %s\n', filePath);
            delete(filePath);
        end
    end
end %[output:group:258b12b0]

fprintf('\nAll tasks completed.\n'); %[output:7a14c207]

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright"}
%---
%[output:3dc88906]
%   data: {"dataType":"tabular","outputData":{"columnNames":["name","folder","date","bytes","isdir","datenum"],"columns":6,"cornerText":"Fields","dataTypes":["char","char","char","double","logical","double"],"header":"56×1 struct array with fields:","name":"deleteFiles","rows":56,"type":"struct","value":[["'FallingHoldYoiZqcCr.h'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","3202","0","7.4032e+05"],["'FallingHoldg8AjVlUJ.h'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","3202","0","7.4032e+05"],["'Lib_Alarm_FRUsNtRD.h'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","4701","0","7.4032e+05"],["'Lib_Alarm_ao92zogB.h'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","4701","0","7.4032e+05"],["'MOCS_AS_Gen.h'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'02-12-2026 14:43:34'","234904","0","7.4032e+05"],["'MOCS_AS_Gen_private.h'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'02-12-2026 14:41:54'","83655","0","7.4032e+05"],["'MOCS_AS_Gen_types.h'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'02-12-2026 14:41:54'","31899","0","7.4032e+05"],["'NonZeroAdJqFx1l.h'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","1900","0","7.4032e+05"],["'NonZerohJFsIDTR.h'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","1900","0","7.4032e+05"],["'complex_types.h'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'02-12-2026 14:41:48'","8491","0","7.4032e+05"],["'intrp1d_fu32fl.h'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","1335","0","7.4032e+05"],["'intrp1d_fu32fla.h'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","1362","0","7.4032e+05"],["'look1_iflf_binlca.h'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","1371","0","7.4032e+05"],["'look1_iflf_binlx.h'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","1366","0","7.4032e+05"]]}}
%---
%[output:4cdee8e5]
%   data: {"dataType":"tabular","outputData":{"columnNames":["name","folder","date","bytes","isdir","datenum"],"columns":6,"cornerText":"Fields","dataTypes":["char","char","char","double","logical","double"],"header":"28×1 struct array with fields:","name":"deleteFiles","rows":28,"type":"struct","value":[["'FallingHoldYoiZqcCr.c'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","5072","0","7.4032e+05"],["'FallingHoldg8AjVlUJ.c'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","5072","0","7.4032e+05"],["'Lib_Alarm_FRUsNtRD.c'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","7873","0","7.4032e+05"],["'Lib_Alarm_ao92zogB.c'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","7873","0","7.4032e+05"],["'MOCSCtrl.c'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'02-12-2026 14:41:54'","3875","0","7.4032e+05"],["'MOCS_AS_Gen.c'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'02-12-2026 14:41:54'","720259","0","7.4032e+05"],["'MOCS_AS_Gen_data.c'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'02-12-2026 14:41:50'","60015","0","7.4032e+05"],["'NonZeroAdJqFx1l.c'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","3025","0","7.4032e+05"],["'NonZerohJFsIDTR.c'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","3025","0","7.4032e+05"],["'intrp1d_fu32fl.c'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","2839","0","7.4032e+05"],["'intrp1d_fu32fla.c'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","2985","0","7.4032e+05"],["'look1_iflf_binlca.c'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","4153","0","7.4032e+05"],["'look1_iflf_binlx.c'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","4156","0","7.4032e+05"],["'plook_u32ff_evenca.c'","'C:\\Users\\h2kan\\Work\\Git\\MultiMOCS_ASproject\\MOCS_Release\\Logical\\MOCSCtrl\\MOCSCtrl'","'30-11-2026 17:05:05'","3316","0","7.4032e+05"]]}}
%---
%[output:7a14c207]
%   data: {"dataType":"text","outputData":{"text":"\nAll tasks completed.\n","truncated":false}}
%---
