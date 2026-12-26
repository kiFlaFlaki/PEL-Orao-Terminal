; Orao Terminal 1.0
:START ADDRESS: $0400
 LDA #$62
 STA $0218
 LDA #$E7
 STA $0219
 LDA #$08
 STA $0202
 LDA #$09
 STA $0203
 LDA #$B0 ; reset receive queue
 STA :T40QST:+1
 STA :T40QLD:+1
 LDA #$00 ; cursor off, idle counter 0
 STA :T40CURON:
 STA :T40IDLE:
 STA :T40BAR:
 JSR :CLS:
:TEXT: JSR :CHR:
 LDA :DATA100:,X
:PRINT1: JSR :T40PUT:
 INX
 LDA :DATA100:,X
 CMP #$00
 BNE :PRINT1:
 LDX #$00
 JMP :MENU:
:DATA100:
 %10
 "O"
 "R"
 "A"
 "O"
 " "
 "T"
 "E"
 "R"
 "M"
 "I"
 "N"
 "A"
 "L"
 " "
 "V"
 "1"
 "."
 "0"
 %10
 %13
 %10
 %13
 "O"
 "D"
 "A"
 "B"
 "E"
 "R"
 "I"
 " "
 "M"
 "O"
 "D"
 %10
 %13
 %10
 %13
 "1"
 "."
 " "
 "W"
 "I"
 "F"
 "I"
 " "
 "M"
 "O"
 "D"
 "E"
 "M"
 %10
 %13
 "2"
 "."
 " "
 "R"
 "S"
 "2"
 "3"
 "2"
 $00
:END DATA100:

:MENU: JSR :CLEARBUTTON:
 JSR $E5B0
 BEQ :MENU:

:1CHECK: CMP #$31
 BEQ :1:
:2CHECK: CMP #$32
 BEQ :2:
 JMP :MENU:

:1: JSR :CLS:
 JSR :CHR:
 LDA :DATA101:,X
:PRINT2: JSR :T40PUT:
 INX
 LDA :DATA101:,X
 CMP #$00
 BNE :PRINT2:
 JSR :HELP:
 LDX #$00
 JSR :4800:
 JMP :LOOP:
:DATA101:
 %10
 "W"
 "I"
 "F"
 "I"
 " "
 "M"
 "O"
 "D"
 "E"
 "M"
 " "
 "M"
 "O"
 "D"
 %10
 %13
 %10
 %13
 $00
:END DATA101:

:2: JSR :CLS:
 JSR :CHR:
 LDA :DATA102:,X
:PRINT3: JSR :T40PUT:
 INX
 LDA :DATA102:,X
 CMP #$00
 BNE :PRINT3:
 LDX #$00
 JMP :MENU2:
:DATA102:
 %10
 "R"
 "S"
 "2"
 "3"
 "2"
 " "
 "M"
 "O"
 "D"
 %10
 %13
 "O"
 "D"
 "A"
 "B"
 "E"
 "R"
 "I"
 " "
 "B"
 "R"
 "Z"
 "I"
 "N"
 "U"
 %10
 %13
 "1"
 "."
 " "
 "3"
 "0"
 "0"
 %10
 %13
 "2"
 "."
 " "
 "2"
 "4"
 "0"
 "0"
 %10
 %13
 "3"
 "."
 " "
 "4"
 "8"
 "0"
 "0"
 %10
 %13
 $00
:END DATA102:
 JMP :MENU:

:MENU2: JSR :CLEARBUTTON:
 JSR $E5B0
 BEQ :MENU2:

:1ACHECK: CMP #$31
 BEQ :1A:
 JMP :2ACHECK:

:1A: JSR :CLS:
 JSR :CHR:
 LDA :DATA101A:,X
:PRINT1A: JSR :T40PUT:
 INX
 LDA :DATA101A:,X
 CMP #$00
 BNE :PRINT1A:
 JSR :HELP:
 LDX #$00
 JSR :300:
 JMP :LOOP:
:DATA101A:
 %10
 "R"
 "S"
 "2"
 "3"
 "2"
 " "
 "M"
 "O"
 "D"
 %10
 %13
 "B"
 "R"
 "Z"
 "I"
 "N"
 "A"
 " "
 "3"
 "0"
 "0"
 %10
 %13
 %10
 %13
 $00
:END DATA101A:

:2ACHECK: CMP #$32
 BEQ :2A:
 JMP :3ACHECK:

:2A: JSR :CLS:
 JSR :CHR:
 LDA :DATA102A:,X
:PRINT2A: JSR :T40PUT:
 INX
 LDA :DATA102A:,X
 CMP #$00
 BNE :PRINT2A:
 JSR :HELP:
 LDX #$00
 JSR :2400:
 JMP :LOOP:
:DATA102A:
 %10
 "R"
 "S"
 "2"
 "3"
 "2"
 " "
 "M"
 "O"
 "D"
 %10
 %13
 "B"
 "R"
 "Z"
 "I"
 "N"
 "A"
 " "
 "2"
 "4"
 "0"
 "0"
 %10
 %13
 %10
 %13
 $00
:END DATA102A:

:3ACHECK: CMP #$33
 BEQ :3A:
 JMP :MENU2:

:3A: JSR :CLS:
 JSR :CHR:
 LDA :DATA103A:,X
:PRINT3A: JSR :T40PUT:
 INX
 LDA :DATA103A:,X
 CMP #$00
 BNE :PRINT3A:
 JSR :HELP:
 LDX #$00
 JSR :4800:
 JMP :LOOP:
:DATA103A:
 %10
 "R"
 "S"
 "2"
 "3"
 "2"
 " "
 "M"
 "O"
 "D"
 %10
 %13
 "B"
 "R"
 "Z"
 "I"
 "N"
 "A"
 " "
 "4"
 "8"
 "0"
 "0"
 %10
 %13
 %10
 %13
 $00
:END DATA103A:

:LOOP: JSR :FLOW:
 JSR $E5B0
 BEQ :RECEIVEJMP:
 JSR :DELAY:
 JSR :DELAY:
 JSR :KEYBOARDSTART:
:RECEIVEJMP: JSR :RECEIVE:
 JSR :CLEARBUTTON:
 JMP :LOOP:
:CLEARSCREENAFTERTYPE: LDA #$0C
 JSR :T40PUT:
 LDA #$00
 STA $FA
 JMP :LOOP:
:FLOW: LDA :T40QST:+1 ; queue depth -> DTR (stop the sender when it gets full)
 SEC
 SBC :T40QLD:+1
 BCS :FL0:
 ADC #$50
:FL0: CMP #$14
 LDA #$0B
 BCC :FL1:
 LDA #$0A
:FL1: STA $B000
 LDA $A800
 AND #$08
 BEQ :FL2:
 JSR :T40PUSH:
:FL2: RTS
:KEYBOARDSTART: LDY #$0A
 STY $B000
 TAX
 JSR :KCHK:
 JSR :SHIFTCHECK:
 BEQ :SYMBOLSPEC:
 TXA
 CMP #$11
 BEQ :CLEARSCREENAFTERTYPE:
