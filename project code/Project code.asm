
_config:

;Project code.c,4 :: 		void config(){
;Project code.c,5 :: 		trisc=0; trisd=0; trisb=0;
	CLRF       TRISC+0
	CLRF       TRISD+0
	CLRF       TRISB+0
;Project code.c,6 :: 		trisb.b0=1;
	BSF        TRISB+0, 0
;Project code.c,7 :: 		GIE_BIT=1;
	BSF        GIE_bit+0, BitPos(GIE_bit+0)
;Project code.c,8 :: 		INTE_BIT=1;
	BSF        INTE_bit+0, BitPos(INTE_bit+0)
;Project code.c,9 :: 		INTEDG_BIT=1;
	BSF        INTEDG_bit+0, BitPos(INTEDG_bit+0)
;Project code.c,10 :: 		}
L_end_config:
	RETURN
; end of _config

_westconfig:

;Project code.c,11 :: 		void westconfig(int red,int yellow,int green){
;Project code.c,12 :: 		portb.B1=red;
	BTFSC      FARG_westconfig_red+0, 0
	GOTO       L__westconfig26
	BCF        PORTB+0, 1
	GOTO       L__westconfig27
L__westconfig26:
	BSF        PORTB+0, 1
L__westconfig27:
;Project code.c,13 :: 		portb.B2=yellow;
	BTFSC      FARG_westconfig_yellow+0, 0
	GOTO       L__westconfig28
	BCF        PORTB+0, 2
	GOTO       L__westconfig29
L__westconfig28:
	BSF        PORTB+0, 2
L__westconfig29:
;Project code.c,14 :: 		portb.B3=green;
	BTFSC      FARG_westconfig_green+0, 0
	GOTO       L__westconfig30
	BCF        PORTB+0, 3
	GOTO       L__westconfig31
L__westconfig30:
	BSF        PORTB+0, 3
L__westconfig31:
;Project code.c,15 :: 		}
L_end_westconfig:
	RETURN
; end of _westconfig

_southconfig:

;Project code.c,16 :: 		void southconfig(int red,int yellow,int green){
;Project code.c,17 :: 		portb.B4=red;
	BTFSC      FARG_southconfig_red+0, 0
	GOTO       L__southconfig33
	BCF        PORTB+0, 4
	GOTO       L__southconfig34
L__southconfig33:
	BSF        PORTB+0, 4
L__southconfig34:
;Project code.c,18 :: 		portb.B5=yellow;
	BTFSC      FARG_southconfig_yellow+0, 0
	GOTO       L__southconfig35
	BCF        PORTB+0, 5
	GOTO       L__southconfig36
L__southconfig35:
	BSF        PORTB+0, 5
L__southconfig36:
;Project code.c,19 :: 		portb.B6=green;
	BTFSC      FARG_southconfig_green+0, 0
	GOTO       L__southconfig37
	BCF        PORTB+0, 6
	GOTO       L__southconfig38
L__southconfig37:
	BSF        PORTB+0, 6
L__southconfig38:
;Project code.c,20 :: 		}
L_end_southconfig:
	RETURN
; end of _southconfig

_caseone:

