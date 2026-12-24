; Copyright 2026 Alexandre Mahdhaoui
;
; Licensed under the Apache License, Version 2.0 (the "License");
; you may not use this file except in compliance with the License.
; You may obtain a copy of the License at
;
;     http://www.apache.org/licenses/LICENSE-2.0
;
; Unless required by applicable law or agreed to in writing, software
; distributed under the License is distributed on an "AS IS" BASIS,
; WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
; See the License for the specific language governing permissions and
; limitations under the License.

[BITS 32]
[ORG 0x1000]

jmp start
%include "IOSTREAM.INC"

start:

xor eax, eax
xor ebx, ebx
xor ecx, ecx
xor edx, edx

call clearscreen

mov ebx, [videoMap]
mov si, msg1
call printstring

mov si, msg2
call printstring

mov si, msg3
call printstring


end:
	jmp end

;--------------------------------------------------------------------

videoMap dd 0xB8000

msg1 db "Welcome in Esau's OS, I want to see if the return to the line works", 10, "This is second message", 10, 0
msg2 db "I want to check the scrolldown", 13, "scrolldown works if the 2nd msg is at the top", 10, 0
msg3 db "Scrolldown works, returns works", 10, 0
