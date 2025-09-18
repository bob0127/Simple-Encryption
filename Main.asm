;---------------------------------------
;411262087 陳柏安
;411262166 呂明勳
;411262544 劉嘉洺
;411262635 陳霆安
;---------------------------------------

INCLUDE Irvine32.inc
.data
    count DWORD 0
    inputString BYTE 100 DUP(0)  ;輸入用的字串
    outputString BYTE 100 DUP(0)  ;輸出用的字串
    bufferSize DWORD 100           ; 最大可以輸入的長度
    choice DWORD ?   ;選擇加密解密
    method DWORD ?   ;選擇方法
    prompt1 BYTE "Enter operation (1. Encrypt 2. Decrypt 3. Exit): ", 0  ;用來引導輸入
    prompt2 BYTE "Enter string: ", 0
    prompt3 BYTE "Select method: ", 0
    prompt4 BYTE "invalid input! " , 0
    resultMessage BYTE "Result: ", 0

.code
main PROC
    mov edx, OFFSET prompt1
    call WriteString            

    call ReadInt   ;讀入使用者輸入要用的功能
    mov choice, eax  ;把值存到choice

    cmp choice, 1   
    je encrypt  ;假如是1 就跑到加密
    cmp choice, 2
    je decrypt  ;假如是2 就跑到解密
    cmp choice, 3
    je exitProgram  ;假如是3 就結束
    jmp wrong ; 假如是其他數字 則跑到wrong 輸出錯誤訊息 並讓使用者重新輸入

wrong:
    mov edx, OFFSET prompt4
    call WriteString  
    jmp main

encrypt:
    mov edx, offset prompt2
    call WriteString
    mov edx, OFFSET inputString   ; 指定緩衝區的位址
    mov ecx, bufferSize           ; 指定緩衝區的大小
    call ReadString        ; 調用ReadString函數
    jmp toencode    ;讀入字串後 去toencode 去選擇加密方法

decrypt:
    mov edx, offset prompt2
    call WriteString
    mov edx, OFFSET inputString   ; 指定緩衝區的位址
    mov ecx, bufferSize           ; 指定緩衝區的大小
    call ReadString               ; 調用ReadString函數
    jmp todecode       ;讀入字串後 去todecode 去選擇解密方法

toencode:
    mov edx, OFFSET prompt3
    call WriteString

    call ReadInt    ;讀入使用者要用的方法
    mov method,eax;     ;把方法存入method

    cmp method, 1   
    jl wrong_encode
    cmp method, 4
    jg wrong_encode     ;假如大於4或是小於1 也就是不在選項內 就跑到wrong encode 輸出錯誤訊息，並讓使用者重新輸入
    mov esi,0
    mov ecx,bufferSize  ;設定迴圈次數
    mov count,0     
    ;這個迴圈是用來算字串長度到底有多長
L1:
    cmp inputString[esi],0      ;假如遇到0 就停止
    je con
    inc esi
    inc count   ;count用來記錄字串長度
    Loop L1
con:
    push OFFSET inputString     ;把input和output都丟進stackframe
    push OFFSET outputString
    cmp method, 1       ;假如是1 就去方法一
    je encoding1
    cmp method, 2       ;假如是2 就去方法二
    je encoding2
    cmp method, 3       ;假如是3 就去方法三
    je encoding3
    cmp method, 4       ;假如是4 就去方法四
    je encoding4

wrong_encode:
    mov edx, OFFSET prompt4     ;輸出錯誤訊息
    call WriteString
    jmp toencode    ;讓使用者重新輸入

todecode:
    mov edx, OFFSET prompt3
    call WriteString

    call ReadInt    ;讀入使用者要用的方法
    mov method,eax;     ;把方法存入method
    
    cmp method, 1
    jl wrong_decode
    cmp method, 4
    jg wrong_decode     ;假如大於4或是小於1 也就是不在選項內 就跑到wrong encode 輸出錯誤訊息，並讓使用者重新輸入
    mov esi,0
    mov ecx,bufferSize      ;設定迴圈次數
    mov count,0
    ;這個迴圈是用來算字串長度到底有多長
L2:
    cmp inputString[esi],0       ;假如遇到0 就停止
    je conti
    inc esi
    inc count       ;count用來記錄字串長度
    Loop L2
conti:
    push OFFSET inputString     ;把input和output都丟進stackframe
    push OFFSET outputString
    cmp method, 1       ;假如是1 就去方法一
    je decoding1
    cmp method, 2       ;假如是2 就去方法二
    je decoding2
    cmp method, 3       ;假如是3 就去方法三
    je decoding3
    cmp method, 4       ;假如是4 就去方法四
    je decoding4

wrong_decode:
    mov edx, OFFSET prompt4     ;輸出錯誤訊息
    call WriteString
    jmp todecode        ;回去todecode 讓使用者重新輸入

encoding1:      
    call e1;    ;呼叫加密方法一
    jmp print   ;輸出字串
encoding2:
    call e2     ;呼叫加密方法二
    jmp print   ;輸出字串
