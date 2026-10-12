function blkStruct = slblocks
    Browser.Library = 'Lib_Model'; % 저장할 Simulink 라이브러리 파일 이름 (.slx 제외)
    Browser.Name = 'MOCS Library'; % 라이브러리 브라우저에 표시될 이름
    blkStruct.Browser = Browser;

end