;Project code.c,21 :: 		void caseone(){       //green of west is on for 20s & red of south is on for 20s
;Project code.c,22 :: 		westconfig(0,0,1);
	CLRF       FARG_westconfig_red+0
	CLRF       FARG_westconfig_red+1
	CLRF       FARG_westconfig_yellow+0
	CLRF       FARG_westconfig_yellow+1
	MOVLW      1
	MOVWF      FARG_westconfig_green+0
	MOVLW      0
	MOVWF      FARG_westconfig_green+1
	CALL       _westconfig+0
;Project code.c,23 :: 		southconfig(1,0,0);
	MOVLW      1
	MOVWF      FARG_southconfig_red+0
	MOVLW      0
	MOVWF      FARG_southconfig_red+1
	CLRF       FARG_southconfig_yellow+0
	CLRF       FARG_southconfig_yellow+1
	CLRF       FARG_southconfig_green+0
	CLRF       FARG_southconfig_green+1
	CALL       _southconfig+0
;Project code.c,24 :: 		for (BJTWcounter = 20, BJTScounter = 23; BJTWcounter>0; BJTWcounter--, BJTScounter--){
	MOVLW      20
	MOVWF      _BJTWcounter+0
	MOVLW      0
	MOVWF      _BJTWcounter+1
	MOVLW      23
	MOVWF      _BJTScounter+0
	MOVLW      0
	MOVWF      _BJTScounter+1
L_caseone0:
	MOVLW      128
	MOVWF      R0+0
	MOVLW      128
	XORWF      _BJTWcounter+1, 0
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__caseone40
	MOVF       _BJTWcounter+0, 0
	SUBLW      0
L__caseone40:
	BTFSC      STATUS+0, 0
	GOTO       L_caseone1
;Project code.c,25 :: 		portd=downcounter[BJTWcounter];
	MOVF       _BJTWcounter+0, 0
	MOVWF      R0+0
	MOVF       _BJTWcounter+1, 0
	MOVWF      R0+1
	RLF        R0+0, 1
	RLF        R0+1, 1
	BCF        R0+0, 0
	MOVF       R0+0, 0
	ADDLW      _downcounter+0
	MOVWF      FSR
	MOVF       INDF+0, 0
	MOVWF      PORTD+0
;Project code.c,26 :: 		portc=downcounter[BJTScounter];
	MOVF       _BJTScounter+0, 0
	MOVWF      R0+0
	MOVF       _BJTScounter+1, 0
	MOVWF      R0+1
	RLF        R0+0, 1
	RLF        R0+1, 1
	BCF        R0+0, 0
	MOVF       R0+0, 0
	ADDLW      _downcounter+0
	MOVWF      FSR
	MOVF       INDF+0, 0
	MOVWF      PORTC+0
;Project code.c,27 :: 		delay_ms(1000);
	MOVLW      11
	MOVWF      R11+0
	MOVLW      38
	MOVWF      R12+0
	MOVLW      93
	MOVWF      R13+0
L_caseone3:
	DECFSZ     R13+0, 1
	GOTO       L_caseone3
	DECFSZ     R12+0, 1
	GOTO       L_caseone3
	DECFSZ     R11+0, 1
	GOTO       L_caseone3
	NOP
	NOP
;Project code.c,24 :: 		for (BJTWcounter = 20, BJTScounter = 23; BJTWcounter>0; BJTWcounter--, BJTScounter--){
	MOVLW      1
	SUBWF      _BJTWcounter+0, 1
	BTFSS      STATUS+0, 0
	DECF       _BJTWcounter+1, 1
	MOVLW      1
	SUBWF      _BJTScounter+0, 1
	BTFSS      STATUS+0, 0
	DECF       _BJTScounter+1, 1
;Project code.c,28 :: 		}
	GOTO       L_caseone0
L_caseone1:
;Project code.c,29 :: 		}
L_end_caseone:
	RETURN
; end of _caseone

_casetwo:

;Project code.c,30 :: 		void casetwo(){   //yellow of west on for 3s & red of south is still on for 3s
;Project code.c,31 :: 		westconfig(0,1,0);
	CLRF       FARG_westconfig_red+0
	CLRF       FARG_westconfig_red+1
	MOVLW      1
	MOVWF      FARG_westconfig_yellow+0
	MOVLW      0
	MOVWF      FARG_westconfig_yellow+1
	CLRF       FARG_westconfig_green+0
	CLRF       FARG_westconfig_green+1
	CALL       _westconfig+0
;Project code.c,32 :: 		southconfig(1,0,0);
	MOVLW      1
	MOVWF      FARG_southconfig_red+0
	MOVLW      0
	MOVWF      FARG_southconfig_red+1
	CLRF       FARG_southconfig_yellow+0
	CLRF       FARG_southconfig_yellow+1
	CLRF       FARG_southconfig_green+0
	CLRF       FARG_southconfig_green+1
	CALL       _southconfig+0
;Project code.c,33 :: 		for(BJTWcounter = 3, BJTScounter = 3; BJTWcounter>0; BJTWcounter--, BJTScounter--){
	MOVLW      3
	MOVWF      _BJTWcounter+0
	MOVLW      0
	MOVWF      _BJTWcounter+1
	MOVLW      3
	MOVWF      _BJTScounter+0
	MOVLW      0
	MOVWF      _BJTScounter+1
L_casetwo4:
	MOVLW      128
	MOVWF      R0+0
	MOVLW      128
	XORWF      _BJTWcounter+1, 0
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__casetwo42
	MOVF       _BJTWcounter+0, 0
	SUBLW      0
L__casetwo42:
	BTFSC      STATUS+0, 0
	GOTO       L_casetwo5
;Project code.c,34 :: 		portd=downcounter[BJTWcounter];
	MOVF       _BJTWcounter+0, 0
	MOVWF      R0+0
	MOVF       _BJTWcounter+1, 0
	MOVWF      R0+1
	RLF        R0+0, 1
	RLF        R0+1, 1
	BCF        R0+0, 0
	MOVF       R0+0, 0
	ADDLW      _downcounter+0
	MOVWF      FSR
	MOVF       INDF+0, 0
	MOVWF      PORTD+0
;Project code.c,35 :: 		portc=downcounter[BJTScounter];
	MOVF       _BJTScounter+0, 0
	MOVWF      R0+0
	MOVF       _BJTScounter+1, 0
	MOVWF      R0+1
	RLF        R0+0, 1
	RLF        R0+1, 1
	BCF        R0+0, 0
	MOVF       R0+0, 0
	ADDLW      _downcounter+0
	MOVWF      FSR
	MOVF       INDF+0, 0
	MOVWF      PORTC+0
;Project code.c,36 :: 		delay_ms(1000);
	MOVLW      11
	MOVWF      R11+0
	MOVLW      38
	MOVWF      R12+0
	MOVLW      93
	MOVWF      R13+0
L_casetwo7:
	DECFSZ     R13+0, 1
	GOTO       L_casetwo7
	DECFSZ     R12+0, 1
	GOTO       L_casetwo7
	DECFSZ     R11+0, 1
	GOTO       L_casetwo7
	NOP
	NOP
;Project code.c,33 :: 		for(BJTWcounter = 3, BJTScounter = 3; BJTWcounter>0; BJTWcounter--, BJTScounter--){
	MOVLW      1
	SUBWF      _BJTWcounter+0, 1
	BTFSS      STATUS+0, 0
	DECF       _BJTWcounter+1, 1
	MOVLW      1
	SUBWF      _BJTScounter+0, 1
	BTFSS      STATUS+0, 0
	DECF       _BJTScounter+1, 1
;Project code.c,37 :: 		}
	GOTO       L_casetwo4
L_casetwo5:
;Project code.c,38 :: 		}
L_end_casetwo:
	RETURN
; end of _casetwo

_casethree:

;Project code.c,39 :: 		void casethree(){  //red of west is on for 12s & green of south is on for 12s
;Project code.c,40 :: 		westconfig(1,0,0);
	MOVLW      1
	MOVWF      FARG_westconfig_red+0
	MOVLW      0
	MOVWF      FARG_westconfig_red+1
	CLRF       FARG_westconfig_yellow+0
	CLRF       FARG_westconfig_yellow+1
	CLRF       FARG_westconfig_green+0
	CLRF       FARG_westconfig_green+1
	CALL       _westconfig+0
;Project code.c,41 :: 		southconfig(0,0,1);
	CLRF       FARG_southconfig_red+0
	CLRF       FARG_southconfig_red+1
	CLRF       FARG_southconfig_yellow+0
	CLRF       FARG_southconfig_yellow+1
	MOVLW      1
	MOVWF      FARG_southconfig_green+0
	MOVLW      0
	MOVWF      FARG_southconfig_green+1
	CALL       _southconfig+0
;Project code.c,42 :: 		for(BJTWcounter = 15, BJTScounter = 12; BJTScounter>0; BJTWcounter--, BJTScounter--){
	MOVLW      15
	MOVWF      _BJTWcounter+0
	MOVLW      0
	MOVWF      _BJTWcounter+1
	MOVLW      12
	MOVWF      _BJTScounter+0
	MOVLW      0
	MOVWF      _BJTScounter+1
L_casethree8:
	MOVLW      128
	MOVWF      R0+0
	MOVLW      128
	XORWF      _BJTScounter+1, 0
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__casethree44
	MOVF       _BJTScounter+0, 0
	SUBLW      0
L__casethree44:
	BTFSC      STATUS+0, 0
	GOTO       L_casethree9
;Project code.c,43 :: 		portd=downcounter[BJTWcounter];
	MOVF       _BJTWcounter+0, 0
	MOVWF      R0+0
	MOVF       _BJTWcounter+1, 0
	MOVWF      R0+1
	RLF        R0+0, 1
	RLF        R0+1, 1
	BCF        R0+0, 0
	MOVF       R0+0, 0
	ADDLW      _downcounter+0
	MOVWF      FSR
	MOVF       INDF+0, 0
	MOVWF      PORTD+0
;Project code.c,44 :: 		portc=downcounter[BJTScounter];
	MOVF       _BJTScounter+0, 0
	MOVWF      R0+0
	MOVF       _BJTScounter+1, 0
	MOVWF      R0+1
	RLF        R0+0, 1
	RLF        R0+1, 1
	BCF        R0+0, 0
	MOVF       R0+0, 0
	ADDLW      _downcounter+0
	MOVWF      FSR
	MOVF       INDF+0, 0
	MOVWF      PORTC+0
;Project code.c,45 :: 		delay_ms(1000);
	MOVLW      11
	MOVWF      R11+0
	MOVLW      38
	MOVWF      R12+0
	MOVLW      93
	MOVWF      R13+0
L_casethree11:
	DECFSZ     R13+0, 1
	GOTO       L_casethree11
	DECFSZ     R12+0, 1
	GOTO       L_casethree11
	DECFSZ     R11+0, 1
	GOTO       L_casethree11
	NOP
	NOP
;Project code.c,42 :: 		for(BJTWcounter = 15, BJTScounter = 12; BJTScounter>0; BJTWcounter--, BJTScounter--){
	MOVLW      1
	SUBWF      _BJTWcounter+0, 1
	BTFSS      STATUS+0, 0
	DECF       _BJTWcounter+1, 1
	MOVLW      1
	SUBWF      _BJTScounter+0, 1
	BTFSS      STATUS+0, 0
	DECF       _BJTScounter+1, 1
;Project code.c,46 :: 		}
	GOTO       L_casethree8
L_casethree9:
;Project code.c,47 :: 		}
L_end_casethree:
	RETURN
; end of _casethree

_casefour:

;Project code.c,48 :: 		void casefour(){  //west is still red for 3s & south is yellow for 3s
;Project code.c,49 :: 		westconfig(1,0,0);
	MOVLW      1
	MOVWF      FARG_westconfig_red+0
	MOVLW      0
	MOVWF      FARG_westconfig_red+1
	CLRF       FARG_westconfig_yellow+0
	CLRF       FARG_westconfig_yellow+1
	CLRF       FARG_westconfig_green+0
	CLRF       FARG_westconfig_green+1
	CALL       _westconfig+0
;Project code.c,50 :: 		southconfig(0,1,0);
	CLRF       FARG_southconfig_red+0
	CLRF       FARG_southconfig_red+1
	MOVLW      1
	MOVWF      FARG_southconfig_yellow+0
	MOVLW      0
	MOVWF      FARG_southconfig_yellow+1
	CLRF       FARG_southconfig_green+0
	CLRF       FARG_southconfig_green+1
	CALL       _southconfig+0
;Project code.c,51 :: 		for(BJTWcounter = 3, BJTScounter = 3 ;BJTScounter>0; BJTWcounter--, BJTScounter--){
	MOVLW      3
	MOVWF      _BJTWcounter+0
	MOVLW      0
	MOVWF      _BJTWcounter+1
	MOVLW      3
	MOVWF      _BJTScounter+0
	MOVLW      0
	MOVWF      _BJTScounter+1
L_casefour12:
	MOVLW      128
	MOVWF      R0+0
	MOVLW      128
	XORWF      _BJTScounter+1, 0
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__casefour46
	MOVF       _BJTScounter+0, 0
	SUBLW      0
L__casefour46:
	BTFSC      STATUS+0, 0
	GOTO       L_casefour13
;Project code.c,52 :: 		portd=downcounter[BJTWcounter];
	MOVF       _BJTWcounter+0, 0
	MOVWF      R0+0
	MOVF       _BJTWcounter+1, 0
	MOVWF      R0+1
	RLF        R0+0, 1
	RLF        R0+1, 1
	BCF        R0+0, 0
	MOVF       R0+0, 0
	ADDLW      _downcounter+0
	MOVWF      FSR
	MOVF       INDF+0, 0
	MOVWF      PORTD+0
;Project code.c,53 :: 		portc=downcounter[BJTScounter];
	MOVF       _BJTScounter+0, 0
	MOVWF      R0+0
	MOVF       _BJTScounter+1, 0
	MOVWF      R0+1
	RLF        R0+0, 1
	RLF        R0+1, 1
	BCF        R0+0, 0
	MOVF       R0+0, 0
	ADDLW      _downcounter+0
	MOVWF      FSR
	MOVF       INDF+0, 0
	MOVWF      PORTC+0
;Project code.c,54 :: 		delay_ms(1000);
	MOVLW      11
	MOVWF      R11+0
	MOVLW      38
	MOVWF      R12+0
	MOVLW      93
	MOVWF      R13+0
L_casefour15:
	DECFSZ     R13+0, 1
	GOTO       L_casefour15
	DECFSZ     R12+0, 1
	GOTO       L_casefour15
	DECFSZ     R11+0, 1
	GOTO       L_casefour15
	NOP
	NOP
;Project code.c,51 :: 		for(BJTWcounter = 3, BJTScounter = 3 ;BJTScounter>0; BJTWcounter--, BJTScounter--){
	MOVLW      1
	SUBWF      _BJTWcounter+0, 1
	BTFSS      STATUS+0, 0
	DECF       _BJTWcounter+1, 1
	MOVLW      1
	SUBWF      _BJTScounter+0, 1
	BTFSS      STATUS+0, 0
	DECF       _BJTScounter+1, 1
;Project code.c,55 :: 		}
	GOTO       L_casefour12
L_casefour13:
;Project code.c,56 :: 		}
L_end_casefour:
	RETURN
; end of _casefour

_interrupt:
	MOVWF      R15+0
	SWAPF      STATUS+0, 0
	CLRF       STATUS+0
	MOVWF      ___saveSTATUS+0
	MOVF       PCLATH+0, 0
	MOVWF      ___savePCLATH+0
	CLRF       PCLATH+0

;Project code.c,57 :: 		void interrupt(){
;Project code.c,58 :: 		if(INTF_Bit == 1){
	BTFSS      INTF_bit+0, BitPos(INTF_bit+0)
	GOTO       L_interrupt16
;Project code.c,59 :: 		INTF_Bit = 0; //Reset Flag
	BCF        INTF_bit+0, BitPos(INTF_bit+0)
;Project code.c,60 :: 		while (portb.b0 == 1){ //Still in manual
L_interrupt17:
	BTFSS      PORTB+0, 0
	GOTO       L_interrupt18
;Project code.c,62 :: 		if (portb.b7 == 1){                               //West direction
	BTFSS      PORTB+0, 7
	GOTO       L_interrupt19
;Project code.c,63 :: 		portb.b3 = 1; portb.b2 = 0; portb.b1 = 0;  //green of west on
	BSF        PORTB+0, 3
	BCF        PORTB+0, 2
	BCF        PORTB+0, 1
;Project code.c,64 :: 		portb.b4 = 1; portb.b5 = 0; portb.b6=0; //red of south on
	BSF        PORTB+0, 4
	BCF        PORTB+0, 5
	BCF        PORTB+0, 6
;Project code.c,65 :: 		}
	GOTO       L_interrupt20
L_interrupt19:
;Project code.c,66 :: 		else if (portd.b7 == 0){                  //South direction
	BTFSC      PORTD+0, 7
	GOTO       L_interrupt21
;Project code.c,67 :: 		portb.b3 = 0; portb.b2 = 0; portb.b1 = 1;     //red of west
	BCF        PORTB+0, 3
	BCF        PORTB+0, 2
	BSF        PORTB+0, 1
;Project code.c,68 :: 		portb.b4 = 0; portb.b5 = 0; portb.b6 = 1;   //green of south
	BCF        PORTB+0, 4
	BCF        PORTB+0, 5
	BSF        PORTB+0, 6
;Project code.c,69 :: 		}
L_interrupt21:
L_interrupt20:
;Project code.c,70 :: 		portd = 0;
	CLRF       PORTD+0
;Project code.c,71 :: 		portc = 0;
	CLRF       PORTC+0
;Project code.c,72 :: 		}
	GOTO       L_interrupt17
L_interrupt18:
;Project code.c,73 :: 		}
L_interrupt16:
;Project code.c,74 :: 		}
L_end_interrupt:
L__interrupt48:
	MOVF       ___savePCLATH+0, 0
	MOVWF      PCLATH+0
	SWAPF      ___saveSTATUS+0, 0
	MOVWF      STATUS+0
	SWAPF      R15+0, 1
	SWAPF      R15+0, 0
	RETFIE
; end of _interrupt

_main:

;Project code.c,75 :: 		void main() {
;Project code.c,77 :: 		config();
	CALL       _config+0
;Project code.c,78 :: 		while(1) {
L_main22:
;Project code.c,80 :: 		caseone();
	CALL       _caseone+0
;Project code.c,81 :: 		casetwo();
	CALL       _casetwo+0
;Project code.c,82 :: 		casethree();
	CALL       _casethree+0
;Project code.c,83 :: 		casefour();
	CALL       _casefour+0
;Project code.c,86 :: 		}
	GOTO       L_main22
;Project code.c,87 :: 		}
L_end_main:
	GOTO       $+0
; end of _main