encoding3:
    call e3     ;呼叫加密方法三
    jmp print   ;輸出字串
encoding4:
    call e4     ;呼叫加密方法四
    jmp print   ;輸出字串
decoding1:
    call d1     ;呼叫解密方法一
    jmp print   ;輸出字串
decoding2:
    call d2     ;呼叫解密方法二
    jmp print   ;輸出字串
decoding3:
    call d3     ;呼叫解密方法三
    jmp print   ;輸出字串
decoding4:
    call d4     ;呼叫解密方法四
    jmp print   ;輸出字串

;-------------------------------------------------------
;第一種加密:數字的部分減二，低於2的8。
;字母的部分 使用ascii code +2
;-------------------------------------------------------

e1 PROC
    push ebp
    mov ebp,esp
    mov esi,[ebp + 12]  ;取得input String 
    mov edi,[ebp + 8]   ;取得output String
    mov ecx,count       ;設定迴圈大小為字串長度
    L1:
        mov al, [esi]   ;先存入暫存器
        cmp al,'9'      ;假如比9大就是字母 跳轉到a1
        ja a1           
        cmp al,'2'      ;比2大 跳轉到a2
        jae a2
        add al,8        ;剩下的加8 之後跳轉到e1Loop
        jmp e1Loop
    a1:
        add al,2        ;ascii code +2
        jmp e1Loop      ;跳轉到e1Loop
    a2:
        sub al,2        ;減二 跳轉到e1Loop
    e1Loop:
        mov [edi], al   ;把值存入output string
        inc edi         ;下一個位元
        inc esi
        Loop L1    
    pop ebp
    ret 8
e1 ENDP

;-------------------------------------------------------
;第二種加密:數字部分使用ascii code -10
;字母的部分是大小寫轉換
;-------------------------------------------------------

e2 PROC
    push ebp
    mov ebp,esp
    mov esi,[ebp + 12]  ;取得input String
    mov edi,[ebp + 8]   ;取得output String
    mov ecx,count       ;設定迴圈大小為字串長度
    L1:
        mov al, [esi]   ;先存入暫存器
        cmp al,'9'      ;假如比9大就是字母 跳轉到a1
        ja a1
        sub al,10       ;數字部分減八 跳轉到e2Loop
        jmp e2Loop
    a1:
        cmp al,'a'      ;假如比a大就是小寫 跳轉到a2
        jb a2
        sub al,32       ;大寫ascii code -32 轉小寫 跳轉到e2Loop
        jmp e2Loop
    a2:
        add al,32       ;小寫ascii code +32 轉大寫
    e2Loop:
        mov [edi], al   ;把值存入output string
        inc edi         ;下一個位元
        inc esi
        Loop L1
    pop ebp
    ret 8
e2 ENDP

;-------------------------------------------------------
;第三種加密:基數，偶數位互換0/2 3/5 6/8
;-------------------------------------------------------

e3 PROC
    push ebp
    mov ebp,esp
    mov esi,[ebp + 12]      ;取得input String
    mov edi,[ebp + 8]       ;取得output String
    mov ecx,count           ;設定迴圈大小為字串長度

    L1:                 
        mov al,[esi]        ;將input的值複製到output
        mov [edi],al
        inc esi             ;下一個字元
        inc edi
        Loop L1

    cmp ecx,3               ;假如字串小於3 無法加密 直接跳轉到結束 回傳
    jb a1
    
    mov ecx,count           ;重新設定迴圈大小
    sub esi,count           ;將指標重新指向起始點
    sub edi,count
    L2:
        mov al, [esi+2]     ;將input i+2位元 複製到output i位元上
        mov [edi], al
        mov al, [esi]
        mov [edi+2], al     ;將input i位元 複製到output i+2位元上
        add esi,3           ;下三個字元
        add edi,3
        sub ecx,2           ;迴圈次數減二，正確來說應該要減三 但是LOOP會自動減一
        cmp ecx,2
        jbe a1              ;假如低於或等於2就結束 回傳 避免超出字串大小
        Loop L2
    a1:
    pop ebp
    ret 8
e3 ENDP

;-------------------------------------------------------
;第四種加密：字串前後顛倒
;-------------------------------------------------------

e4 PROC
    push ebp
    mov ebp,esp
    mov esi,[ebp + 12]  ;取得input String
    mov edi,[ebp + 8]   ;取得output String
    mov ecx,count       ;設定迴圈大小為字串長度
    add edi,count       ;設定output的指標為尾部
    dec edi
    L1:
        mov al,[esi]    ;將input的頭複製到output的尾
        mov [edi],al    
        dec edi         ;output上一個字元
        inc esi         ;input下一個字元
        Loop L1
    pop ebp
    ret 8
e4 ENDP

;-------------------------------------------------------
;第一種加密:數字的部分加二，高於8的減8。
;字母的部分 使用ascii code -2
;-------------------------------------------------------

