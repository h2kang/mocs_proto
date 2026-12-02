clear
clc
close all
% 프로젝트 루트 경로
projectRoot = currentProject().RootFolder;

% % 지정 폴더 삭제
% deleteFolders = {
%     'slprj'
%     'MOCS_AS_Gen_bur'
%     };
% 
% for k = 1:numel(deleteFolders)
%     folderPath = fullfile(projectRoot, deleteFolders{k});
% 
%     if isfolder(folderPath)
%         rmdir(folderPath, 's');
%     end
% end

% 하위 폴더를 포함하여 slxc 파일 검색
file_paths = fullfile(projectRoot, '**', {'*.brlog';'log_*';'*.r2025b'}); % '*.slxc'
files = [];
for k = 1:numel(file_paths)
    files = [files; dir(file_paths(k))];
end

% 파일 삭제
for k = 1:numel(files)
    filePath = fullfile(files(k).folder, files(k).name);
    delete(filePath);
end
