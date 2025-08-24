#line 1 "C:/Users/Mido/Desktop/Embedded Project/project code/Project code.c"
int BJTWcounter = 0;
int BJTScounter = 0;
int downcounter[]={0x00,0x01,0x02,0x03,0x04,0x05,0x06,0x07,0x08,0x09,0x10,0x11,0x12,0x13,0x14,0x15,0x16,0x17,0x18,0x19,0x20,0x21,0x22,0x23};
void config(){
 trisc=0; trisd=0; trisb=0;
 trisb.b0=1;
 GIE_BIT=1;
 INTE_BIT=1;
 INTEDG_BIT=1;
}
void westconfig(int red,int yellow,int green){
 portb.B1=red;
 portb.B2=yellow;
 portb.B3=green;
}
void southconfig(int red,int yellow,int green){
 portb.B4=red;
 portb.B5=yellow;
 portb.B6=green;
}
void caseone(){
 westconfig(0,0,1);
 southconfig(1,0,0);
 for (BJTWcounter = 20, BJTScounter = 23; BJTWcounter>0; BJTWcounter--, BJTScounter--){
 portd=downcounter[BJTWcounter];
 portc=downcounter[BJTScounter];
 delay_ms(1000);
 }
}
void casetwo(){
 westconfig(0,1,0);
 southconfig(1,0,0);
 for(BJTWcounter = 3, BJTScounter = 3; BJTWcounter>0; BJTWcounter--, BJTScounter--){
 portd=downcounter[BJTWcounter];
 portc=downcounter[BJTScounter];
 delay_ms(1000);
}
}
void casethree(){
 westconfig(1,0,0);
 southconfig(0,0,1);
 for(BJTWcounter = 15, BJTScounter = 12; BJTScounter>0; BJTWcounter--, BJTScounter--){
 portd=downcounter[BJTWcounter];
 portc=downcounter[BJTScounter];
 delay_ms(1000);
}
}
void casefour(){
 westconfig(1,0,0);
 southconfig(0,1,0);
 for(BJTWcounter = 3, BJTScounter = 3 ;BJTScounter>0; BJTWcounter--, BJTScounter--){
 portd=downcounter[BJTWcounter];
 portc=downcounter[BJTScounter];
 delay_ms(1000);
}
}
void interrupt(){
if(INTF_Bit == 1){
 INTF_Bit = 0;
 while (portb.b0 == 1){

 if (portb.b7 == 1){
 portb.b3 = 1; portb.b2 = 0; portb.b1 = 0;
 portb.b4 = 1; portb.b5 = 0; portb.b6=0;
 }
 else if (portd.b7 == 0){
 portb.b3 = 0; portb.b2 = 0; portb.b1 = 1;
 portb.b4 = 0; portb.b5 = 0; portb.b6 = 1;
 }
 portd = 0;
 portc = 0;
 }
}
}
void main() {

 config();
 while(1) {

 caseone();
 casetwo();
 casethree();
 casefour();


}
}