d1 PROC
    push ebp
    mov ebp,esp
    mov esi,[ebp + 12]  ;取得input String
    mov edi,[ebp + 8]   ;取得output String
    mov ecx,count       ;設定迴圈大小為字串長度
    L1:
        mov al, [esi]   ;先存入暫存器
        cmp al,'9'      ;假如比9大就是字母 跳轉到a1
        ja a1
        cmp al,'8'      ;比8大 跳轉到a2
        jae a2
        add al,2        ;剩下的加2 之後跳轉到d1Loop
        jmp d1Loop
    a1:
        sub al,2        ;ascii code -2
        jmp d1Loop      ;跳轉到d1Loop
    a2:
        sub al,8        ;減八 跳轉到d1Loop
    d1Loop:             
        mov [edi], al   ;把值存入output string
        inc edi         ;下一個位元
        inc esi
        Loop L1  
    pop ebp
    ret 8
d1 ENDP

;-------------------------------------------------------
;第二種解密：因為數字部分不見了，所以改成判斷字母
;字母部分大小寫轉換，剩下的字元ascii code+10
;-------------------------------------------------------

d2 PROC
    push ebp
    mov ebp,esp
    mov esi,[ebp + 12]  ;取得input String
    mov edi,[ebp + 8]   ;取得output String
    mov ecx,count       ;設定迴圈大小為字串長度
    L1:
        mov al,[esi]    ;先存入暫存器
        cmp al,'a'      ;假如比a大就是小寫字母 跳轉到a1
        jae a1
        cmp al,'A'      ;假如比A大就是大寫字母 跳轉到a2
        jae a2
        add al,10       ;剩下的就ascii code +10 跳轉到d2Loop
        jmp d2Loop
    a1:
        sub al,32       ;大寫ascii code -32 轉小寫 跳轉到e2Loop
        jmp d2Loop
    a2:
        add al,32       ;小寫ascii code +32 轉大寫
    d2Loop:
        mov [edi],al    ;把值存入output string
        inc esi         ;下一個位元
        inc edi
        Loop L1
    pop ebp
    ret 8
d2 ENDP 

;-------------------------------------------------------
;第三種加密:基數，偶數位互換回來2/0 5/3 8/6
;-------------------------------------------------------

d3 PROC
    push ebp
    mov ebp,esp
    mov esi,[ebp + 12]  ;取得input String
    mov edi,[ebp + 8]   ;取得output String
    mov ecx,count       

    L1:
        mov al,[esi]    ;將input的值複製到output
        mov [edi],al
        inc esi         ;下一個字元
        inc edi
        Loop L1

    cmp ecx,3           ;假如字串小於3 無法加密 直接跳轉到結束 回傳
    jb a1
        
    mov ecx,count       ;重新設定迴圈大小
    sub esi,count       ;將指標重新指向起始點
    sub edi,count   
    L2:
        mov al, [esi+2] ;將input i+2位元 複製到output i位元上
        mov [edi], al
        mov al, [esi]   ;將input i位元 複製到output i+2位元上
        mov [edi+2], al
        add esi,3       ;下三個字元
        add edi,3
        sub ecx,2       ;迴圈次數減二，正確來說應該要減三 但是LOOP會自動減一
        cmp ecx,2
        jbe a1          ;假如低於或等於2就結束 回傳 避免超出字串大小
        Loop L2
    a1:
    pop ebp
    ret 8
d3 ENDP

;-------------------------------------------------------
;第四種解密：字串前後顛倒回來
;-------------------------------------------------------

d4 PROC
    push ebp
    mov ebp,esp
    mov esi,[ebp + 12]  ;取得input String
    mov edi,[ebp + 8]   ;取得output String
    mov ecx,count       ;設定迴圈大小為字串長度
    add edi,count       ;設定output的指標為尾部
    dec edi
    L1:
        mov al,[esi]    ;將input的頭複製到output的尾
        mov [edi],al
        dec edi         ;output上一個字元
        inc esi         ;input下一個字元
        Loop L1
    pop ebp
    ret 8
d4 ENDP

;-------------------------------------------------------
;輸出字串，輸出完，順便呼叫clear程序
;-------------------------------------------------------

print:
    mov edx,offset resultMessage    ;輸出Result字串
    call WriteString
    mov edx,offset outputString     ;輸出加密或是解密後的字串
    call WriteString
    mov eax, 10                     ;輸出換行
    call WriteChar 
    mov esi, OFFSET inputString     ;將input存入esi去做清空
    call clear
    mov esi, OFFSET outputString    ;將output存去esi去做清空
    call clear
    jmp main

;-------------------------------------------------------
;把輸入輸出字串都變成null
;-------------------------------------------------------

clear PROC
    mov ecx, bufferSize
    L3:
        mov al,0                    ;先設定暫存器等於null
        mov [esi], al               ;逐步將esi的字元變成null
        inc esi                     ;下一個字元
        loop L3
    ret
clear ENDP

exitProgram:
    call DumpRegs                   
    call WaitMsg                    ;按任意鍵結束
    exit
main ENDP

END main