:BACKSP: CMP #$1F
 BNE :RESTART:
:BACKSEND: LDA #$08
 JMP :PRINTCOMBO:
:RESTARTJMP: JMP $0400
:LOOPJMP: JMP :LOOP:
:RESTART: CMP #$14
 BEQ :RESTARTJMP:
 JMP :KEYX:
:SHIFTCHECK: LDA $87FB
 AND #$20
 RTS
:SYMBOLSPEC: TXA
 CMP #$2C
 BCS :SYMBOLSPECCHK:
 JMP :SYMBOLS:
:SYMBOLSPECCHK: CMP #$30
 BCS :SYMBOLS:
 ADC #$10
 JMP :PRINTCOMBO:
:SYMBOLS: CMP #$41
 BCS :UPPERCASE:
 SBC #$0F
 JMP :PRINTCOMBO:
:UPPERCASE: CMP #$5B
 BCC :LOOPJMP:
 SBC #$20
 JMP :PRINTCOMBO:
:RECEIVE: LDA $A800 ; character waiting in the 6551? then queue it
 AND #$08
 BEQ :RXQ:
 JSR :T40PUSH:
:RXQ: LDA :T40QLD:+1 ; queue empty?
 CMP :T40QST:+1
 BEQ :RXIDLE:
 LDA #$00
 STA :T40IDLE:
:T40QLD: LDA $07B0 ; take oldest queued character
 INC :T40QLD:+1
 BNE :RX1:
 PHA
 LDA #$B0
 STA :T40QLD:+1
 PLA
:RX1: JMP :T40PUT:
:RXIDLE: LDA :T40CURON: ; nothing to do for a while -> show the block cursor
 BNE :RXEND:
 INC :T40IDLE:
 LDA :T40IDLE:
 CMP #$20
 BCC :RXEND:
 JSR :T40CUR:
 LDA #$01
 STA :T40CURON:
:RXEND: RTS
:300: PHA
 LDA #$16
 STA $B800
 STA :T40BAUD:
 JMP :SERIALSETUP:
:2400: PHA
 LDA #$1A
 STA $B800
 STA :T40BAUD:
 JMP :SERIALSETUP:
:4800: PHA
 LDA #$1C
 STA $B800
 STA :T40BAUD:
 JMP :SERIALSETUP:
:SERIALSETUP: LDA #$00
 STA $A800
 LDA #$0B
 STA $B000
 JSR :STATUS:
 JSR :WAITREL:
 JSR :FLUSH:
 PLA
 RTS
:CLS: LDA #%12
 JMP :T40PUT:
:CHR: LDA #%12
 JSR :T40PUT:
 LDX #$00
 RTS
:CLEARBUTTON: LDA #$00
 STA $FA
 RTS
:PRINT: PHA
 LDA #$10
:PRINTLOOP: BIT $A800
 BEQ :PRINTLOOP:
 PLA
 STA $A000
 JMP :CLEARBUTTON:
:DELAY: JSR $E7B7
 JSR $E7B7
 JSR $E7B7
 JSR $E7B7
 JSR $E7B7
 JSR $E7B7
 JSR $E7B7
 RTS
:PRINTCOMBO: JSR :PRINT:
 JSR :DELAY:
 JSR :DELAY:
 JSR :DELAY:
 JSR :DELAY:
 JMP :LOOP:
:CODEEND:

:START ADDRESS: $0800
;============================================================
; ORAO 40-COLUMN TEXT ENGINE v2 (fast, with receive queue)
; 40 columns x 32 rows, cell 6x8 pixels, video RAM $6000-$7FFF
; zero page $40-$43 used
;============================================================
:T40PUT: STA :T40CH:
 TXA
 PHA
 TYA
 PHA
 LDA :T40CURON:
 BEQ :T40NC:
 JSR :T40CUR:
 LDA #$00
 STA :T40CURON:
:T40NC: LDX :T40AS:
 BEQ :T40NA:
 LDA :T40CH:
 JSR :ANSI:
 JMP :T40END:
:T40NA: LDA :T40CH:
 CMP #$20
 BCC :T40CTRL:
 CMP #$80
 BCS :T40END:
 JSR :T40DRAW:
 INC :T40X:
 LDA :T40X:
 CMP #$28
 BCC :T40END:
 LDA #$00
 STA :T40X:
 JSR :T40LF:
:T40END: PLA
 TAY
 PLA
 TAX
 RTS
:T40CTRL: CMP #$0D
 BNE :T40C1:
 LDA #$00
 STA :T40X:
 BEQ :T40END:
:T40C1: CMP #$0A
 BNE :T40C2:
 JSR :T40LF:
 JMP :T40END:
:T40C2: CMP #$08
 BNE :T40C3:
 LDA :T40X:
 BEQ :T40END:
 DEC :T40X:
 JSR :BSE:
 JMP :T40END:
:T40C3: CMP #$0C
 BNE :T40C4:
 JSR :T40CLS:
 JMP :T40END:
:T40C4: CMP #$07
 BNE :T40C5:
 JSR :T40BEEP:
 JMP :T40END:
:T40C5: CMP #$1B
 BNE :T40END:
 LDA #$01
 STA :T40AS:
 JMP :T40END:

; store the character just read from the 6551 into the receive queue
:T40PUSH: LDA $A000
:T40QST: STA $07B0
 INC :T40QST:+1
 BNE :T40PX:
 LDA #$B0
 STA :T40QST:+1
:T40PX: RTS

; draw character :T40CH: at (:T40X:,:T40Y:)
:T40DRAW: LDA :T40CH:
 SEC
 SBC #$20
 STA $42
 LDA #$00
 STA $43
 ASL $42
 ROL $43
 ASL $42
 ROL $43
 ASL $42
 ROL $43
 LDA $42
 STA :T40G0:+1
 STA :T40G1:+1
 STA :T40G2:+1
 STA :T40G3:+1
 LDA $43
 CLC
 ADC #$0B
 STA :T40G0:+2
 STA :T40G1:+2
 STA :T40G2:+2
 STA :T40G3:+2
 LDA #$00
 STA $40
 LDA :T40Y:
 CLC
 ADC #$60
 STA $41
 LDA :T40X:
 ASL
 CLC
 ADC :T40X:
 LSR
 LSR
 CLC
 ADC :T40XO:
 TAY
 LDX #$00
 LDA :T40X:
 AND #$03
 BNE :D1:
 JMP :T40P0:
:D1: CMP #$01
 BNE :D2:
 JMP :T40P1:
:D2: CMP #$02
 BNE :T40P3:
 JMP :T40P2:

; ---- x mod 4 = 3: cell = bits 2-7 of one byte
:T40P3:
 LDA $A800
 AND #$08
 BEQ :P3N:
 JSR :T40PUSH:
:P3N:
:T40G3: LDA $0B00,X
 EOR :T40INV:
 AND #$7E
 ASL
 STA :T40LO:
 LDA ($40),Y
 AND #$03
 ORA :T40LO:
 STA ($40),Y
 TYA
 CLC
 ADC #$20
 TAY
 INX
 CPX #$08
 BNE :T40P3:
 RTS

