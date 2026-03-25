set CA=".\certificate.cer"
set CERT=".\certificate.pfx"
certutil -addstore -f "Root" %CA%
signtool sign /a /p password /fd SHA256 /t "http://timestamp.digicert.com" /ac %CA% /f %CERT% injdrv.sys
pause