; ---- x mod 4 = 0: cell = bits 0-5 of one byte
:T40P0:
 LDA $A800
 AND #$08
 BEQ :P0N:
 JSR :T40PUSH:
:P0N:
:T40G0: LDA $0B00,X
 EOR :T40INV:
 LSR
 STA :T40LO:
 LDA ($40),Y
 AND #$C0
 ORA :T40LO:
 STA ($40),Y
 TYA
 CLC
 ADC #$20
 TAY
 INX
 CPX #$08
 BNE :T40P0:
 RTS

; ---- x mod 4 = 1: bits 6-7 of byte, bits 0-3 of next byte
:T40P1:
 LDA $A800
 AND #$08
 BEQ :P1N:
 JSR :T40PUSH:
:P1N:
:T40G1: LDA $0B00,X
 EOR :T40INV:
 STA :T40T:
 AND #$06
 ASL
 ASL
 ASL
 ASL
 ASL
 STA :T40LO:
 LDA ($40),Y
 AND #$3F
 ORA :T40LO:
 STA ($40),Y
 INY
 LDA :T40T:
 AND #$78
 LSR
 LSR
 LSR
 STA :T40HI:
 LDA ($40),Y
 AND #$F0
 ORA :T40HI:
 STA ($40),Y
 TYA
 CLC
 ADC #$1F
 TAY
 INX
 CPX #$08
 BNE :T40P1:
 RTS

; ---- x mod 4 = 2: bits 4-7 of byte, bits 0-1 of next byte
:T40P2:
 LDA $A800
 AND #$08
 BEQ :P2N:
 JSR :T40PUSH:
:P2N:
:T40G2: LDA $0B00,X
 EOR :T40INV:
 STA :T40T:
 AND #$1E
 ASL
 ASL
 ASL
 STA :T40LO:
 LDA ($40),Y
 AND #$0F
 ORA :T40LO:
 STA ($40),Y
 INY
 LDA :T40T:
 AND #$60
 LSR
 LSR
 LSR
 LSR
 LSR
 STA :T40HI:
 LDA ($40),Y
 AND #$FC
 ORA :T40HI:
 STA ($40),Y
 TYA
 CLC
 ADC #$1F
 TAY
 INX
 CPX #$08
 BNE :T40P2:
 RTS

; ---- LINE FEED (scrolls at the bottom) ----
:T40LF: INC :T40Y:
 LDA :T40Y:
 CMP #$1C
 BCC :T40LFD:
 LDA #$1B
 STA :T40Y:
 JSR :T40SCROLL:
:T40LFD: RTS

; ---- SCROLL UP ONE TEXT ROW (8 bytes per pass, polls the 6551) ----
:T40SCROLL: LDA #$64
 STA $42
:T40SP: LDA $42
 STA :X40D0:+2
 STA :X40D1:+2
 STA :X40D2:+2
 STA :X40D3:+2
 STA :X40D4:+2
 STA :X40D5:+2
 STA :X40D6:+2
 STA :X40D7:+2
 CLC
 ADC #$01
 STA :X40S0:+2
 STA :X40S1:+2
 STA :X40S2:+2
 STA :X40S3:+2
 STA :X40S4:+2
 STA :X40S5:+2
 STA :X40S6:+2
 STA :X40S7:+2
 LDY #$00
:T40SY:
:X40S0: LDA $6100,Y
:X40D0: STA $6000,Y
:X40S1: LDA $6101,Y
:X40D1: STA $6001,Y
:X40S2: LDA $6102,Y
:X40D2: STA $6002,Y
:X40S3: LDA $6103,Y
:X40D3: STA $6003,Y
:X40S4: LDA $6104,Y
:X40D4: STA $6004,Y
:X40S5: LDA $6105,Y
:X40D5: STA $6005,Y
:X40S6: LDA $6106,Y
:X40D6: STA $6006,Y
:X40S7: LDA $6107,Y
:X40D7: STA $6007,Y
 LDA $A800
 AND #$08
 BEQ :SQ:
 JSR :T40PUSH:
:SQ:
 TYA
 CLC
 ADC #$08
 TAY
 BNE :T40SY:
 INC $42
 LDA $42
 CMP #$7B
 BEQ :T40SD:
 JMP :T40SP:
:T40SD: LDY #$00
:T40SZ:
 LDA $A800
 AND #$08
 BEQ :SZQ:
 JSR :T40PUSH:
:SZQ:
 LDA #$00
 STA $7B00,Y
 STA $7B01,Y
 STA $7B02,Y
 STA $7B03,Y
 INY
 INY
 INY
 INY
 BNE :T40SZ:
 RTS

; ---- CLEAR SCREEN AND HOME CURSOR (polls the 6551) ----
:T40CLS: LDA #$00
 STA $40
 STA :T40X:
 STA :T40AS:
 STA :T40INV:
 TAY
 LDA #$04
 STA :T40Y:
 LDA #$80
 STA :T40CLE:
 LDA #$60
 LDX :T40BAR:
 BEQ :CLF:
 LDA #$7C
 STA :T40CLE:
 LDA #$64
:CLF: STA $41
:T40CL2:
 LDA $A800
 AND #$08
 BEQ :CLQ:
 JSR :T40PUSH:
:CLQ:
 LDA #$00
 STA ($40),Y
 INY
 STA ($40),Y
 INY
 STA ($40),Y
 INY
 STA ($40),Y
 INY
 BNE :T40CL2:
 INC $41
 LDA $41
 CMP :T40CLE:
 BNE :T40CL2:
 RTS


:T40X:
 $00
:T40BAR:
 $00
:T40MUTE:
 $00
:T40XO:
 $01
:T40BAUD:
 $00
:T40SI:
 $00
:T40SB:
 $00
:T40CURON:
 $00
:T40IDLE:
 $00
:T40Y:
 $00
:T40CH:
 $00
:T40T:
 $00
:T40LO:
 $00
:T40HI:
 $00
:T40CLE:
 $00

:START ADDRESS: $0B00
:T40FONT20:
; $20 space
$00
$00
$00
$00
$00
$00
$00
$00
; $21 !
$10
$10
$10
$10
$10
$00
$10
$00
; $22 "
$28
$28
$00
$00
$00
$00
$00
$00
; $23 #
$28
$28
$7C
$28
$7C
$28
$28
$00
; $24 $
$10
$78
$14
$38
$50
$3C
$10
$00
; $25 %
$4C
$2C
$20
$10
$08
$34
$64
$00
; $26 &
$18
$24
$14
$08
$54
$24
$58
$00
; $27 '
$10
$10
$08
$00
$00
$00
$00
$00
; $28 (
$20
$10
$08
$08
$08
$10
$20
$00
; $29 )
$08
$10
$20
$20
$20
$10
$08
$00
; $2A *
$00
$10
$54
$38
$54
$10
$00
$00
; $2B +
$00
$10
$10
$7C
$10
$10
$00
$00
; $2C ,
$00
$00
$00
$00
$00
$18
$10
$08
; $2D -
$00
$00
$00
$7C
$00
$00
$00
$00
; $2E .
$00
$00
$00
$00
$00
$18
$18
$00
; $2F /
$40
$20
$20
$10
$08
$08
$04
$00
; $30 0
$38
$44
$64
$54
$4C
$44
$38
$00
; $31 1
$10
$18
$10
$10
$10
$10
$38
$00
; $32 2
$38
$44
$40
$20
$10
$08
$7C
$00
; $33 3
$7C
$20
$10
$20
$40
$44
$38
$00
; $34 4
$20
$30
$28
$24
$7C
$20
$20
$00
; $35 5
$7C
$04
$3C
$40
$40
$44
$38
$00
; $36 6
$30
$08
$04
$3C
$44
$44
$38
$00
; $37 7
$7C
$40
$20
$10
$08
$08
$08
$00
; $38 8
$38
$44
$44
$38
$44
$44
$38
$00
; $39 9
$38
$44
$44
$78
$40
$20
$18
$00
; $3A :
$00
$00
$18
$18
$00
$18
$18
$00
; $3B ;
$00
$00
$18
$18
$00
$18
$10
$08
; $3C <
$20
$10
$08
$04
$08
$10
$20
$00
; $3D =
$00
$00
$7C
$00
$7C
$00
$00
$00
; $3E >
$08
$10
$20
$40
$20
$10
$08
$00
; $3F ?
$38
$44
$40
$20
$10
$00
$10
$00
:END T40FONT20:


:START ADDRESS: $0C00
:DATA2:
 $38
 $44
 $74
 $54
 $74
 $04
 $78
 $00
 $38
 $44
 $44
 $7C
 $44
 $44
 $44
 $00
 $3C
 $48
 $48
 $38
 $48
 $48
 $3C
 $00
 $38
 $44
 $04
 $04
 $04
 $44
 $38
 $00
 $3C
 $48
 $48
 $48
 $48
 $48
 $3C
 $00
 $7C
 $04
 $04
 $1C
 $04
 $04
 $7C
 $00
 $7C
 $04
 $04
 $1C
 $04
 $04
 $04
 $00
 $38
 $44
 $04
 $04
 $74
 $44
 $78
 $00
 $44
 $44
 $44
 $7C
 $44
 $44
 $44
 $00
 $38
 $10
 $10
 $10
 $10
 $10
 $38
 $00
 $70
 $20
 $20
 $20
 $20
 $24
 $18
 $00
 $44
 $24
 $14
 $0C
 $14
 $24
 $44
 $00
 $04
 $04
 $04
 $04
 $04
 $04
 $7C
 $00
 $44
 $6C
 $54
 $54
 $44
 $44
 $44
 $00
 $44
 $44
 $4C
 $54
 $64
 $44
 $44
 $00
 $38
 $44
 $44
 $44
 $44
 $44
 $38
 $00
 $3C
 $44
 $44
 $3C
 $04
 $04
 $04
 $00
 $38
 $44
 $44
 $44
 $54
 $24
 $58
 $00
 $3C
 $44
 $44
 $3C
 $14
 $24
 $44
 $00
 $38
 $44
 $08
 $10
 $20
 $44
 $38
 $00
 $7C
 $10
 $10
 $10
 $10
 $10
 $10
 $00
 $44
 $44
 $44
 $44
 $44
 $44
 $38
 $00
 $44
 $44
 $44
 $44
 $44
 $28
 $10
 $00
 $44
 $44
 $44
 $54
 $54
 $54
 $28
 $00
 $44
 $44
 $28
 $10
 $28
 $44
 $44
 $00
 $44
 $44
 $44
 $28
 $10
 $10
 $10
 $00
 $7C
 $40
 $20
 $10
 $08
 $04
 $7C
 $00
 $06
 $02
 $02
 $02
 $02
 $02
 $02
 $06
 $00
 $02
 $04
 $08
 $10
 $20
 $40
 $00
 $60
 $40
 $40
 $40
 $40
 $40
 $40
 $60
 $10
 $28
 $44
 $00
 $00
 $00
 $00
 $00
 $38
 $44
 $74
 $54
 $74
 $04
 $78
 $00
 $06
 $02
 $02
 $02
 $02
 $02
 $02
 $06
 $00
 $00
 $18
 $20
 $38
 $24
 $38
 $00
 $00
 $04
 $04
 $1C
 $24
 $24
 $1C
 $00
 $00
 $00
 $38
 $04
 $04
 $04
 $38
 $00
 $00
 $20
 $20
 $38
 $24
 $24
 $38
 $00
 $00
 $00
 $18
 $24
 $1C
 $04
 $18
 $00
 $00
 $10
 $28
 $08
 $1C
 $08
 $08
 $08
 $00
 $00
 $38
 $24
 $24
 $38
 $20
 $18
 $00
 $04
 $04
 $1C
 $24
 $24
 $24
 $00
 $00
 $10
 $00
 $18
 $10
 $10
 $38
 $00
 $00
 $10
 $00
 $18
 $10
 $10
 $14
 $08
 $00
 $04
 $04
 $14
 $0C
 $14
 $24
 $00
 $00
 $18
 $10
 $10
 $10
 $10
 $38
 $00
 $00
 $00
 $2C
 $54
 $54
 $54
 $54
 $00
 $00
 $00
 $1C
 $24
 $24
 $24
 $24
 $00
 $00
 $00
 $18
 $24
 $24
 $24
 $18
 $00
 $00
 $00
 $1C
 $24
 $24
 $1C
 $04
 $04
 $00
 $00
 $1C
 $12
 $12
 $1C
 $10
 $78
 $00
 $00
 $34
 $0C
 $04
 $04
 $04
 $00
 $00
 $00
 $38
 $04
 $18
 $20
 $1C
 $00
 $00
 $10
 $38
 $10
 $10
 $10
 $20
 $00
 $00
 $00
 $24
 $24
 $24
 $24
 $38
 $00
 $00
 $00
 $44
 $44
 $44
 $28
 $10
 $00
 $00
 $00
 $44
 $44
 $54
 $54
 $28
 $00
 $00
 $00
 $44
 $28
 $10
 $28
 $44
 $00
 $00
 $00
 $24
 $24
 $24
 $38
 $20
 $18
 $00
 $00
 $3C
 $20
 $10
 $08
 $3C
 $00
 $10
 $08
 $08
 $04
 $08
 $08
 $10
 $00
 $08
 $08
 $08
 $08
 $08
 $08
 $08
 $00
 $08
 $10
 $10
 $20
 $10
 $10
 $08
 $00
 $00
 $00
 $24
 $1A
 $00
 $00
 $00
 $00
 $00
 $00
 $00
 $00
 $00
 $00
 $00
 $00
:END DATA2:

:START ADDRESS: $0E00
; ---- STATUS LINE (text row 31): white bar, black letters ----
:STATUS: LDA :T40X:
 PHA
 LDA :T40Y:
 PHA
 LDA #$01
 STA :T40BAR:
 LDA #$02
 STA :T40Y:
 LDA #$00
 STA :T40XO:
 LDY #$00
:STC:
 LDA $A800
 AND #$08
 BEQ :STCQ:
 JSR :T40PUSH:
:STCQ:
 LDA #$00
 STA $6200,Y
 STA $6201,Y
 STA $6202,Y
 STA $6203,Y
 INY
 INY
 INY
 INY
 BNE :STC:
 STA :T40SI:
:STL: LDX :T40SI:
 LDA :STTXT:,X
 STA :T40CH:
 STX :T40X:
 JSR :T40DRAW:
 INC :T40SI:
 LDA :T40SI:
 CMP #$12
 BNE :STL:
 LDA :T40BAUD:
 SEC
 SBC #$16
 ASL
 STA :T40SB:
 LDA #$00
 STA :T40SI:
 LDA #$02
 STA :T40XO:
:STR: LDA :T40SB:
 CLC
 ADC :T40SI:
 TAX
 LDA :STBAUD:,X
 STA :T40CH:
 LDA :T40SI:
 CLC
 ADC #$24
 STA :T40X:
 JSR :T40DRAW:
 INC :T40SI:
 LDA :T40SI:
 CMP #$04
 BNE :STR:
 LDA #$01
 STA :T40XO:
 LDY #$00
:STI:
 LDA $A800
 AND #$08
 BEQ :STIQ:
 JSR :T40PUSH:
:STIQ:
 LDA $6200,Y
 EOR #$FF
 STA $6200,Y
 LDA $6201,Y
 EOR #$FF
 STA $6201,Y
 LDA $6202,Y
 EOR #$FF
 STA $6202,Y
 LDA $6203,Y
 EOR #$FF
 STA $6203,Y
 INY
 INY
 INY
 INY
 BNE :STI:
 LDA #$FF
:STW:
 STA $7D00,Y
 INY
 BNE :STW:
 LDY #$E0
:STH:
 STA $6100,Y
 STA $7C00,Y
 INY
 BNE :STH:
 JSR :WTXT:
 JSR :BIND:
 PLA
 STA :T40Y:
 PLA
 STA :T40X:
 RTS

; ---- wait until the menu key is released, so it is not sent to the modem ----
:WAITREL: JSR :CLEARBUTTON:
 LDA $A800
 AND #$08
 BEQ :WRQ:
 JSR :T40PUSH:
:WRQ: JSR $E5B0
 BNE :WAITREL:
 RTS

; ---- after (re)configuring the 6551: throw away line noise, empty the queue ----
:FLUSH: LDA #$06
 STA :T40T:
 LDA #$20
 STA :T40HI:
:FLU1: JSR :DELAY:
 LDA $A800
 AND #$08
 BEQ :FLU2:
 LDA $A000
 LDA #$06
 STA :T40T:
:FLU2: DEC :T40HI:
 BEQ :FLU3:
 DEC :T40T:
 BNE :FLU1:
:FLU3: LDA #$B0
 STA :T40QST:+1
 STA :T40QLD:+1
 LDA #$00
 STA :T40IDLE:
 RTS
:STTXT:
 "O"
 "R"
 "A"
 "O"
 " "
 "T"
 "e"
 "r"
 "m"
 "i"
 "n"
 "a"
 "l"
 " "
 "v"
 "1"
 "."
 "0"
:STBAUD:
 " "
 "3"
 "0"
 "0"
 " "
 " "
 " "
 " "
 "2"
 "4"
 "0"
 "0"
 "4"
 "8"
 "0"
 "0"


; ---- BELL: ~1 kHz, ~45 ms, keeps polling the 6551 so no characters are lost ----
:T40BEEP: LDA :T40MUTE:
 BNE :BPX:
 LDY #$60
:BP1: LDA $8800
 LDA $A800
 AND #$08
 BEQ :BQ:
 JSR :T40PUSH:
:BQ:
 LDX #$5A
:BP2: DEX
 BNE :BP2:
 DEY
 BNE :BP1:
:BPX: RTS

; ---- PF2: bell on/off (a beep confirms "on") ----
:BELLTOG: LDA :T40MUTE:
 EOR #$01
 STA :T40MUTE:
 JSR :BIND:
 LDA :T40MUTE:
 BNE :BT1:
 JSR :T40BEEP:
:BT1: JSR :WAITREL:
 LDA #$00
 STA $FA
 JMP :LOOP:

; ---- XOR A BLOCK CURSOR (6x8) AT (:T40X:,:T40Y:) ----
:T40CUR: LDA #$00
 STA $40
 LDA :T40Y:
 CLC
 ADC #$60
 STA $41
 LDA :T40X:
 ASL
 CLC
 ADC :T40X:
 LSR
 LSR
 CLC
 ADC :T40XO:
 TAY
 LDA :T40X:
 AND #$03
 TAX
 LDA :T40CM0:,X
 STA :T40T:
 LDA :T40CM1:,X
 STA :T40HI:
 LDX #$08
:T40CU1: LDA ($40),Y
 EOR :T40T:
 STA ($40),Y
 LDA :T40HI:
 BEQ :T40CU2:
 INY
 LDA ($40),Y
 EOR :T40HI:
 STA ($40),Y
 DEY
:T40CU2: TYA
 CLC
 ADC #$20
 TAY
 DEX
 BNE :T40CU1:
 RTS

:T40CM0:
 $3F
 $C0
 $F0
 $FC
:T40CM1:
 $00
 $0F
 $03
 $00

;==================== ANSI / VT100 SUBSET ====================
; ESC[ A B C D G H f J K m n s u , ESC 7 8 c , ESC( ESC)
:ANSI: LDA :T40AS:
 CMP #$01
 BEQ :AN1:
 CMP #$03
 BEQ :AN3:
 LDA :T40CH:
 CMP #$1B
 BEQ :ANESC:
 CMP #$20
 BCC :ANRET:
 CMP #$40
 BCC :ANLOW:
 JMP :ANFINAL:
:ANLOW: CMP #$30
 BCC :ANRET:
 CMP #$3A
 BCC :ANDIG:
 BEQ :ANRET:
 CMP #$3B
 BEQ :ANSEMI:
 LDA #$01
 STA :T40PRIV:
:ANRET: RTS
:ANESC: LDA #$01
 STA :T40AS:
 RTS
:AN3: LDA #$00
 STA :T40AS:
 RTS
:ANSEMI: LDA :T40PIDX:
 CMP #$03
 BCS :ANRET:
 INC :T40PIDX:
 RTS
:ANDIG: SEC
 SBC #$30
 STA :T40TMP:
 LDX :T40PIDX:
 LDA :ANP1:,X
 CMP #$19
 BCS :ANRET:
 ASL
 STA :T40TM2:
 ASL
 ASL
 CLC
 ADC :T40TM2:
 CLC
 ADC :T40TMP:
 STA :ANP1:,X
 RTS
:AN1: LDA :T40CH:
 LDX #$00
 STX :T40AS:
 CMP #$5B
 BNE :AN1A:
 LDA #$02
 STA :T40AS:
 LDA #$00
 STA :ANP1:
 STA :ANP1:+1
 STA :ANP1:+2
 STA :ANP1:+3
 STA :T40PIDX:
 STA :T40PRIV:
 RTS
:AN1A: CMP #$37
 BEQ :ANSAVE:
 CMP #$38
 BEQ :ANREST:
 CMP #$63
 BEQ :ANRIS:
 CMP #$28
 BEQ :AN1C:
 CMP #$29
 BNE :ANRET:
:AN1C: LDA #$03
 STA :T40AS:
 RTS
:ANRIS: LDA #$00
 STA :T40INV:
 JMP :ED2:
:ANFINAL: LDX #$00
 STX :T40AS:
 LDX :T40PRIV:
 BNE :ANRET:
 LDX #$0D
:ANF1: CMP :ANCMD:,X
 BEQ :ANGO:
 DEX
 BNE :ANF1:
 RTS
:ANGO: LDA :ANHI:,X
 PHA
 LDA :ANLO:,X
 PHA
 RTS
:ANCMD: $00
 $41
 $42
 $43
 $44
 $47
 $48
 $66
 $4A
 $4B
 $6D
 $6E
 $73
 $75
:ANLO: $00
 $E6 ; <:CUU:-1
 $FF ; <:CUD:-1
 $12 ; <:CUF:-1
 $25 ; <:CUB:-1
 $3A ; <:CHA:-1
 $4A ; <:CUP:-1
 $4A ; <:CUP:-1
 $F3 ; <:ED:-1
 $54 ; <:EL:-1
 $84 ; <:SGR:-1
 $AD ; <:DSR:-1
 $6D ; <:ANSAVE:-1
 $7A ; <:ANREST:-1
:ANHI: $00
 $10 ; >:CUU:-1
 $10 ; >:CUD:-1
 $11 ; >:CUF:-1
 $11 ; >:CUB:-1
 $11 ; >:CHA:-1
 $11 ; >:CUP:-1
 $11 ; >:CUP:-1
 $11 ; >:ED:-1
 $12 ; >:EL:-1
 $12 ; >:SGR:-1
 $12 ; >:DSR:-1
 $11 ; >:ANSAVE:-1
 $11 ; >:ANREST:-1

:GETN: LDA :ANP1:
 BNE :GN1:
 LDA #$01
:GN1: RTS
:CUU: JSR :GETN:
 STA :T40TMP:
 LDA :T40Y:
 SEC
 SBC :T40TMP:
 BCC :CU1:
 CMP #$04
 BCS :CU2:
:CU1: LDA #$04
:CU2: STA :T40Y:
 RTS
:CUD: JSR :GETN:
 CLC
 ADC :T40Y:
 BCS :CD1:
 CMP #$1C
 BCC :CD2:
:CD1: LDA #$1B
:CD2: STA :T40Y:
 RTS
:CUF: JSR :GETN:
 CLC
 ADC :T40X:
 BCS :CF1:
 CMP #$28
 BCC :CF2:
:CF1: LDA #$27
:CF2: STA :T40X:
 RTS
:CUB: JSR :GETN:
 STA :T40TMP:
 LDA :T40X:
 SEC
 SBC :T40TMP:
 BCS :CB1:
 LDA #$00
:CB1: STA :T40X:
 RTS
:CHA: JSR :GETN:
 SEC
 SBC #$01
 CMP #$28
 BCC :CH1:
 LDA #$27
:CH1: STA :T40X:
 RTS
:CUP: JSR :GETN:
 CLC
 ADC #$03
 CMP #$1C
 BCC :CP1:
 LDA #$1B
:CP1: STA :T40Y:
 LDA :ANP1:+1
 BNE :CP2:
 LDA #$01
:CP2: SEC
 SBC #$01
 CMP #$28
 BCC :CP3:
 LDA #$27
:CP3: STA :T40X:
 RTS
:ANSAVE: LDA :T40X:
 STA :T40SVX:
 LDA :T40Y:
 STA :T40SVY:
 RTS
:ANREST: LDA :T40SVX:
 STA :T40X:
 LDA :T40SVY:
 STA :T40Y:
 RTS
; ---- clear helpers ----
:CLRPAGE: STA $41
 LDA #$00
 STA $40
 TAY
:CLP1:
 LDA $A800
 AND #$08
 BEQ :CLPQ:
 JSR :T40PUSH:
:CLPQ:
 LDA #$00
 STA ($40),Y
 INY
 STA ($40),Y
 INY
 STA ($40),Y
 INY
 STA ($40),Y
 INY
 BNE :CLP1:
 RTS
:CLRROWS: LDA :T40R1:
 CMP :T40R0:
 BCC :CRD:
 LDA :T40R0:
 CLC
 ADC #$60
 JSR :CLRPAGE:
 INC :T40R0:
 JMP :CLRROWS:
:CRD: RTS
:CLRCELLS: LDA :T40X:
 PHA
 LDA :T40INV:
 PHA
 LDA #$00
 STA :T40INV:
 LDA #$20
 STA :T40CH:
:CC1: LDA :T40CC1:
 CMP :T40CC0:
 BCC :CCD:
 LDA :T40CC0:
 STA :T40X:
 JSR :T40DRAW:
 INC :T40CC0:
 JMP :CC1:
:CCD: PLA
 STA :T40INV:
 PLA
 STA :T40X:
 RTS
:ED: LDA :ANP1:
 CMP #$02
 BCS :ED2:
 CMP #$01
 BEQ :ED1:
 LDA :T40X:
 STA :T40CC0:
 LDA #$27
 STA :T40CC1:
 JSR :CLRCELLS:
 LDA :T40Y:
 CLC
 ADC #$01
 STA :T40R0:
 LDA #$1B
 STA :T40R1:
 JMP :CLRROWS:
:ED1: LDA #$04
 STA :T40R0:
 LDA :T40Y:
 SEC
 SBC #$01
 STA :T40R1:
 JSR :CLRROWS:
 LDA #$00
 STA :T40CC0:
 LDA :T40X:
 STA :T40CC1:
 JMP :CLRCELLS:
:ED2: LDA #$04
 STA :T40R0:
 LDA #$1B
 STA :T40R1:
 JSR :CLRROWS:
 LDA #$00
 STA :T40X:
 LDA #$04
 STA :T40Y:
 RTS
:EL: LDA :ANP1:
 CMP #$02
 BCS :EL2:
 CMP #$01
 BEQ :EL1:
 LDA :T40X:
 STA :T40CC0:
 LDA #$27
 STA :T40CC1:
 JMP :CLRCELLS:
:EL1: LDA #$00
 STA :T40CC0:
 LDA :T40X:
 STA :T40CC1:
 JMP :CLRCELLS:
:EL2: LDA :T40Y:
 CLC
 ADC #$60
 JMP :CLRPAGE:
; ---- SGR: 0/27 normal, 7 reverse video, everything else ignored ----
:SGR: LDX #$00
:SG1: LDA :ANP1:,X
 BNE :SG2:
 STA :T40INV:
 BEQ :SG4:
:SG2: CMP #$1B
 BNE :SG3:
 LDA #$00
 STA :T40INV:
 BEQ :SG4:
:SG3: CMP #$07
 BNE :SG4:
 LDA #$7E
 STA :T40INV:
:SG4: INX
 CPX :T40PIDX:
 BEQ :SG1:
 BCC :SG1:
 RTS
; ---- DSR: ESC[6n -> reply ESC[row;colR ----
:DSR: LDA :ANP1:
 CMP #$06
 BNE :DSRX:
 LDA #$1B
 JSR :PRINT:
 LDA #$5B
 JSR :PRINT:
 LDA :T40Y:
 SEC
 SBC #$03
 JSR :PRNUM:
 LDA #$3B
 JSR :PRINT:
 LDA :T40X:
 CLC
 ADC #$01
 JSR :PRNUM:
 LDA #$52
 JMP :PRINT:
:DSRX: RTS
:PRNUM: LDX #$00
:PN1: CMP #$0A
 BCC :PN2:
 SBC #$0A
 INX
 BNE :PN1:
:PN2: STA :T40TMP:
 TXA
 BEQ :PN3:
 CLC
 ADC #$30
 JSR :PRINT:
:PN3: LDA :T40TMP:
 CLC
 ADC #$30
 JMP :PRINT:
:KEYX: CMP #$12
 BNE :KX1:
 JMP :BELLTOG:
:KX1: CMP #$13
 BNE :KX2:
 JSR :DISC0:
 LDA #$00
 STA $FA
 JMP :LOOP:
:KX2: JMP :PRINTCOMBO:
; ---- PF3: hang up. guard time, "+++", guard time, "ATH", CR, then show KRAJ VEZE ----
:DISC0: JSR :WAITREL:
 JSR :GUARD:
 LDX #$00
:DS1: LDA :DISCTXT:,X
 JSR :PRINT:
 INX
 CPX #$03
 BNE :DS1:
 JSR :GUARD:
 LDX #$03
:DS2: LDA :DISCTXT:,X
 JSR :PRINT:
 INX
 CPX #$07
 BNE :DS2:
 LDX #$00
:DS3: LDA :DISCMSG:,X
 JSR :T40PUT:
 INX
 LDA :DISCMSG:,X
 BNE :DS3:
 RTS
; ~1.1 s of silence, still servicing the 6551 so nothing is lost
:GUARD: LDA #$00
 STA :GCL:
 LDA #$04
 STA :GCH:
:GU1: JSR :FLOW:
 JSR :RECEIVE:
 LDX #$C0
:GU2: DEX
 BNE :GU2:
 DEC :GCL:
 BNE :GU1:
 DEC :GCH:
 BNE :GU1:
 RTS
:GCL: $00
:GCH: $00
:DISCTXT:
 "+"
 "+"
 "+"
 "A"
 "T"
 "H"
 %13
:DISCMSG:
 %13
 %10
 "K"
 "R"
 "A"
 "J"
 " "
 "V"
 "E"
 "Z"
 "E"
 %13
 %10
 $00
; ---- white row 29: "CTL+I imenik" at the left, black on white ----
:WTXT: LDA :T40X:
 PHA
 LDA :T40Y:
 PHA
 LDA :T40INV:
 PHA
 LDA #$1D
 STA :T40Y:
 LDA #$7E
 STA :T40INV:
 LDA #$00
 STA :T40XO:
 STA :WTI:
:WT1: LDX :WTI:
 LDA :WTTXT:,X
 STA :T40CH:
 STX :T40X:
 JSR :T40DRAW:
 INC :WTI:
 LDA :WTI:
 CMP #$0C
 BNE :WT1:
 LDA #$02
 STA :T40XO:
 LDA #$00
 STA :WTI:
:WT2: LDX :WTI:
 LDA :WTT2:,X
 STA :T40CH:
 TXA
 CLC
 ADC #$1B
 STA :T40X:
 JSR :T40DRAW:
 INC :WTI:
 LDA :WTI:
 CMP #$0D
 BNE :WT2:
 LDA #$01
 STA :T40XO:
 PLA
 STA :T40INV:
 PLA
 STA :T40Y:
 PLA
 STA :T40X:
 RTS
; ---- CTRL+I: key "i" while the CTRL key (matrix row $87FD, bit $20, 0 = pressed) is held ----
:KCHK: CMP #$69
 BEQ :KC1:
 CMP #$49
 BNE :KCX:
:KC1: LDA $87FD
 AND #$20
 BNE :KCX:
 JMP :IMEN:
:KCX: RTS
:HELP: LDX #$00
:HL1: LDA :HLPT:,X
 BEQ :HL2:
 JSR :T40PUT:
 INX
 BNE :HL1:
:HL2: RTS
:HLPT:
 "P"
 "F"
 "1"
 " "
 "B"
 "R"
 "I"
 "S"
 "A"
 "N"
 "J"
 "E"
 " "
 "E"
 "K"
 "R"
 "A"
 "N"
 "A"
 %10
 %13
 "P"
 "F"
 "2"
 " "
 "Z"
 "V"
 "U"
 "K"
 " "
 "I"
 "S"
 "K"
 "L"
 "J"
 "/"
 "U"
 "K"
 "L"
 "J"
 %10
 %13
 "P"
 "F"
 "3"
 " "
 "K"
 "R"
 "A"
 "J"
 " "
 "V"
 "E"
 "Z"
 "E"
 %10
 %13
 "P"
 "F"
 "4"
 " "
 "R"
 "E"
 "S"
 "E"
 "T"
 " "
 "T"
 "E"
 "R"
 "M"
 "I"
 "N"
 "A"
 "L"
 "A"
 %10
 %13
 %10
 %13
 $00
; ---- PHONE BOOK (CTL+I) ----
:IMEN: JSR :IMEN0:
 LDA #$00
 STA $FA
 JMP :LOOP:
:IMEN0: LDA #$0C
 JSR :T40PUT:
 LDX #$00
:IM1: LDA :IMTIT:,X
 BEQ :IM2:
 JSR :T40PUT:
 INX
 BNE :IM1:
:IM2: LDA #$00
 STA :IMSEL:
 STA :IMI:
:IM3: LDA :IMI:
 JSR :IMROW:
 INC :IMI:
 LDA :IMI:
 CMP #$04
 BNE :IM3:
 LDA #$1B
 STA :T40Y:
 LDA #$00
 STA :IMX:
:IMF1: LDX :IMX:
 LDA :IMFT:,X
 BEQ :IMF2:
 STA :T40CH:
 TXA
 CLC
 ADC #$1F
 STA :T40X:
 JSR :T40DRAW:
 INC :IMX:
 JMP :IMF1:
:IMF2:
:IML: JSR :FLOW:
 JSR $E5B0
 BNE :IMK1:
 JSR :CLEARBUTTON:
 JMP :IML:
:IMK1: STA :IMKEY:
 JSR :DELAY:
 JSR :DELAY:
 LDA :IMKEY:
 CMP #$0D
 BEQ :IMGO:
 CMP #$11
 BEQ :IMEX:
 CMP #$1E
 BEQ :IMUP:
 CMP #$0B
 BEQ :IMUP:
 CMP #$1D
 BEQ :IMDN:
 CMP #$0A
 BEQ :IMDN:
 CMP #$31
 BCC :IMUK:
 CMP #$35
 BCS :IMUK:
 SEC
 SBC #$31
 JSR :IMSET:
 JMP :IMWT:
:IMUP: LDA :IMSEL:
 BEQ :IMWT:
 SEC
 SBC #$01
 JSR :IMSET:
 JMP :IMWT:
:IMDN: LDA :IMSEL:
 CMP #$03
 BEQ :IMWT:
 CLC
 ADC #$01
 JSR :IMSET:
 JMP :IMWT:
:IMUK:
:IMWT: JSR :WAITREL:
 JMP :IML:
:IMEX: JSR :WAITREL:
 LDA #$0C
 JMP :T40PUT:
:HEXD: CMP #$0A
 BCC :HX1:
 ADC #$36
 JMP :T40PUT:
:HX1: ADC #$30
 JMP :T40PUT:
:IMSET: LDX :IMSEL:
 STX :IMOLD:
 STA :IMSEL:
 LDA :IMOLD:
 JSR :IMROW:
 LDA :IMSEL:
 JMP :IMROW:
:IMROW: STA :IMK:
 ASL
 ASL
 ASL
 ASL
 ASL
 STA :IMO:
 LDA #$00
 STA :T40X:
 LDA :IMK:
 CLC
 ADC #$06
 STA :T40Y:
 LDA #$00
 STA :T40INV:
 LDA :IMK:
 CMP :IMSEL:
 BNE :IMR1:
 LDA #$7E
 STA :T40INV:
:IMR1: LDX :IMO:
:IMR2: LDA :IMENT:,X
 BEQ :IMR3:
 JSR :T40PUT:
 INX
 BNE :IMR2:
:IMR3: LDA :T40X:
 BEQ :IMR4:
 LDA #$20
 JSR :T40PUT:
 JMP :IMR3:
:IMR4: LDA #$00
 STA :T40INV:
 RTS
:IMGO: JSR :WAITREL:
 LDA #$0C
 JSR :T40PUT:
 LDX #$00
:IMG1: STX :IMX:
 LDA :IMDT:,X
 JSR :IMSND:
 LDX :IMX:
 INX
 CPX #$05
 BNE :IMG1:
 LDA :IMSEL:
 ASL
 ASL
 ASL
 ASL
 ASL
 CLC
 ADC #$03
 TAX
:IMG2: STX :IMX:
 LDA :IMENT:,X
 BEQ :IMG3:
 JSR :IMSND:
 LDX :IMX:
 INX
 JMP :IMG2:
:IMG3: LDA #$0D
; send A to the modem, keep servicing the 6551 so the echo is shown
:IMSND: JSR :PRINT:
 JSR :DELAY:
 JSR :FLOW:
 JSR :RECEIVE:
 JSR :DELAY:
 JSR :FLOW:
 JSR :RECEIVE:
 RTS
:IMDT:
 "A"
 "T"
 "D"
 "T"
 " "
:IMTIT:
 "I"
 "M"
 "E"
 "N"
 "I"
 "K"
 $00
:IMFT:
 "P"
 "F"
 "1"
 " "
 "I"
 "Z"
 "L"
 "A"
 "Z"
 $00
:IMKOD:
 "K"
 "O"
 "D"
 " "
 "$"
 $00
:WTTXT:
 "C"
 "T"
 "L"
 "+"
 "I"
 " "
 "I"
 "M"
 "E"
 "N"
 "I"
 "K"
:WTT2:
 "P"
 "F"
 "3"
 " "
 "K"
 "R"
 "A"
 "J"
 " "
 "V"
 "E"
 "Z"
 "E"
:IMENT:
 "1"
 "."
 " "
 "B"
 "B"
 "S"
 "."
 "R"
 "E"
 "T"
 "R"
 "O"
 "C"
 "A"
 "M"
 "P"
 "U"
 "S"
 "."
 "C"
 "O"
 "M"
 ":"
 "6"
 "5"
 "0"
 "3"
 $00
 $00
 $00
 $00
 $00
 "2"
 "."
 " "
 "B"
 "B"
 "S"
 "."
 "O"
 "U"
 "T"
 "S"
 "O"
 "F"
 "T"
 "W"
 "A"
 "R"
 "E"
 "."
 "I"
 "T"
 ":"
 "1"
 "2"
 "8"
 "4"
 "8"
 $00
 $00
 $00
 $00
 $00
 "3"
 "."
 " "
 "P"
 "A"
 "R"
 "T"
 "I"
 "C"
 "L"
 "E"
 "S"
 "B"
 "B"
 "S"
 "."
 "D"
 "Y"
 "N"
 "D"
 "N"
 "S"
 "."
 "O"
 "R"
 "G"
 ":"
 "6"
 "4"
 "0"
 "0"
 $00
 "4"
 "."
 " "
 "A"
 "L"
 "C"
 "A"
 "T"
 "R"
 "A"
 "Z"
 "B"
 "B"
 "S"
 "."
 "D"
 "D"
 "N"
 "S"
 "."
 "N"
 "E"
 "T"
 ":"
 "9"
 "0"
 "0"
 "0"
 $00
 $00
 $00
 $00
:IMSEL: $00
:IMOLD: $00
:IMI: $00
:IMK: $00
:IMO: $00
:IMX: $00
:IMKEY: $00
:WTI: $00
; ---- destructive backspace: blank the cell under the cursor ----
:BSE: LDA #$20
 STA :T40CH:
 JMP :T40DRAW:
; ---- BELL indicator on the status bar: "B" at column 34, blank when muted ----
:BIND: LDA :T40BAR:
 BEQ :BIX:
 LDA :T40X:
 PHA
 LDA :T40Y:
 PHA
 LDA :T40INV:
 PHA
 LDA #$02
 STA :T40XO:
 STA :T40Y:
 LDA #$7E
 STA :T40INV:
 LDA #$22
 STA :T40X:
 LDA #$42
 LDX :T40MUTE:
 BEQ :BI1:
 LDA #$20
:BI1: STA :T40CH:
 JSR :T40DRAW:
 LDA #$01
 STA :T40XO:
 PLA
 STA :T40INV:
 PLA
 STA :T40Y:
 PLA
 STA :T40X:
:BIX: RTS
; ---- ANSI variables ----
:T40AS: $00
:T40INV: $00
:T40PIDX: $00
:T40PRIV: $00
:ANP1: $00
 $00
 $00
 $00
:T40TMP: $00
:T40TM2: $00
:T40SVX: $00
:T40SVY: $04
:T40R0: $00
:T40R1: $00
:T40CC0: $00
:T40CC1: $00
